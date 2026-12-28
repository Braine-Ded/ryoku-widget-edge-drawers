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
}
