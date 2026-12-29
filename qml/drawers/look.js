.pragma library
// What each style is, for everything a drawer draws. A style says how things
// look, never where they are or what they do, and colours are always Ryoku's.
// The shapes are in Plate.qml and, for the strip, Strip.qml.
//
//   solid   today and the strip are filled, with dark text on them
//   mono    text is in the code font
//   caps    titles are in capitals; the user's own words never are
//   light   text is thin
//   shout   the names of groups of rows are in capitals
//   radius  the corners of a panel or a field, and of what is in one
// "ryoku" is drawn by Ryoku's own library (kit/), in the style the desktop is in; its
// numbers here are for the few small shapes that are no part of Ryoku's.
var STYLES = {
    ryoku: { solid: true, mono: false, caps: false, light: false, shout: false, radius: 8, inner: 4 },
    tab: { solid: true, mono: false, caps: false, light: false, shout: true, radius: 16, inner: 10 },
    cyber: { solid: true, mono: true, caps: true, light: false, shout: true, radius: 0, inner: 0 },
    line: { solid: false, mono: false, caps: false, light: true, shout: true, radius: 0, inner: 0 },
    bracket: { solid: false, mono: true, caps: false, light: false, shout: true, radius: 0, inner: 0 }
};
function known(style) { return STYLES[style] ? style : "tab"; }
function of(style) { return STYLES[known(style)]; }

// between a drawer's edge and its content
var PAD = 14;

// the font to use, given Ryoku's
function font(style, normal) { return of(style).mono ? "JetBrainsMono Nerd Font" : normal; }
