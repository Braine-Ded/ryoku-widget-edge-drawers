import QtQuick
import QtTest
import Quickshell.Io
import shell.modules.desktop.Singletons as Desktop
import "../qml/set"
import "../qml/components/desktopWidgets/edge-drawers"

// The tile and its settings pane, as Ryoku makes and drives them.
Item {
    id: top
    width: 400; height: 600
    Host { id: host }
    Component { id: tile; Widget {} }
    Component { id: pane; EdgeDrawersOptions {} }
    TestCase {
        name: "Widget"
        when: windowShown
        property var svc
        function init() { host.reset(); }
        function cleanup() { if (svc) svc.destroy(); svc = null; wait(0); }
        function test_the_tile_brings_the_drawers_and_shows_nothing() {
            const t = createTemporaryObject(tile, top); t.screen = { name: "TEST-1" };      // Ryoku sets it after
            compare(t.slotHidden, true); compare(DrawerSet.wanted, ["TEST-1"]);
            host.settle(); tryCompare(DrawerSet, "drawing", true); t.destroy(); wait(0);
            compare(DrawerSet.wanted, []);
            Desktop.Config.on = {};
        }
        function open(settings) { svc = host.start(settings); const p = createTemporaryObject(pane, top, { set: svc }); wait(20); return p; }
        function test_its_switches_and_the_layout_agree() {
            const p = open({}), todo = findChild(p, "on-todo"), cal = findChild(p, "on-calendar");
            compare([todo.checked, cal.checked], [true, false]);
            cal.toggle(); cal.toggled(); compare(svc.drawer("calendar").isOn, true); verify(host.saved().layout);
            svc.turn("calendar", false); compare(cal.checked, false);       // as the Arrange view does
            todo.toggle(); todo.toggled(); compare(svc.drawer("todo").isOn, false);
        }
        function test_the_style_is_chosen_there() {
            const p = open({}), s = findChild(p, "set-stripStyle"); compare(s.currentIndex, 0);
            s.activated(3); compare(host.saved().stripStyle, "line"); compare(s.currentIndex, 3);
        }
        // hidden until asked for; then a picture or an icon, in a shape
        function test_the_tile_can_be_shown_with_a_picture_in_a_shape() {
            const p = open({}), t = createTemporaryObject(tile, top, { set: svc });
            compare(t.slotHidden, true); compare(findChild(t, "face").item, null);
            const on = findChild(p, "tile-shown"); on.toggle(); on.toggled(); wait(0);
            compare(t.slotHidden, false); const face = findChild(t, "face").item; verify(face); compare(face.shape, "Circle");
            findChild(p, "tile-pick").clicked(); const files = findChild(p, "tile-files"); compare(files.opened, 1);
            files.selectedFile = "file:///home/test/my%20cat.png"; files.accepted();
            compare(host.saved().tile, { shown: true, image: "/home/test/my cat.png" }); compare(face.image, "/home/test/my cat.png");
            mouseClick(findChild(p, "shape-Heart")); compare(face.shape, "Heart"); tryCompare(face, "broken", true);
            findChild(p, "tile-clear").clicked(); compare(face.broken, false);
        }
        function test_the_pane_has_every_setting_the_drawers_share() {
            const p = open({});
            for (const k in svc.defaults.shared) verify(findChild(p, "set-" + k), k);
            const s = findChild(p, "set-stripThickness"); s.value = 14; s.moved(); compare(host.saved().stripThickness, 14);
        }
        function test_changing_a_setting_opens_no_drawer() {
            const p = open({ layout: { left: { anchor: "end", items: ["todo"], separators: [8, 8] } } });
            const s = findChild(p, "set-stripThickness"); s.value = 14; s.moved();
            findChild(p, "set-stripStyle").activated(1); wait(400);
            compare(svc.drawers.filter(d => d.peek !== "" || d.isOpen).length, 0);
        }
        function test_it_says_that_the_plugin_is_on_and_can_switch_over() {
            Fake.files[host.plugins] = JSON.stringify({ "edge-drawers": { enabled: true } });
            const p = open({}); verify(findChild(p, "waiting").visible); findChild(p, "switch-over").clicked();
            compare(Fake.ran("ryoku-plugins-place"), [["ryoku-plugins-place", "edge-drawers", "enabled", "false"]]);
            Fake.write(host.plugins, "{}"); tryCompare(findChild(p, "waiting"), "visible", false, 3000);
        }
        function test_arrange_opens_from_there() {
            const p = open({}); findChild(p, "arrange").clicked(); compare(svc.arrangeScreen, "TEST-1");
        }
        // Ryoku makes a tab of each: read from the pane's own children
        function test_its_headings_are_tabs() {
            const p = open({}), tabs = [];
            for (const c of p.children) if (c.ryoSection === true && c.label) tabs.push(c.label);
            compare(tabs, ["Drawers", "Style", "Strips", "Opening", "Tile"]);
        }
    }
}
