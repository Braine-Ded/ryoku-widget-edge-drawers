pragma ComponentBehavior: Bound
import QtQuick
import Lithic
import "../../../set"

// The tile's settings, in Ryoku's own pane for a widget. It holds nothing itself:
// it shows the set of drawers and changes it. Ryoku makes a tab of every heading.
Column {
    id: pane

    property string widget: ""           // set by Ryoku
    property var config: null
    property string faceId: ""
    readonly property bool openFirst: true
    property var set: DrawerSet
    readonly property var styles: [["ryoku", "Ryoku"], ["tab", "Tab"], ["cyber", "Cyber"], ["line", "Line"], ["bracket", "Bracket"]]

    width: parent ? parent.width : 0
    spacing: LithicTokens.space.s2

    component Heading: Label {
        readonly property bool ryoSection: true
        property string label: ""
        readonly property string gloss: ""
        text: label
        typeRole: "detail"
    }
    component Told: Label { width: parent ? parent.width : 0; wrapMode: Text.Wrap; typeRole: "detail"; visible: text !== "" }

    Heading { label: "Drawers" }
    Told { objectName: "problem"; text: pane.set.problem }
    Told { text: pane.set.pluginOn ? "The drawers wait while the Edge drawers plugin is on. Turn it off in Ryoku Settings › Add-ons." : "" }
    Repeater {
        model: pane.set.drawers
        delegate: Item {
            id: row
            required property var modelData
            width: pane.width
            height: flip.height
            Label {
                anchors { left: parent.left; right: flip.left; verticalCenter: parent.verticalCenter }
                text: row.modelData.name.charAt(0) + row.modelData.name.slice(1).toLowerCase()
            }
            Toggle {
                id: flip
                objectName: "on-" + row.modelData.drawerId
                anchors.right: parent.right
                Accessible.name: row.modelData.name
                // a click sets `checked` itself, which would end a plain binding
                Binding on checked { value: row.modelData.isOn; restoreMode: Binding.RestoreNone }
                onToggled: pane.set.turn(row.modelData.drawerId, flip.checked)
            }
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
    Segmented {
        objectName: "style"
        width: pane.width
        model: pane.styles.map(s => s[1])
        currentIndex: pane.styles.findIndex(s => s[0] === pane.set.cfg.shared.stripStyle)
        onActivated: index => { pane.set.set("stripStyle", pane.styles[index][0]); pane.set.commit(); }
    }
}
