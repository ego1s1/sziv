const std = @import("std");
const sziv = @import("sziv.zig");

pub const Options = struct {
    // file list options
    filenames: []const []const u8 = &.{},
    from_stdin: bool = false,
    to_stdout: bool = false,
    recursive: bool = false,
    startnum: usize = 0,

    // image options
    scalemode: sziv.ScaleMode = .down,
    zoom: f32 = 1.0,
    animate: bool = false,
    gamma: i32 = 0,
    slideshow: i32 = 0,
    framerate: i32 = 0,

    // window options
    fullscreen: bool = false,
    hide_bar: bool = false,
    geometry: ?[]const u8 = null,

    // misc flags
    quiet: bool = false,
    thumb_mode: bool = false,
    clean_cache: bool = false,
    private_mode: bool = false,
};

pub fn printUsage(prog: []const u8) void {
    std.debug.print("usage: {s} FILES...\n", .{prog});
}

pub fn printVersion() void {
    std.debug.print("sxiv 26\n", .{});
}

// check if short option requires an argument
fn needsArg(opt: u8) bool {
    return switch (opt) {
        'A', 'G', 'g', 'n', 'S', 's', 'z' => true,
        else => false,
    };
}

// parse integer option or exit with message
fn parseIntOpt(comptime T: type, opt: u8, val: []const u8) T {
    return std.fmt.parseInt(T, val, 10) catch {
        std.debug.print("sxiv: invalid argument for -{c}: {s}\n", .{ opt, val });
        std.process.exit(1);
    };
}

pub fn parseOptions(allocator: std.mem.Allocator, args: std.process.Args) !Options {
    var opts: Options = .{};
    var files: std.ArrayList([]const u8) = .empty;
    errdefer files.deinit(allocator);

    var it = args.iterate();

    _ = it.skip();
    var parsing_flags = true;
    while (it.next()) |arg| {
        if (!parsing_flags) {
            try files.append(allocator, arg);
            continue;
        }
        // stop option parsing on --
        if (std.mem.eql(u8, arg, "--")) {
            parsing_flags = false;
            continue;
        }

        // first non-flag arg is positional file path
        if (arg.len < 2 or arg[0] != '-') {
            parsing_flags = false;
            try files.append(allocator, arg);
            continue;
        }

        // walk bundled flags in same arg
        var j: usize = 1;
        while (j < arg.len) : (j += 1) {
            const opt = arg[j];
            var val: []const u8 = "";

            if (needsArg(opt)) {
                if (j + 1 < arg.len) {
                    val = arg[j + 1 ..];
                } else if (it.next()) |next_arg| {
                    val = next_arg;
                } else {
                    std.debug.print("sxiv: option requires an argument -- {c}\n", .{opt});
                    std.process.exit(1);
                }
            }

            switch (opt) {
                'A' => opts.framerate = parseIntOpt(i32, opt, val),
                'a' => opts.animate = true,
                'b' => opts.hide_bar = true,
                'c' => opts.clean_cache = true,
                'f' => opts.fullscreen = true,
                'G' => opts.gamma = parseIntOpt(i32, opt, val),
                'g' => opts.geometry = val,
                'h' => {
                    std.debug.print("usage: sxiv [options] [files...]\n", .{});
                    std.process.exit(0);
                },
                'i' => opts.from_stdin = true,
                'n' => opts.startnum = parseIntOpt(usize, opt, val),
                'o' => opts.to_stdout = true,
                'p' => opts.private_mode = true,
                'q' => opts.quiet = true,
                'r' => opts.recursive = true,
                'S' => opts.slideshow = parseIntOpt(i32, opt, val),
                's' => {
                    if (val.len == 0) {
                        std.debug.print("sxiv: invalid scale mode\n", .{});
                        std.process.exit(1);
                    }
                    // match sziv.ScaleMode enum variants
                    opts.scalemode = switch (val[0]) {
                        'd' => .down,
                        'f' => .fit,
                        'w' => .width,
                        'h' => .height,
                        else => {
                            std.debug.print("sxiv: invalid scale mode: {s}\n", .{val});
                            std.process.exit(1);
                        },
                    };
                },
                't' => opts.thumb_mode = true,
                'v' => {
                    std.debug.print("sxiv 26\n", .{});
                    std.process.exit(0);
                },
                'Z' => {
                    opts.scalemode = .zoom;
                    opts.zoom = 1.0;
                },
                'z' => {
                    const pct = std.fmt.parseFloat(f32, val) catch {
                        std.debug.print("sxiv: invalid zoom: {s}\n", .{val});
                        std.process.exit(1);
                    };
                    opts.scalemode = .zoom;
                    opts.zoom = pct / 100.0;
                },
                else => {
                    std.debug.print("sxiv: illegal option -- {c}\n", .{opt});
                    std.process.exit(1);
                },
            }

            if (needsArg(opt)) break;
        }
    }

    opts.filenames = try files.toOwnedSlice(allocator);
    return opts;
}

