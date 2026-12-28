pragma Singleton
import QtQuick
import Ryoku.PluginKit.Singletons as Kit

// The colours and fonts of the drawers, and the only place that knows where they
// come from: Ryoku's plugin kit, or in the "ryoku" style the library that draws
// Ryoku itself (RyokuLook.qml), with whichever of its styles the desktop is in.
QtObject {
    id: theme

    property string style: "tab"        // the one in force; Main.qml sets it
    // by file name, so that a Ryoku without the library only loses this style
    property QtObject ryoku: null
    Component.onCompleted: {
        const look = Qt.createComponent("RyokuLook.qml");
        if (look.status === Component.Ready) theme.ryoku = look.createObject(theme);
    }
    readonly property bool follows: theme.style === "ryoku" && theme.ryoku !== null

    readonly property QtObject plain: Trim {}
    readonly property QtObject trim: theme.follows ? theme.ryoku : theme.plain

    readonly property color accent: theme.follows ? theme.ryoku.accent : Kit.Theme.accent
    readonly property color accentInk: theme.follows ? theme.ryoku.accentInk : Kit.Theme.cardTop
    readonly property color danger: theme.follows ? theme.ryoku.danger : Kit.Theme.sun    // the kit's one red
    readonly property color bright: theme.follows ? theme.ryoku.bright : Kit.Theme.bright
    readonly property color dim: theme.follows ? theme.ryoku.dim : Kit.Theme.dim
    readonly property color faint: theme.follows ? theme.ryoku.faint : Kit.Theme.faint
    readonly property color cardTop: theme.follows ? theme.ryoku.cardTop : Kit.Theme.cardTop
    readonly property color hair: theme.follows ? theme.ryoku.hair : Kit.Theme.hair
    readonly property color sheen: theme.follows ? theme.ryoku.sheen : Kit.Theme.sheen
    readonly property color tileBg: theme.follows ? theme.ryoku.tileBg : Kit.Theme.tileBg
    readonly property string font: theme.follows ? theme.ryoku.font : Kit.Theme.font
    readonly property string icons: theme.follows ? theme.ryoku.icons : "Material Symbols Rounded"
    readonly property int strong: theme.follows ? theme.ryoku.strong : Font.DemiBold
}
