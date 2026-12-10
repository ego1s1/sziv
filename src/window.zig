const sxiv = @import("sxiv.zig");

pub const bar_l_len: usize = 512;
pub const bar_r_len: usize = 64;

// opaque appkit handles
pub const WindowRef = *anyopaque;
pub const ViewRef = *anyopaque;

pub const Color = struct {
    r: f32 = 0,
    g: f32 = 0,
    b: f32 = 0,
    a: f32 = 1,
};

pub const WinBar = struct {
    buf: []u8 = &.{},
    len: usize = 0,
};

pub const Win = struct {
    ns_win: ?WindowRef = null,
    ns_view: ?ViewRef = null,

    bg: Color = .{},
    fg: Color = .{ .r = 1, .g = 1, .b = 1 },

    x: i32 = 0,
    y: i32 = 0,
    // window height minus bar height
    w: u32 = 0,
    h: u32 = 0,
    bw: u32 = 0,

    bar: struct {
        h: u32 = 0,
        l: WinBar = .{},
        r: WinBar = .{},
    } = .{},

    pub fn init() Win {
        return .{};
    }

    pub fn open(self: *Win) void {
        _ = self;
    }

    pub fn close(self: *Win) void {
        _ = self;
    }

    pub fn toggleFullscreen(self: *Win) void {
        _ = self;
    }

    pub fn toggleBar(self: *Win) void {
        _ = self;
    }

    pub fn clear(self: *Win) void {
        _ = self;
    }

    pub fn draw(self: *Win) void {
        _ = self;
    }

    pub fn drawRect(self: *Win, x: i32, y: i32, w: i32, h: i32, fill: bool, lw: i32, col: Color) void {
        _ = self;
        _ = x;
        _ = y;
        _ = w;
        _ = h;
        _ = fill;
        _ = lw;
        _ = col;
    }

    pub fn setTitle(self: *Win, title: []const u8) void {
        _ = self;
        _ = title;
    }

    pub fn setCursor(self: *Win, cursor: sxiv.Cursor) void {
        _ = self;
        _ = cursor;
    }

    pub fn cursorPos(self: *Win) struct { x: i32, y: i32 } {
        _ = self;
        return .{ .x = 0, .y = 0 };
    }
};
