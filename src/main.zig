const std = @import("std");

pub fn main(init: std.process.Init.Minimal) !void {
    var args = init.args.iterate();
    const prog = args.next() orelse "sxiv";

    const first = args.next() orelse {
        std.debug.print("usage: {s} FILES...\n", .{prog});
        return;
    };

    std.debug.print("file: {s}\n", .{first});
    while (args.next()) |arg| {
        std.debug.print("file: {s}\n", .{arg});
    }
}
