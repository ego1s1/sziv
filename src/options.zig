const std = @import("std");
const sxiv = @import("sxiv.zig");

pub const Options = struct {
    // file list options
    filenames: []const []const u8 = &.{},
    from_stdin: bool = false,
    to_stdout: bool = false,
    recursive: bool = false,
    startnum: usize = 0,

    // image options
    scalemode: sxiv.ScaleMode = .down,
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

pub fn parseOptions(args: std.process.Args) Options {
    _ = args;
    return .{};
}
