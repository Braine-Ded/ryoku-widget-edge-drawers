import QtQuick
import Lithic

// A Plate in Ryoku's own style. It names the part, and the library gives the
// corner, the colour and the line which that part has in the style in force.
CutRect {
    id: shape

    required property Item plate
    readonly property bool chosen: shape.plate.chosen
    readonly property bool typing: shape.plate.part === "field" && shape.chosen
    // the corner, the fill and the line of each part; "" is none
    readonly property var names: ({
        panel: ["drawer", "dialog", "dialogStroke"],
        menu: ["menu", "menu", "menuStroke"],
        field: ["field", "field", shape.chosen ? "fieldFocus" : "fieldStroke"],
        chip: shape.chosen ? ["chipOn", "chipOn", ""] : ["chip", "chip", "chipStroke"],
        button: ["button", "", ""],
        row: ["rowHover", shape.chosen ? "rowOn" : "", ""],
        day: ["iconButton", shape.plate.filled ? "switchOn" : shape.chosen ? "rowOn" : "", shape.plate.filled && shape.chosen ? "focus" : ""]
    })[shape.plate.part]
    readonly property color base: shape.plate.main ? Lithic.sel : Lithic.paint(shape.names[1])

    part: shape.names[0]
    fill: shape.plate.panel ? Lithic.alpha(shape.base, shape.plate.cover)
        : Lithic.stateFill(shape.base, shape.plate.ink, shape.plate.hovered, false, false)
    strokeColor: Lithic.paint(shape.names[2])
    // a line that is not seen would still make the fill smaller
    strokeWidth: shape.strokeColor.a === 0 ? 0 : shape.typing ? Math.max(1, Lithic.style.size.textFieldStrokeFocus) : shape.plate.filled ? 2 : 1

    // Fluent marks the field in use with a line at its foot
    Rectangle {
        visible: shape.typing && height > 0
        anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: 1 }
        height: Lithic.style.size.textFieldLineFocus
        color: Lithic.paint("fieldLine")
    }
}
