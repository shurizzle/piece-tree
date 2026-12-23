//! The keys and the mouse events the editor takes. They are the types of `termina`, the parser of the terminal's input, under the names
//! the editor has always used for them; this is the one place that says so.

pub use termina::event::{
    KeyCode, KeyEvent, KeyEventKind, Modifiers as KeyModifiers, MouseButton, MouseEvent,
    MouseEventKind,
};
