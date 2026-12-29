import QtQuick
import QtQuick.Effects
import shell.services as Ryoku
import shell.barkit as Style
import stage.modules.common.widgets as Stage

// What the tile shows when it is on the desktop: a picture cut to one of Ryoku's own
// shapes, or the drawers' icon on it. A file of its own, so that a hidden tile
// loads none of it.
Item {
    id: face

    property string image: ""            // a path
    property string shape: "Circle"
    readonly property bool broken: face.image !== "" && picture.status === Image.Error
    readonly property bool pictured: picture.status === Image.Ready

    Stage.MaterialShape {
        id: plate
        width: face.width
        height: face.height
        shapeString: face.shape
        color: Ryoku.Theme.surfaceContainer
        visible: !face.pictured
    }
    Style.MaterialIcon {
        anchors.centerIn: parent
        visible: !face.pictured
        text: face.broken ? "broken_image" : "side_navigation"
        font.pixelSize: face.width * 0.42
        color: Ryoku.Theme.primary
    }
    Image {
        id: picture
        anchors.fill: parent
        source: face.image === "" ? "" : "file://" + face.image.split("/").map(encodeURIComponent).join("/")
        fillMode: Image.PreserveAspectCrop
        // no larger than it is shown, whatever the file is
        sourceSize: Qt.size(Math.ceil(face.width * Screen.devicePixelRatio), Math.ceil(face.height * Screen.devicePixelRatio))
        asynchronous: true
        visible: false
    }
    Item {
        id: cut
        anchors.fill: parent
        layer.enabled: true
        visible: false
        Stage.MaterialShape { width: face.width; height: face.height; shapeString: face.shape; color: "white" }
    }
    MultiEffect {
        anchors.fill: parent
        visible: face.pictured
        source: picture
        maskEnabled: true
        maskSource: cut
        maskThresholdMin: 0.5
        maskSpreadAtMin: 1
    }
}
