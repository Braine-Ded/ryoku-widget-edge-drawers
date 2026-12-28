.pragma library
// Ryoku loads one plugin service per monitor. Only one of them may draw the
// drawers and own the IPC target; this module is shared by every instance in
// the shell's engine, so it elects that one.
var owner = null;
var waiting = [];     // the others, in the order they came
// survives the service being rebuilt (Ryoku rebuilds plugin services when
// plugins.json changes): each drawer's open state, unsaved setting edits, the
// todo list's notice, what can be undone in the task and event lists, the
// hardware the system drawer found, how often a drawer came to the front, and which
// groups of the settings pages are open
var state = { drawers: {}, pending: {}, notice: "", undo: [], undoEvents: [], sysShape: null, turns: 0, unfolded: {} };
function drawer(id) {
    if (!state.drawers[id]) state.drawers[id] = { mode: "", page: "main", openScreen: "" };
    return state.drawers[id];
}
function claim(o) {
    if (owner === null || owner === o) { owner = o; return true; }
    if (waiting.indexOf(o) < 0) waiting.push(o);
    return false;
}
function release(o) {
    waiting = waiting.filter(w => w !== o);
    if (owner !== o) return;
    owner = null;
    // all are told, for one may be about to go too; the first to answer leads
    const others = waiting;
    waiting = [];
    others.forEach(w => w.leaderLeft());
}