test "parseOptions positional files and defaults" {
    const argv = [_][*:0]const u8{ "sziv", "a.png", "b.jpg" };
    const opts = try parseOptions(std.testing.allocator, .{ .vector = &argv });
    defer std.testing.allocator.free(opts.filenames);

    try std.testing.expectEqual(sziv.ScaleMode.down, opts.scalemode);
    try std.testing.expectEqual(@as(f32, 1.0), opts.zoom);
    try std.testing.expect(!opts.thumb_mode);
    try std.testing.expectEqual(@as(usize, 2), opts.filenames.len);
    try std.testing.expectEqualStrings("a.png", opts.filenames[0]);
    try std.testing.expectEqualStrings("b.jpg", opts.filenames[1]);
}

test "parseOptions bundled flags and value arguments" {
    const argv = [_][*:0]const u8{
        "sziv", "-abfpqrt", "-A", "30", "-G", "-2", "-g", "800x600",
        "-n", "3", "-S", "5", "-sf", "-z150", "img.png",
    };
    const opts = try parseOptions(std.testing.allocator, .{ .vector = &argv });
    defer std.testing.allocator.free(opts.filenames);

    try std.testing.expect(opts.animate);
    try std.testing.expect(opts.hide_bar);
    try std.testing.expect(opts.fullscreen);
    try std.testing.expect(opts.private_mode);
    try std.testing.expect(opts.quiet);
    try std.testing.expect(opts.recursive);
    try std.testing.expect(opts.thumb_mode);
    try std.testing.expectEqual(@as(i32, 30), opts.framerate);
    try std.testing.expectEqual(@as(i32, -2), opts.gamma);
    try std.testing.expectEqualStrings("800x600", opts.geometry.?);
    try std.testing.expectEqual(@as(usize, 3), opts.startnum);
    try std.testing.expectEqual(@as(i32, 5), opts.slideshow);
    // -z150 overrides -sf
    try std.testing.expectEqual(sziv.ScaleMode.zoom, opts.scalemode);
    try std.testing.expectEqual(@as(f32, 1.5), opts.zoom);
    try std.testing.expectEqual(@as(usize, 1), opts.filenames.len);
    try std.testing.expectEqualStrings("img.png", opts.filenames[0]);
}

test "parseOptions double dash and scale modes" {
    const argv = [_][*:0]const u8{ "sziv", "-Z", "-sw", "--", "-dash.png" };
    const opts = try parseOptions(std.testing.allocator, .{ .vector = &argv });
    defer std.testing.allocator.free(opts.filenames);

    try std.testing.expectEqual(sziv.ScaleMode.width, opts.scalemode);
    try std.testing.expectEqual(@as(f32, 1.0), opts.zoom);
    try std.testing.expectEqual(@as(usize, 1), opts.filenames.len);
    try std.testing.expectEqualStrings("-dash.png", opts.filenames[0]);
}
