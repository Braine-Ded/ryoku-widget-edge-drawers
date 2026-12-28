import QtQuick
import Lithic

// What Theme.qml takes from Ryoku's own library. Every value follows the desktop's
// style, colours, light or dark, and contrast at once: the shell reloads the library.
QtObject {
    readonly property color accent: Lithic.goldInk      // as ink; a filled shape is `sel`
    readonly property color accentInk: Lithic.onSel
    readonly property color bright: Lithic.fg
    readonly property color dim: Lithic.fg2
    readonly property color faint: Lithic.fg3
    readonly property color cardTop: Lithic.paint("dialog")
    readonly property color hair: Lithic.vein
    readonly property color sheen: Lithic.alpha(Lithic.fg, Lithic.style.alpha.hoverPlane)
    readonly property color tileBg: Lithic.paint("progressRest")
    readonly property string font: Lithic.font.sans
    readonly property string icons: Lithic.style.look.icons
    readonly property int strong: Lithic.typeStyle("title").weight
    readonly property color chipInk: Lithic.paint("chipInk")
    readonly property color chipOnInk: Lithic.paint("chipOnInk")
}
