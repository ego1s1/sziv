pub const ByteOrder = enum {
    big,
    little,
};

pub const AppMode = enum {
    image,
    thumb,
};

pub const Direction = enum(u4) {
    left = 1,
    right = 2,
    up = 4,
    down = 8,
};

pub const Degree = enum(u2) {
    deg_90 = 1,
    deg_180 = 2,
    deg_270 = 3,
};

pub const FlipDir = enum(u2) {
    horizontal = 1,
    vertical = 2,
};

pub const ScaleMode = enum {
    down,
    fit,
    width,
    height,
    zoom,
};

pub const DragMode = enum {
    relative,
    absolute,
};

pub const Cursor = enum {
    arrow,
    drag,
    watch,
    left,
    right,
    none,
};

pub const FileFlags = packed struct(u3) {
    warn: bool = false,
    mark: bool = false,
    tn_init: bool = false,
};

pub const FileInfo = struct {
    // user provided name
    name: []const u8,
    // always absolute path
    path: []const u8,
    flags: FileFlags = .{},
};

// timeouts in milliseconds
pub const TimeoutMs = struct {
    pub const redraw_resize: u64 = 75;
    pub const redraw_thumbs: u64 = 200;
    pub const cursor_hide: u64 = 1200;
    pub const double_click: u64 = 300;
};

pub const TimeoutFn = *const fn () void;
