pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import "kit"
import "layout.js" as Layout
import "look.js" as Look

// The visible handle of a drawer on its edge, in one of the styles below. It
// fills the item it is put in, which should be `depth` deep: everything a
// style draws lies within that. Every style grows with `thickness`, and is only
// its outline when not `filled`, with a dark rim to be readable over any window.
//
//   cyber    hard diagonal ends, slashes, a circuit line alongside
//   ryoku    a button in the desktop's own style, with the name
//
// A drawer can give a live `face` in place of its name, such as the time, which
// shows in every style. It is an Item with `style`, `ink` (its colour), `outlined`
// (nothing solid is behind it) and `vertical`, all set here.
Item {
    id: strip

    required property string style
    required property string edge
    required property string label
    required property bool showLabel
    property bool filled: true
    required property real thickness
    required property bool hovered
    required property real restOpacity   // 0..1
    property real fade: 1                // 0 once the drawer is out
    property Component face: null

    readonly property bool vertical: Layout.vertical(strip.edge)
    readonly property bool live: strip.face !== null
    readonly property bool named: strip.showLabel && !strip.live
    readonly property real length: strip.vertical ? strip.height : strip.width
    readonly property real circuitGap: 5
    // what is written on it, and the rim behind what has nothing solid behind it
    readonly property color ink: strip.filled ? Theme.accentInk : Theme.accent
    readonly property color shade: Qt.rgba(Theme.cardTop.r, Theme.cardTop.g, Theme.cardTop.b, 0.6)
    // the part inside the circuit line; the name needs 12 px of its own
    readonly property real body: strip.live ? Math.max(strip.faceDepth + 2, strip.thickness + 12)
        : strip.named ? strip.thickness + 12 : strip.thickness
    readonly property real depth: strip.body + (strip.style === "ryoku" ? 0 : strip.circuitGap + 1)
    // a name's or face's size is along the edge and in from it
    readonly property real faceLength: !faceItem.item ? 0 : strip.vertical ? faceItem.item.implicitHeight : faceItem.item.implicitWidth
    readonly property real faceDepth: !faceItem.item ? 0 : strip.vertical ? faceItem.item.implicitWidth : faceItem.item.implicitHeight
    // the shortest it can be and still show its name or its face, in any style:
    // the name is measured in the widest one
    readonly property real content: strip.live ? strip.faceLength : strip.named ? widest.advanceWidth : 0
    readonly property real least: Layout.stripLeast(strip.content, strip.thickness)
    TextMetrics {
        id: widest
        text: strip.label
        font { family: Look.font("cyber", Theme.font); pixelSize: 11; weight: Font.Bold; letterSpacing: 2 }
    }

    property real glow: strip.hovered ? 1 : strip.restOpacity
    Behavior on glow { NumberAnimation { duration: 120 } }
    opacity: strip.glow * strip.fade

    // a point `along` the strip, `off` px in from the screen edge
    function at(along, off) {
        const p = Layout.point(strip.edge, along, off, strip.width, strip.height);
        return Qt.point(p.x, p.y);
    }
    function path(points) { return points.map(p => strip.at(p[0], p[1])); }

    component Name: Text {
        // centred on what is left of the body, not on the whole depth
        readonly property point c: strip.at(strip.length / 2, strip.body / 2)
        x: c.x - width / 2; y: c.y - height / 2
        visible: strip.named
        rotation: strip.vertical ? -90 : 0
        text: strip.label
        color: strip.ink
        style: strip.filled ? Text.Normal : Text.Outline
        styleColor: strip.shade
        font.family: Look.font(strip.style, Theme.font)
        font.pixelSize: 11
        font.weight: Font.Bold
        font.letterSpacing: 1
    }
    component Stroke: ShapePath {
        property var lines: []
        fillColor: "transparent"
        strokeColor: Theme.accent
        strokeWidth: 1.5
        capStyle: ShapePath.FlatCap
        joinStyle: ShapePath.MiterJoin
        PathMultiline { paths: lines }
    }

    Loader {
        anchors.fill: parent
        sourceComponent: strip.style === "ryoku" ? ryoku : cyber
    }
    Item {
        // centred on what is left of the body, not on the whole depth
        readonly property point c: strip.at(strip.length / 2, strip.body / 2)
        x: Math.round(c.x); y: Math.round(c.y)
        Loader {
            id: faceItem
            x: -Math.round(width / 2); y: -Math.round(height / 2)
            sourceComponent: strip.face
            onLoaded: {
                const f = faceItem.item;
                f.style = Qt.binding(() => strip.style);
                f.vertical = Qt.binding(() => strip.vertical);
                f.outlined = Qt.binding(() => !strip.filled);
                f.ink = Qt.binding(() => strip.ink);
            }
        }
    }

    Component {
        id: ryoku
        Item {
            Loader { anchors.fill: parent; Component.onCompleted: setSource("kit/RyokuStrip.qml", { strip: strip }) }
            Name {}
        }
    }

    Component {
        id: cyber
        Item {
            id: cy
            readonly property real len: strip.length
            readonly property real b: strip.body
            readonly property real cut: Math.min(cy.b * 0.9, cy.len / 4)
            readonly property real wire: cy.b + strip.circuitGap
            // the slashes sit before the far end, when the name leaves room
            readonly property real lean: (cy.b - 8) * 0.7
            readonly property real slashAt: cy.len - cy.cut - cy.lean - 17
            readonly property bool slashed: cy.b >= 12 && cy.slashAt > cy.len / 2 + (strip.content > 0 ? strip.content / 2 + 6 : 0)
            readonly property var rim: strip.path([[1, 0], [cy.cut + 1, cy.b - 1], [cy.len - cy.cut - 1, cy.b - 1], [cy.len - 1, 0]])
            readonly property var slashes: {
                const out = [], from = cy.slashAt;
                for (let i = 0; i < 3; i++) out.push(strip.path([[from + i * 7, cy.b - 4], [from + i * 7 + cy.lean, 4]]));
                return out;
            }
            Shape {
                anchors.fill: parent
                preferredRendererType: Shape.CurveRenderer
                ShapePath {
                    fillColor: strip.filled ? Theme.accent : Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, strip.hovered ? 0.2 : 0)
                    strokeColor: "transparent"
                    PathPolyline { path: strip.path([[0, 0], [cy.cut, cy.b], [cy.len - cy.cut, cy.b], [cy.len, 0], [0, 0]]) }
                }
                // open towards the screen's edge, and half a line in, so that all of it shows
                Stroke { strokeColor: strip.filled ? "transparent" : strip.shade; strokeWidth: 3.5; lines: [cy.rim] }
                Stroke { strokeColor: strip.filled ? "transparent" : Theme.accent; lines: [cy.rim] }
                Stroke {
                    strokeWidth: 1.2
                    lines: [strip.path([[cy.len * 0.3, cy.wire], [cy.len * 0.7, cy.wire], [cy.len * 0.7 + strip.circuitGap, cy.b]])]
                }
                Stroke {
                    strokeColor: !cy.slashed ? "transparent" : strip.filled ? Theme.cardTop : Theme.accent
                    strokeWidth: strip.filled ? 2.5 : 1.5
                    lines: cy.slashes
                }
            }
            Name { font.letterSpacing: 2 }
        }
    }
}
