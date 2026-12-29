import QtQuick
import QtTest
import Quickshell.Io
import "../qml/drawers"
import "../qml/components/desktopWidgets/edge-drawers"
import "../qml/drawers/leader.js" as Leader

// Nothing on the desktop. Placed as a popout, it is the quick view: the todo drawer's
// content through a stand-in for its DrawerCtl, which has to do what the real one does.
Item {
    id: top
    width: 440; height: 560
    Component { id: service; Main {} }
    Component { id: api; QtObject { property var pluginSettings: ({}); property var mainInstance } }
    Component { id: widget; Widget { anchors.fill: parent; active: true; density: "full" } }
    Component { id: hosted; Widget {} }
    TestCase {
        name: "Widget"
        when: windowShown
        // As Ryoku's hosts do: pluginApi first, then the density. On the desktop it
        // is only there so that Ryoku loads the drawers; its tile adds 18 px a side.
        function test_it_is_nothing_on_the_desktop_and_the_list_in_a_popout_data() {
            return [{ tag: "desktop", density: "compact", width: -36, list: false }, { tag: "popout", density: "full", width: 440, list: true }];
        }
        function test_it_is_nothing_on_the_desktop_and_the_list_in_a_popout(row) {
            Fake.reset(); Leader.owner = null;
            const svc = createTemporaryObject(service, top), a = api.createObject(svc);
            a.mainInstance = svc; svc.pluginApi = a;
            const w = createTemporaryObject(hosted, top);
            w.pluginApi = a; w.density = row.density; w.active = true; wait(20);
            compare(w.implicitWidth, row.width); compare(w.implicitHeight > 0, row.list);
            compare(findChild(w, "set-folder") !== null, row.list);
        }
        function test_choosing_the_task_folder_is_saved() {
            Fake.reset(); Leader.owner = null;
            Object.assign(Leader.state, { drawers: {}, pending: {}, arrangeScreen: "" });
            const svc = createTemporaryObject(service, top), a = api.createObject(svc);
            a.mainInstance = svc; svc.pluginApi = a;
            for (let i = 0; i < 6; i++) Fake.finishAll();
            const w = createTemporaryObject(widget, top, { pluginApi: a }); wait(20);
            const field = findChild(w, "set-folder"); verify(field);
            Fake.output.find = "0 t\n";
            let told = null;
            field.row.apply("/t", wrong => told = wrong);
            for (let i = 0; i < 6; i++) Fake.finishAll();
            compare(told, "");
            const saved = Fake.ran("ryoku-plugins-place").filter(c => c[2] === "settings").map(c => JSON.parse(c[3]));
            compare(saved[0].todo.folder, "/t");
        }
    }
}
