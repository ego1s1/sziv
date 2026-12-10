const sxiv = @import("sxiv.zig");
const Win = @import("window.zig").Win;

// opaque cgimage pointer
pub const ImageRef = *anyopaque;

pub const ImgFrame = struct {
    im: ?ImageRef = null,
    delay: u32 = 0,
};

pub const MultiImg = struct {
    frames: []ImgFrame = &.{},
    sel: usize = 0,
    animate: bool = false,
    framedelay: i32 = 0,
    length: i32 = 0,
};

pub const Img = struct {
    im: ?ImageRef = null,
    w: i32 = 0,
    h: i32 = 0,

    win: *Win,
    x: f32 = 0,
    y: f32 = 0,

    scalemode: sxiv.ScaleMode = .down,
    zoom: f32 = 1.0,

    checkpan: bool = false,
    dirty: bool = false,
    aa: bool = true,
    alpha: bool = true,

    gamma: i32 = 0,

    ss: struct {
        on: bool = false,
        delay: i32 = 0,
    } = .{},

    multi: MultiImg = .{},

    pub fn init(win: *Win) Img {
        return .{ .win = win };
    }

    pub fn load(self: *Img, file: *const sxiv.FileInfo) bool {
        _ = self;
        _ = file;
        return false;
    }

    pub fn close(self: *Img, decache: bool) void {
        _ = self;
        _ = decache;
    }

    pub fn render(self: *Img) void {
        _ = self;
    }

    pub fn fitWin(self: *Img, sm: sxiv.ScaleMode) bool {
        _ = self;
        _ = sm;
        return false;
    }

    pub fn setZoom(self: *Img, z: f32) bool {
        _ = self;
        _ = z;
        return false;
    }

    pub fn zoomIn(self: *Img) bool {
        _ = self;
        return false;
    }

    pub fn zoomOut(self: *Img) bool {
        _ = self;
        return false;
    }

    pub fn pos(self: *Img, x: f32, y: f32) bool {
        _ = self;
        _ = x;
        _ = y;
        return false;
    }

    pub fn move(self: *Img, dx: f32, dy: f32) bool {
        _ = self;
        _ = dx;
        _ = dy;
        return false;
    }

    pub fn pan(self: *Img, dir: sxiv.Direction, d: i32) bool {
        _ = self;
        _ = dir;
        _ = d;
        return false;
    }

    pub fn panEdge(self: *Img, dir: sxiv.Direction) bool {
        _ = self;
        _ = dir;
        return false;
    }

    pub fn rotate(self: *Img, deg: sxiv.Degree) void {
        _ = self;
        _ = deg;
    }

    pub fn flip(self: *Img, dir: sxiv.FlipDir) void {
        _ = self;
        _ = dir;
    }

    pub fn toggleAntialias(self: *Img) void {
        self.aa = !self.aa;
    }

    pub fn changeGamma(self: *Img, d: i32) bool {
        _ = self;
        _ = d;
        return false;
    }

    pub fn frameNavigate(self: *Img, d: i32) bool {
        _ = self;
        _ = d;
        return false;
    }

    pub fn frameAnimate(self: *Img) bool {
        _ = self;
        return false;
    }
};
