pragma Singleton
import QtQuick
QtObject {
    property var on: ({ "TEST-1": true })      // the monitors Ryoku has the tile on
    function get(key, monitor) { return key === "edgeDrawersEnabled" ? on[monitor] === true : undefined; }
}
