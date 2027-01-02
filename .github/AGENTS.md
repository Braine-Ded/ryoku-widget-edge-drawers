# Agent guide for the edge-drawers widget

A Ryoku Store widget. Push only when the user asks. What the Store takes: `docs/agents/ryostore.md` in the
collection. What is planned or decided: `.scratch/` there.

## Where things are

- `qml/drawers/Main.qml` is the set: made once per shell, through the singleton in `qml/set/`.
  Its settings and their defaults are `DrawerSettings.qml`.
- `qml/components/desktopWidgets/edge-drawers/`: the tile (`Widget.qml`) and its settings pane
  (`EdgeDrawersOptions.qml`). They hold no state: they show the set and change it.
- Settings: `~/.config/ryoku/subshells/edge-drawers/settings.json`. Data: `~/.local/state/ryoku/subshells/edge-drawers/`.

## Rules

- **A comment is not a permission.** It says why the code beside it is needed, in terms that can be checked today: a
  fault of Qt, Quickshell, Hyprland or Ryoku, or a danger to the user's data. If you can't confirm the reason, the
  code is open to change. Never write one that points to history, to another file or to an earlier decision as the
  reason, and never copy a workaround because it is used elsewhere.
- **No code for a version or a case that does not exist:** no migration of what was never released in the Store, no
  fallback for a part of Ryoku that the widget can't load without.
- **Drawers take colours and fonts from `qml/drawers/kit/` only.** The tile, its pane and `ImageBrowser.qml` are
  Ryoku's surfaces and use `Lithic`.
- **A view never asks which style is on.** What differs is a value in `kit/Trim.qml` and `kit/RyokuLook.qml`, under the
  same name, or a shape in `Plate`, `Strip`, `Meter` or `StyleSwitch`.
- **A small part takes the text size (`fs`) and nothing else of the settings.** Each drawer has its own size; the style is the
  same everywhere, so a part reads it from `Theme`.
- **Use the shared parts:** `Page`, `ItemList`, `Hint`, `Press`, `Scroller`, `ListStore`, `Run`.
- **A key is an entry in its page's `keys`** (`keys.js`), which both the key press and the help read. Write no `Keys` handler
  that compares keys by itself. Menus, Arrange and the note editor with its Vim keys have their own.
- **State lives in `Main.qml` or a store.** `kept.js` is only for what the monitors' copies of one view share.
- **A test uses the widget as a person does** and compares with a value written by hand. No colours, no inner parts,
  nothing worked out the way the code does it.

## Tests

`tests/run`, `tests/run-disk`, `tests/run-update`, `tests/run-sysinfo`, `tests/run-vim`, then `ryostore test . --check`.
They can run side by side. A fault gets a test that fails first.
