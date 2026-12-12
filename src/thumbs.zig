const sziv = @import("sziv.zig");
const ImageRef = @import("image.zig").ImageRef;
const Win = @import("window.zig").Win;

pub const Thumb = struct {
    im: ?ImageRef = null,
    w: i32 = 0,
    h: i32 = 0,
    x: i32 = 0,
    y: i32 = 0,
};

pub const Thumbs = struct {
    files: []sziv.FileInfo = &.{},
    thumbs: []Thumb = &.{},
    sel: *usize,
    initnext: usize = 0,
    loadnext: usize = 0,
    first: usize = 0,
    end: usize = 0,
    r_first: usize = 0,
    r_end: usize = 0,

    win: *Win,
    x: i32 = 0,
    y: i32 = 0,
    cols: i32 = 0,
    rows: i32 = 0,
    zl: i32 = 0,
    bw: i32 = 0,
    dim: i32 = 0,

    dirty: bool = false,

    pub fn cleanCache(self: *Thumbs) void {
        _ = self;
    }

    pub fn init(files: []sziv.FileInfo, sel: *usize, win: *Win) Thumbs {
        return .{
            .files = files,
            .sel = sel,
            .win = win,
        };
    }

    pub fn deinit(self: *Thumbs) void {
        _ = self;
    }

    pub fn load(self: *Thumbs, n: usize, force: bool, cache_only: bool) bool {
        _ = self;
        _ = n;
        _ = force;
        _ = cache_only;
        return false;
    }

    pub fn unload(self: *Thumbs, n: usize) void {
        _ = self;
        _ = n;
    }

    pub fn render(self: *Thumbs) void {
        _ = self;
    }

    pub fn mark(self: *Thumbs, n: usize, on: bool) void {
        _ = self;
        _ = n;
        _ = on;
    }

    pub fn highlight(self: *Thumbs, n: usize, on: bool) void {
        _ = self;
        _ = n;
        _ = on;
    }

    pub fn moveSelection(self: *Thumbs, dir: sziv.Direction, cnt: i32) bool {
        _ = self;
        _ = dir;
        _ = cnt;
        return false;
    }

    pub fn scroll(self: *Thumbs, dir: sziv.Direction, page: bool) bool {
        _ = self;
        _ = dir;
        _ = page;
        return false;
    }

    pub fn zoom(self: *Thumbs, d: i32) bool {
        _ = self;
        _ = d;
        return false;
    }

    pub fn translate(self: *Thumbs, x: i32, y: i32) ?usize {
        _ = self;
        _ = x;
        _ = y;
        return null;
    }
};
