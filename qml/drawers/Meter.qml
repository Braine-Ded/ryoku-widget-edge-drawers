import QtQuick
import "kit"

// How full something is, in the style in force.
Item {
    id: meter
    required property var cfg
    property real part: 0                // 0..1
    readonly property bool high: meter.part > 0.9
    readonly property bool own: meter.cfg.stripStyle === "ryoku"

    height: meter.own ? meter.cfg.fontSize * 1.3 : 7
    // a row of a chip's pins
    Row {
        visible: !meter.own
        spacing: 2
        Repeater {
            id: pins
            model: meter.own ? 0 : Math.max(0, Math.floor((meter.width + 2) / 4))
            Rectangle {
                required property int index
                width: 2
                height: meter.height
                color: index >= Math.round(pins.count * Math.max(0, Math.min(1, meter.part))) ? Theme.hair : meter.high ? Theme.bright : Theme.accent
            }
        }
    }
    // by file name: it needs Ryoku's library
    Loader {
        id: picture
        anchors.fill: parent
        function show() { if (meter.own) picture.setSource("kit/RyokuMeter.qml", { meter: meter }); else picture.source = ""; }
        Component.onCompleted: picture.show()
    }
    onOwnChanged: picture.show()
}
