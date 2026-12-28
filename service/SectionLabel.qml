import QtQuick
import "kit"

// The name of a group of rows.
PlainLabel {
    id: label
    fs: label.cfg.fontSize - 2
    strong: true
    color: Theme.accent
    font.capitalization: label.look.shout ? Font.AllUppercase : Font.MixedCase
    font.letterSpacing: label.look.shout ? 1 : 0
}
