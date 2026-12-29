import QtQuick
import Lithic

// The body of an edge strip in Ryoku's own style: a button that grows out of the
// edge, so only the two corners facing into the screen are shaped.
CutRect {
    id: shape
    required property Item strip
    readonly property string edge: shape.strip.edge

    part: "button"
    cutTopLeft: shape.edge === "right" || shape.edge === "bottom" ? shape.cut : 0
    cutTopRight: shape.edge === "left" || shape.edge === "bottom" ? shape.cut : 0
    cutBottomLeft: shape.edge === "right" || shape.edge === "top" ? shape.cut : 0
    cutBottomRight: shape.edge === "left" || shape.edge === "top" ? shape.cut : 0
    fill: Lithic.stateFill(Lithic.sel, Lithic.onSel, shape.strip.hovered, false, false)

    // the scale of Lithic's rulers, along the screen edge
    Repeater {
        readonly property real length: shape.strip.vertical ? shape.height : shape.width
        model: Theme.ryoku.ruled ? Math.max(0, Math.floor((length - 9) / 8)) : 0
        Rectangle {
            required property int index
            readonly property real along: 8 + index * 8
            readonly property real tall: index % 5 ? 2 : 4
            x: shape.edge === "right" ? shape.width - tall : shape.edge === "left" ? 0 : along
            y: shape.edge === "bottom" ? shape.height - tall : shape.edge === "top" ? 0 : along
            width: shape.strip.vertical ? tall : 1
            height: shape.strip.vertical ? 1 : tall
            color: Lithic.onSel
            opacity: 0.6
        }
    }
}
