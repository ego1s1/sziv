const std = @import("std");

pub const Autoreload = struct {
    kq: ?std.posix.fd_t = null,
    file_fd: ?std.posix.fd_t = null,
    filename: ?[]const u8 = null,

    pub fn init() Autoreload {
        return .{};
    }

    pub fn deinit(self: *Autoreload) void {
        _ = self;
        // close fds and free filename
    }

    pub fn setup(self: *Autoreload, path: []const u8) void {
        _ = self;
        _ = path;
    }

    pub fn handle(self: *Autoreload) bool {
        _ = self;
        return false;
    }
};
