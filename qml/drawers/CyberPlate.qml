pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import "kit"
import "cyber.js" as Cyber

// What a Plate is in the Cyber style: armour with a circuit on it. The panel draws up
// to 7 px outside itself, and inside itself only where nothing is written.
Item {
    id: cy
    required property Item plate
    readonly property real r: width - 0.5
    readonly property real b: height - 0.5
    readonly property bool marked: width > 60 && cy.plate.chosen && (cy.plate.part === "row" || cy.plate.part === "field")    // in use

    component Filled: ShapePath {
        property var lines: []
        strokeColor: "transparent"
        PathMultiline { paths: lines.map(l => l.map(p => Qt.point(p[0], p[1]))) }
    }
    component Line: ShapePath {
        property var lines: []
        fillColor: "transparent"
        strokeWidth: 1.2
        joinStyle: ShapePath.MiterJoin
        PathMultiline { paths: lines.map(l => l.map(p => Qt.point(p[0], p[1]))) }
    }
    function veil(a) { return Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, a); }

    Loader { anchors.fill: parent; sourceComponent: cy.plate.panel ? panel : small }

    Component {
        id: panel
        Shape {
            id: p
            // the outline goes `out` px past the panel and `dent` px into its margin, where
            // nothing is written; a low panel has straight sides
            readonly property real out: 7
            readonly property real dent: 5
            readonly property real cut: 34
            readonly property bool tall: height > 220
            readonly property real tab: width * 0.44
            readonly property real foot: width * 0.38
            readonly property real lt: height * 0.3      // the dent in the left side
            readonly property real lb: height * 0.62
            readonly property real rb: height * 0.56     // where the right side comes out
            readonly property real d: out + dent
            readonly property real x1: width + out
            readonly property real y1: height + out
            preferredRendererType: Shape.CurveRenderer
            Line {
                fillColor: cy.plate.base
                strokeColor: Theme.accent
                lines: [[[-p.out, 13], [18 - p.out, -p.out], [p.tab, -p.out], [p.tab + p.d, p.dent], [p.width - p.dent - 10, p.dent], [p.width - p.dent, p.dent + 10]]
                    .concat(p.tall ? [[p.width - p.dent, p.rb], [p.x1, p.rb + p.d]] : [[p.width - p.dent, p.height - p.cut + p.dent]],
                        p.tall ? [[p.x1, p.y1 - p.cut], [p.x1 - p.cut, p.y1]] : [[p.width - p.cut, p.y1]],
                        [[p.foot, p.y1], [p.foot - p.d, p.height - p.dent], [p.tall ? 8 : 3, p.height - p.dent], [-p.out, p.height - p.dent - (p.tall ? 13 : 8)]],
                        p.tall ? [[-p.out, p.lb + p.d], [p.dent, p.lb], [p.dent, p.lt + p.d], [-p.out, p.lt]] : [],
                        [[-p.out, 13]])]
            }
            // hatching where the plate steps down, and under its foot
            Filled { fillColor: Theme.accent; lines: Cyber.hatch(p.tab + 12, p.tab + 12 + 52, -5.5, 8, -1).concat(Cyber.hatch(8, 8 + 42, p.height - 2, 8, 1)) }
            // a chip's pins in the dents of the sides
            Filled {
                readonly property int n: p.tall ? Math.max(4, Math.min(12, Math.floor((p.lb - p.lt - p.d - 12) / 6))) : 0
                fillColor: n ? Theme.accent : "transparent"
                lines: Cyber.pins(-1, (p.lt + p.lb + p.d) / 2 - n * 3, n, 6, 4, 2.5, true).concat(Cyber.pins(p.width - 3, p.rb - n * 6 - 4, n, 6, 4, 2.5, true))
            }
            // two faint traces inside the cut corner
            Line {
                strokeColor: p.tall ? cy.veil(0.4) : "transparent"
                lines: [4, 7].map((d, i) => [[p.width * (0.68 + i * 0.07), p.y1 - d], [p.x1 - p.cut - d * 0.4, p.y1 - d], [p.x1 - d, p.y1 - p.cut - d * 0.4], [p.x1 - d, p.height * (0.76 + i * 0.05)]])
            }
        }
    }

    Component {
        id: small
        Shape {
            id: s
            readonly property real cut: Math.min(7, height / 3)
            readonly property bool today: cy.plate.part === "day" && cy.plate.filled
            preferredRendererType: Shape.CurveRenderer
            Line {
                fillColor: cy.plate.base
                strokeColor: cy.plate.solid && cy.plate.chosen ? Theme.bright : cy.marked && cy.plate.part === "row" ? cy.veil(0.45)
                    : cy.plate.chosen ? Theme.accent : cy.plate.boxed ? Theme.hair : "transparent"
                strokeWidth: cy.plate.solid && cy.plate.chosen ? 2 : 1
                lines: [[[0.5, 0.5], [cy.r - s.cut, 0.5], [cy.r, s.cut], [cy.r, cy.b], [s.cut, cy.b], [0.5, cy.b - s.cut], [0.5, 0.5]]]
            }
            Filled {
                fillColor: cy.marked || s.today ? Theme.accent : cy.plate.well ? cy.veil(0.5) : "transparent"
                // today is a chip; what is in use has a bar before it and pins behind it
                lines: s.today ? Cyber.pins(-3, s.height / 2 - 6, 3, 5, 2, 2.5, true).concat(Cyber.pins(s.width + 1, s.height / 2 - 6, 3, 5, 2, 2.5, true))
                    : !cy.marked && !cy.plate.well ? []
                    : [Cyber.box(0, 2, 3, s.height - s.cut - 4)].concat(cy.marked ? Cyber.pins(s.width + 1, s.height / 2 - 6, 3, 5, 3, 2.5, true) : [])
            }
        }
    }
}
