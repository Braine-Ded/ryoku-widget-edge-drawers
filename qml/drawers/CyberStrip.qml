pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import "kit"
import "cyber.js" as Cyber

// The body of an edge strip in the Cyber style: an armour plate with a shoulder at each
// end, hatched, and a circuit on it. The ends keep their size; a longer or thicker strip
// gets more on it. All of it is `reach` px deeper than the strip's body at most.
Shape {
    id: cy
    required property Item strip
    readonly property real reach: 6

    readonly property real len: cy.strip.length
    readonly property real b: cy.strip.body
    readonly property real mid: cy.len / 2
    // free at each end, beside the name or face
    readonly property real side: cy.mid - (cy.strip.content > 0 ? cy.strip.content / 2 + 7 : 0)
    readonly property real step: Math.max(2, Math.min(7, cy.b * 0.36))
    readonly property real shoulder: Math.max(14, Math.min(46, Math.max(20, cy.len * 0.17), cy.side - 4))
    // from a shoulder to the name, where the traces go
    readonly property real run: cy.side - cy.shoulder - 8
    readonly property bool chip: cy.b >= 26 && cy.run >= 34
    readonly property color faint: Qt.rgba(cy.strip.ink.r, cy.strip.ink.g, cy.strip.ink.b, 0.75)

    function turn(lines) { return lines.map(l => cy.strip.path(l)); }
    // the same at the other end
    function both(lines) { return lines.concat(lines.map(l => l.map(p => [cy.len - p[0], p[1]]))); }
    // the plate's side that faces into the screen, `by` px in
    function profile(by) {
        const s = cy.step, h = cy.shoulder, b = cy.b - by, l = cy.len;
        return [[by, 0], [by, b - s], [h - s, b - s], [h, b], [l - h, b], [l - h + s, b - s], [l - by, b - s], [l - by, 0]];
    }
    readonly property var rows: {        // how far in each trace is
        const n = cy.b < 14 || cy.run < 16 ? 0 : cy.b >= 34 ? 3 : cy.b >= 20 ? 2 : 1, out = [];
        for (let i = 0; i < n; i++) out.push(cy.b / 2 + (i - (n - 1) / 2) * 6);
        return out;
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
    // a second plate under the shoulders, which ends on a pad
    Line {
        readonly property real end: Math.min(cy.shoulder + 16, cy.mid - 16)
        strokeColor: Theme.accent
        lines: cy.both([[[3, cy.b - cy.step + 3], [cy.shoulder - cy.step - 1.5, cy.b - cy.step + 3], [cy.shoulder - 1.5, cy.b + 3]]
            .concat(end > cy.shoulder ? [[end, cy.b + 3]] : [])].concat(end > cy.shoulder + 4 ? [Cyber.pad(end + 2, cy.b + 3, 2)] : []))
    }
    // a chip's pins in the middle
    Filled {
        readonly property int n: Math.max(0, Math.min(11, 2 * Math.floor((cy.mid - Math.min(cy.shoulder + 16, cy.mid - 16) - 8) / 5) - 1))
        fillColor: Theme.accent
        lines: Cyber.pins(cy.mid - (n - 1) * 2.5 - 1, cy.b + 1.5, n, 5, 2, 3)
    }
    Filled {
        // no higher than lets one bar into a short shoulder
        readonly property real h: Math.min(cy.b - cy.step - 6, 11, (cy.shoulder - cy.step - 9.5) / 0.6)
        fillColor: h < 4 ? "transparent" : cy.strip.ink
        lines: h < 4 ? [] : cy.both(Cyber.hatch(5, cy.shoulder - cy.step - 1, (cy.b - cy.step - h) / 2, h, 1))
    }
    // traces from the shoulders to the name, out of a chip where there is room for one
    Line {
        readonly property real x: cy.shoulder + 7
        readonly property real y: cy.b / 2 - 7
        strokeColor: cy.faint
        strokeWidth: 1.2
        lines: {
            const near = [], far = [], n = cy.rows.length;
            cy.rows.forEach((r, i) => {
                const off = Math.abs(i - (n - 1) / 2) * 5, end = cy.side - off;
                far.push([[x + 4 + off, r], [end, r]], Cyber.pad(x + 2 + off, r, 2));
                near.push([[cy.chip ? x + 16 : x + 4 + off, r], [end, r]]);
                if (!cy.chip) near.push(Cyber.pad(x + 2 + off, r, 2));
            });
            if (cy.chip) near.push(Cyber.box(x, y, 14, 14), Cyber.box(x + 4, y + 4, 6, 6));
            return near.concat(far.map(l => l.map(p => [cy.len - p[0], p[1]])));
        }
    }
    Filled {
        readonly property real x: cy.shoulder + 7
        fillColor: cy.chip ? cy.faint : "transparent"
        lines: !cy.chip ? [] : Cyber.pins(x + 2, cy.b / 2 - 10, 3, 4, 1.5, 3).concat(Cyber.pins(x + 2, cy.b / 2 + 7, 3, 4, 1.5, 3))
    }
}
