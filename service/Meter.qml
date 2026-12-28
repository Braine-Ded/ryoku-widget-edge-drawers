import QtQuick
import "kit"
import "look.js" as Look

// How full something is, in the style in force.
Item {
    id: meter
    required property var cfg
    property real part: 0                // 0..1
    readonly property bool high: meter.part > 0.9
    readonly property bool own: meter.cfg.stripStyle === "ryoku"

    height: meter.own ? meter.cfg.fontSize * 1.3 : 4
    Rectangle {
        visible: !meter.own
        anchors.fill: parent
        radius: Math.min(2, Look.of(meter.cfg.stripStyle).inner)
        color: Theme.tileBg
        Rectangle {
            width: parent.width * Math.max(0, Math.min(1, meter.part))
            height: parent.height
            radius: parent.radius
            color: meter.high ? Theme.bright : Theme.accent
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
