import QtQuick
import Lithic
import shell.services as Ryoku
import shell.barkit as Style
import "../../../set"

// The tile. Ryoku makes one on every monitor that has it on, and it tells the set
// of drawers so. It is hidden: only while the desktop is edited does it show what
// it is, so that it can be found, moved and set up.
Item {
    id: tile

    // set by Ryoku
    property string faceId: ""
    property string kind: ""
    property string prefix: ""
    property var screen: null
    property real hostX: 0
    property real hostY: 0
    property real scaleCfg: 1
    property real radiusCfg: -1
    property string sizeCfg: ""
    property string inkColorA: ""
    property bool ryokuStyle: false
    property var optionOverrides: ({})

    readonly property bool slotHidden: true
    readonly property string monitor: tile.screen ? String(tile.screen.name || "") : ""
    property var set: DrawerSet
    Component.onCompleted: tile.set.join(tile)
    Component.onDestruction: tile.set.leave(tile)

    readonly property real s: tile.scaleCfg > 0 ? tile.scaleCfg : 1
    implicitWidth: card.width * tile.s
    implicitHeight: card.height * tile.s

    Style.StyleRect {
        id: card
        width: 240
        height: column.implicitHeight + LithicTokens.space.s4 * 2
        scale: tile.s
        transformOrigin: Item.TopLeft
        color: tile.ryokuStyle ? "transparent" : Ryoku.Theme.surface
        radius: tile.radiusCfg >= 0 ? tile.radiusCfg : Ryoku.Theme.designRadius(16, Ryoku.Theme.cuts.small)
        Column {
            id: column
            anchors { left: parent.left; right: parent.right; top: parent.top; margins: LithicTokens.space.s4 }
            spacing: LithicTokens.space.s2
            Label { text: "Edge drawers" }
            Label {
                objectName: "why"
                width: parent.width
                wrapMode: Text.Wrap
                typeRole: "detail"
                text: tile.set.pluginOn ? "Waiting: the Edge drawers plugin is on. Turn it off in Ryoku Settings › Add-ons."
                    : "Hidden. Open this tile's settings to turn drawers on or off."
            }
        }
    }
}
