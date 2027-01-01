pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import "kit"
import "cyber.js" as Cyber

// The body of an edge strip in the Cyber style: a plate with a step at its near end and a
// cut at the far one, slashes before the cut and a wire along the step. Nothing is drawn
// beside the name. The ends keep their size however long or thick the strip is. All of it
// is at most 6 px deeper than the strip's body.
Shape {
    id: cy
    required property Item strip

    readonly property real len: cy.strip.length
    readonly property real b: cy.strip.body
    // free at each end, beside the name or face
    readonly property real side: cy.len / 2 - (cy.strip.content > 0 ? cy.strip.content / 2 + 7 : 0)
    readonly property real step: Math.max(2, Math.min(9, cy.b * 0.4))
    readonly property real shoulder: Math.max(14, Math.min(46, Math.max(20, cy.len * 0.2), cy.side - 4))
    readonly property real cut: Math.min(14, cy.b * 0.65, cy.side)

    function turn(lines) { return lines.map(l => cy.strip.path(l)); }
    // the plate's side that faces into the screen, `by` px in
    function profile(by) {
        const s = cy.step, h = cy.shoulder, b = cy.b - by, l = cy.len;
        return [[by, 0], [by, b - s], [h - s, b - s], [h, b], [l - cy.cut, b], [l - by, b - cy.cut + by], [l - by, 0]];
    }

    preferredRendererType: Shape.CurveRenderer
    component Filled: ShapePath {
        property var lines: []
        strokeColor: "transparent"
        PathMultiline { paths: cy.turn(lines) }
    }
    component Line: ShapePath {
        property var lines: []
        fillColor: "transparent"
        strokeWidth: 1.3
        capStyle: ShapePath.FlatCap
        joinStyle: ShapePath.MiterJoin
        PathMultiline { paths: cy.turn(lines) }
    }

    Filled {
        fillColor: cy.strip.filled ? Theme.accent : Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, cy.strip.hovered ? 0.24 : 0.08)
        lines: [cy.profile(0).concat([[0, 0]])]
    }
    // not filled: an outline, open towards the screen's edge, on a dark rim
    Line { strokeColor: cy.strip.filled ? "transparent" : cy.strip.shade; strokeWidth: 3.5; lines: [cy.profile(0.75)] }
    Line { strokeColor: cy.strip.filled ? "transparent" : Theme.accent; strokeWidth: 1.5; lines: [cy.profile(0.75)] }
    // the wire: along the step and on to a pad, past the middle
    Line {
        readonly property real end: cy.len * 0.6
        strokeColor: Theme.accent
        lines: [[[3, cy.b - cy.step + 3], [cy.shoulder - cy.step - 1.5, cy.b - cy.step + 3], [cy.shoulder - 1.5, cy.b + 3], [end, cy.b + 3]], Cyber.pad(end + 2, cy.b + 3, 2)]
    }
    // slashes before the cut, as steep as it is, as many as there is room for
    Filled {
        readonly property real h: Math.min(cy.b - 7, 14)
        readonly property int n: h < 4 ? 0 : Math.max(0, Math.min(4, Math.floor((cy.side - 7 - h) / 7)))
        fillColor: n > 0 ? cy.strip.ink : "transparent"
        lines: {
            const out = [], y = (cy.b - h) / 2, x = Math.min(cy.len - 6, cy.len - cy.cut + cy.b - y - 7) - h;
            for (let i = 0; i < n; i++) { const a = x - 3.5 - i * 7; out.push([[a, y + h], [a + h, y], [a + h + 3.5, y], [a + 3.5, y + h], [a, y + h]]); }
            return out;
        }
    }
}
