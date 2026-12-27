import QtQuick
import QtTest
import Quickshell.Io
import "../service"
import "../content"
import "../service/leader.js" as Leader

// The centred quick view shows the todo drawer's content through a stand-in for
// its DrawerCtl, which has to do what the real one does.
Item {
    id: top
    width: 440; height: 560
    Component { id: service; Main {} }
    Component { id: api; QtObject { property var pluginSettings: ({}); property var mainInstance } }
    Component { id: widget; Widget { anchors.fill: parent; active: true } }
    TestCase {
        name: "Widget"
        when: windowShown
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
