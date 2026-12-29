pragma ComponentBehavior: Bound
import QtQuick
import Lithic
import Ryoku.Ui as Ui
import "../../../set"
import "../../../drawers/shared.js" as Shared

// The tile's settings, in Ryoku's own pane for a widget. It holds nothing itself:
// it shows the set of drawers and changes it. Ryoku makes a tab of every heading.
Column {
    id: pane

    property string widget: ""           // set by Ryoku
    property var config: null
    property string faceId: ""
    readonly property bool openFirst: true
    property var set: DrawerSet
    readonly property var tile: pane.set.cfg.tile

    width: parent ? parent.width : 0
    spacing: LithicTokens.space.s2

    // the side of the screen this pane is on, which a preview should leave alone
    function side() { const w = pane.Window.window; return w && pane.mapToItem(null, pane.width / 2, 0).x < w.width / 2 ? "left" : "right"; }
    function save(key, value) { pane.set.set(key, value); pane.set.commit(); }
    function saveShared(key, value) { pane.save(key, value); pane.set.peekAwayFrom(pane.side()); }

    component Heading: Label {
        readonly property bool ryoSection: true
        property string label: ""
        readonly property string gloss: ""
        text: label
        typeRole: "detail"
    }
    component Told: Label { width: pane.width; wrapMode: Text.Wrap; typeRole: "detail"; visible: text !== "" }
    component Switch: Item {
        id: sw
        property string label: ""
        property bool on: false
        property string name: ""
        signal flipped(bool on)
        width: pane.width
        height: Math.max(flip.height, said.height)
        Label { id: said; anchors { left: parent.left; right: flip.left; rightMargin: LithicTokens.space.s2; verticalCenter: parent.verticalCenter } text: sw.label; wrapMode: Text.Wrap }
        Toggle {
            id: flip
            objectName: sw.name
            anchors { right: parent.right; verticalCenter: parent.verticalCenter }
            Accessible.name: sw.label
            // a click sets `checked` itself, which would end a plain binding
            Binding on checked { value: sw.on; restoreMode: Binding.RestoreNone }
            onToggled: sw.flipped(flip.checked)
        }
    }
    component Amount: Item {
        id: am
        required property var row
        readonly property real value: pane.set.cfg.shared[am.row.key]
        width: pane.width
        height: named.height + slide.height
        Label { id: named; text: am.row.label }
        Label { anchors.right: parent.right; typeRole: "detail"; text: am.value + am.row.suffix }
        Slider {
            id: slide
            objectName: "set-" + am.row.key
            y: named.height
            width: parent.width
            accessibleName: am.row.label
            from: am.row.from; to: am.row.to; stepSize: am.row.step
            Binding on value { value: am.value; restoreMode: Binding.RestoreNone }
            // shown while it is dragged, saved when it is let go
            onMoved: { pane.set.set(am.row.key, slide.value); if (!slide.pressed) pane.saveShared(am.row.key, slide.value); }
            onPressedChanged: if (!slide.pressed) pane.saveShared(am.row.key, slide.value)
        }
    }
    component Shareds: Column {
        id: rows
        required property string group
        readonly property var list: Shared.rows(pane.set.cfg.shared).filter(r => r.group === rows.group)
        width: pane.width
        spacing: LithicTokens.space.s2
        Repeater {
            model: rows.list.length      // by number, so that a change does not rebuild a slider being dragged
            delegate: Loader {
                id: slot
                required property int index
                readonly property var row: rows.list[slot.index]
                visible: !slot.row.hidden
                sourceComponent: slot.row.type === "toggle" ? toggle : slot.row.type === "step" ? step : choice
                Component { id: toggle; Switch { name: "set-" + slot.row.key; label: slot.row.label; on: pane.set.cfg.shared[slot.row.key]; onFlipped: on => pane.saveShared(slot.row.key, on) } }
                Component { id: step; Amount { row: slot.row } }
                Component {
                    id: choice
                    Segmented {
                        objectName: "set-" + slot.row.key
                        width: pane.width
                        accessibleName: slot.row.label
                        model: slot.row.options.map(o => o[1])
                        currentIndex: slot.row.options.findIndex(o => o[0] === pane.set.cfg.shared[slot.row.key])
                        onActivated: index => pane.saveShared(slot.row.key, slot.row.options[index][0])
                    }
                }
            }
        }
    }

    // above the first heading Ryoku shows nothing, so this is under it
    Heading { label: "Drawers" }
    Told { objectName: "problem"; text: pane.set.problem }
    CutRect {
        objectName: "waiting"
        visible: pane.set.pluginOn
        width: pane.width
        height: wait.height + 2 * LithicTokens.space.s4
        part: "card"
        fill: Lithic.paint("card")
        Column {
            id: wait
            anchors { left: parent.left; right: parent.right; top: parent.top; margins: LithicTokens.space.s4 }
            spacing: LithicTokens.space.s2
            Label { width: parent.width; wrapMode: Text.Wrap; text: "These drawers are waiting" }
            Label { width: parent.width; wrapMode: Text.Wrap; typeRole: "detail"; text: "The old Edge drawers plugin is on, and what you see on the edges is its. Nothing you change here shows until you switch over. Its tasks and notes stay in the plugin." }
            Plaque { objectName: "switch-over"; small: true; text: "Turn the plugin off and use these"; onClicked: pane.set.replacePlugin() }
        }
    }
    Repeater {
        model: pane.set.drawers
        delegate: Switch {
            id: row
            required property var modelData
            name: "on-" + row.modelData.drawerId
            label: row.modelData.name.charAt(0) + row.modelData.name.slice(1).toLowerCase()
            on: row.modelData.isOn
            onFlipped: on => pane.set.turn(row.modelData.drawerId, on)
        }
    }
    Plaque {
        objectName: "arrange"
        text: "Arrange drawers"
        small: true
        enabled: pane.set.drawing
        onClicked: pane.set.arrange()
    }

    Heading { label: "Style" }
    Shareds { group: "Style" }
    Heading { label: "Strips" }
    Shareds { group: "Strips" }
    Heading { label: "Opening" }
    Shareds { group: "Opening" }

    Heading { label: "Tile" }
    Switch { name: "tile-shown"; label: "Show on the desktop"; on: pane.tile.shown; onFlipped: on => pane.save("tile/shown", on) }
    Column {
        visible: pane.tile.shown
        width: pane.width
        spacing: LithicTokens.space.s2
        Row {
            spacing: LithicTokens.space.s2
            Plaque { objectName: "tile-pick"; small: true; text: pane.tile.image === "" ? "Choose an image" : "Change the image"; onClicked: files.open() }
            Plaque { objectName: "tile-clear"; small: true; visible: pane.tile.image !== ""; text: "Remove it"; onClicked: pane.save("tile/image", "") }
        }
        Told { text: pane.tile.image === "" ? "Without one it shows an icon." : pane.tile.image; elide: Text.ElideMiddle; wrapMode: Text.WrapAnywhere }
        Label { text: "Shape" }
        Loader {
            id: shapes
            width: pane.width
            active: pane.tile.shown
            source: "ShapePicker.qml"
            onLoaded: item.shape = Qt.binding(() => pane.tile.shape)
            Connections { target: shapes.item; function onChosen(shape) { pane.save("tile/shape", shape); } }
        }
    }
    Ui.FileDialogHost {
        id: files
        objectName: "tile-files"
        title: "Choose an image for the tile"
        nameFilters: ["Images (*.png *.jpg *.jpeg *.webp *.svg *.bmp *.gif)"]
        onAccepted: pane.save("tile/image", decodeURIComponent(files.selectedFile.toString().replace(/^file:\/\//, "")))
    }
}
