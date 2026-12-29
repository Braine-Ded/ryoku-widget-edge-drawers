pragma ComponentBehavior: Bound
import QtQuick
import Lithic
import shell.services as Ryoku
import stage.modules.common.widgets as Stage

// Ryoku's own shapes, to choose one from.
Flow {
    id: picker

    property string shape: ""
    signal chosen(string shape)
    readonly property var shapes: ["Circle", "Square", "Pill", "Oval", "Diamond", "Triangle", "Pentagon", "Gem", "Arch", "Fan", "SemiCircle", "Slanted",
        "Arrow", "ClamShell", "Cookie4Sided", "Cookie6Sided", "Cookie7Sided", "Cookie9Sided", "Cookie12Sided", "Clover4Leaf", "Clover8Leaf", "Flower",
        "Sunny", "VerySunny", "Burst", "SoftBurst", "Boom", "SoftBoom", "Puffy", "PuffyDiamond", "Bun", "Ghostish", "Heart", "PixelCircle", "PixelTriangle"]
    spacing: LithicTokens.space.s2

    Repeater {
        model: picker.shapes
        delegate: Item {
            id: one
            required property string modelData
            objectName: "shape-" + one.modelData
            width: 32; height: 32
            activeFocusOnTab: true
            Accessible.role: Accessible.RadioButton
            Accessible.name: one.modelData
            Accessible.checked: picker.shape === one.modelData
            Keys.onSpacePressed: picker.chosen(one.modelData)
            Keys.onReturnPressed: picker.chosen(one.modelData)
            Stage.MaterialShape {
                anchors.fill: parent
                anchors.margins: ma.containsMouse || one.activeFocus ? 1 : 3
                shapeString: one.modelData
                color: picker.shape === one.modelData ? Ryoku.Theme.primary : ma.containsMouse || one.activeFocus ? Ryoku.Theme.onSurfaceVariant : Ryoku.Theme.outlineVariant
            }
            MouseArea { id: ma; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: picker.chosen(one.modelData) }
        }
    }
}
