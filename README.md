# sxiv rewrite to zig

- [x] Set up pure-Zig `build.zig` (`src/main.zig`, `zig build run`) and drop X11/`Imlib2` dependencies
- [x] Rewrite `sxiv.h` into `src/<types>.zig` (dropping X11/`Imlib2`/`inotify` types)
  - [x] Core enums (`AppMode`, `ScaleMode`, `DragMode`, `Degree`, `FlipDir`, `Cursor`, `Direction`, `FileFlags`) and timeout constants
  - [x] `FileInfo` and `Options` structs (`opt_t`)
  - [x] Command & input types (`CmdId`, `Keymap`, `Button` with macOS keycodes/modifiers instead of `KeySym`)
  - [x] Image & thumbnail structs (`Img`, `MultiImg`, `ImgFrame`, `Thumb`, `Thumbs` using `CGImage` instead of `Imlib_Image`)
  - [x] Window & autoreload structs (`Win`, `WinBar`, `Autoreload` using `AppKit`/`kqueue` handles instead of X11/inotify)
- [ ] Port CLI option parsing, file list handling, and config (`options.c`, `util.c`, `config.h`) to `src/options.zig`, `src/util.zig`, and `src/config.zig`
- [ ] Implement native macOS image decoding (`image.c` replacement) using `ImageIO` + `CoreGraphics` (static images, animated GIFs, EXIF orientation)
- [ ] Implement native Aqua windowing and status bar (`window.c` replacement) using `AppKit` (`NSApplication`, `NSWindow`, `NSView`) and `CoreText`
- [ ] Port command dispatch and key/mouse bindings (`commands.c`) to `NSEvent` and Zig state management
- [ ] Implement AppKit run loop and async `exec/image-info` & `exec/key-handler` pipe handling (`main.c` replacement)
- [ ] Port thumbnail mode and cache (`thumbs.c`) using `ImageIO` thumbnail generation (`~/Library/Caches/sxiv`)
- [ ] Implement native file autoreload (`kqueue` / `FSEvents`) and macOS `.app` / binary packaging
