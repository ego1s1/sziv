pub const Arg = i32;
pub const CmdFn = *const fn (Arg) bool;

pub const CmdId = enum {
    // global commands
    g_quit,
    g_switch_mode,
    g_toggle_fullscreen,
    g_toggle_bar,
    g_prefix_external,
    g_reload_image,
    g_remove_image,
    g_first,
    g_n_or_last,
    g_scroll_screen,
    g_zoom,
    g_toggle_image_mark,
    g_reverse_marks,
    g_mark_range,
    g_unmark_all,
    g_navigate_marked,
    g_change_gamma,

    // image mode commands
    i_navigate,
    i_cursor_navigate,
    i_alternate,
    i_navigate_frame,
    i_toggle_animation,
    i_scroll,
    i_scroll_to_edge,
    i_drag,
    i_set_zoom,
    i_fit_to_win,
    i_rotate,
    i_flip,
    i_toggle_antialias,
    i_toggle_alpha,
    i_slideshow,

    // thumb mode commands
    t_move_sel,
    t_reload_all,
};

pub const Cmd = struct {
    mode: enum { all, image, thumb },
    func: CmdFn,
};

pub const Modifiers = packed struct(u8) {
    shift: bool = false,
    ctrl: bool = false,
    alt: bool = false,
    cmd: bool = false,
    _pad: u4 = 0,
};

pub const Keymap = struct {
    mask: Modifiers = .{},
    // native macos keycode or unicode scalar
    key: u21,
    cmd: CmdId,
    arg: Arg = 0,
};

pub const Button = struct {
    mask: Modifiers = .{},
    button: u8,
    cmd: CmdId,
    arg: Arg = 0,
};
