//! spark - prebuilt widgets for the glym TUI runtime.
//!
//! Each widget is a small struct with `init`, `deinit`, `handleKey`
//! and `view` methods. Widgets are designed to be embedded in a host
//! MVU app: the app forwards key events and decides where to render.

const std = @import("std");

pub const text_input = @import("widgets/text_input.zig");
pub const TextInput = text_input.TextInput;

pub const list = @import("widgets/list.zig");
pub const List = list.List;

pub const text_area = @import("widgets/text_area.zig");
pub const TextArea = text_area.TextArea;

pub const progress_bar = @import("widgets/progress_bar.zig");
pub const ProgressBar = progress_bar.ProgressBar;

pub const version = "0.0.1";

test {
    std.testing.refAllDecls(@This());
}
