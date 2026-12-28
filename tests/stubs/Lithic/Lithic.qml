pragma Singleton
import QtQuick
// Ryoku's drawing library, as far as service/kit asks. A part it does not have is an
// error here, where the real one would draw nothing.
QtObject {
    readonly property color goldInk: "#c08040"
    readonly property color sel: "#d09050"
    property color onSel
    Component.onCompleted: onSel = "#101010"
    readonly property color fg: "#eeeeee"
    readonly property color fg2: "#aaaaaa"
    readonly property color fg3: "#777777"
    readonly property color vein: "#333333"
    readonly property var font: ({ sans: "Space Grotesk" })
    readonly property var style: ({ look: { icons: "Material Symbols Sharp" }, alpha: { hoverPlane: 0.06 }, size: { textFieldStrokeFocus: 2, textFieldLineFocus: 2 } })
    readonly property var paints: ["dialog", "dialogStroke", "menu", "menuStroke", "field", "fieldFocus", "fieldStroke", "fieldLine",
        "chip", "chipOn", "chipStroke", "chipInk", "chipOnInk", "rowOn", "switchOn", "focus", "progressRest"]
    readonly property var corners: ["drawer", "menu", "field", "chip", "chipOn", "rowHover", "iconButton", "button"]
    function paint(name) {
        if (name === "") return Qt.rgba(0, 0, 0, 0);
        if (paints.indexOf(name) < 0) throw new Error("no paint " + name);
        return Qt.color("#445566");
    }
    function alpha(c, a) { const k = Qt.color(c); return Qt.rgba(k.r, k.g, k.b, k.a * a); }
    function stateFill(base, ink, hovered) { return hovered ? alpha(ink, 0.1) : base; }
    function typeStyle() { return { weight: 500 }; }
}
