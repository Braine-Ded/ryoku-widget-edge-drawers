pragma ComponentBehavior: Bound
import QtQuick
import "kit"

// The keys and mouse actions of a drawer: its own, then those they all have.
// F1 or Ctrl+/ opens it; so does the `?` button. Up and Down scroll it.
//
// own: [[title, [[keys, what they do], ...]], ...]
Page {
    id: root

    title: "Keys"
    spacing: 2
    property var own: []

    readonly property var sections: root.own.concat([
        ["Drawer", [
            ["Click elsewhere", "close it"],
            ["The pin, Ctrl+P", "keep it open, or not"],
            ["F1, Ctrl+/", "these keys"],
            ["Ctrl+,", "settings"],
            ["Escape", "go back, then close"]
        ]],
        ["Settings", [
            ["Up / Down, Tab, Ctrl+K / Ctrl+J", "move between settings"],
            ["Left / Right, Ctrl+H / Ctrl+L", "change the setting"],
            ["Enter, Space", "flip a switch, the next choice, or type"]
        ]]
    ])

    Keys.onPressed: event => {
        const step = root.fs * 2, ctrl = event.modifiers === Qt.ControlModifier;
        if (event.key === Qt.Key_Down || (ctrl && event.key === Qt.Key_J)) root.flick.scroll(step);
        else if (event.key === Qt.Key_Up || (ctrl && event.key === Qt.Key_K)) root.flick.scroll(-step);
        else return;
        event.accepted = true;
    }

    Repeater {
        model: root.sections
        delegate: Column {
            id: sec
            required property var modelData
                width: parent ? parent.width : 0
            spacing: 2
            SectionLabel {
                base: root.fs
                topPadding: 10
                bottomPadding: 2
                text: sec.modelData[0]
            }
            Repeater {
                model: sec.modelData[1]
                delegate: Item {
                    id: row
                    required property var modelData
                    width: sec.width
                    height: Math.max(keyText.implicitHeight, what.implicitHeight) + 6
                    PlainLabel {
                        id: keyText
                        width: parent.width * 0.42
                        text: row.modelData[0]
                        wrapMode: Text.Wrap
                        color: Theme.bright
                        fs: root.fs - 1
                        strong: true
                    }
                    PlainLabel {
                        id: what
                        anchors.left: keyText.right
                        anchors.leftMargin: 8
                        anchors.right: parent.right
                        text: row.modelData[1]
                        wrapMode: Text.Wrap
                        color: Theme.dim
                        fs: root.fs - 1
                    }
                }
            }
        }
    }
}
