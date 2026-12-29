# Agent guide for the edge-drawers widget

The Store widget made from the `edge-drawers` plugin. **A local copy: never push it.** Its one
remote, `plugin`, is the plugin's folder. Plan: `.scratch/edge-drawers-widget/spec.md` in the
collection. What the Store takes: `docs/agents/ryostore.md` there.

- Until the plugin is frozen, change only what touches Ryoku. Fix a view, store or key in the
  plugin, then `git fetch plugin && git merge plugin/master`.
- `qml/drawers/Main.qml` is the set: all logic, once per shell through the singleton in `qml/set/`. Its first
  comment has the rules for when it draws; each stands for something that broke.
- `qml/components/desktopWidgets/edge-drawers/`: the tile (`Widget.qml`) and its settings pane
  (`EdgeDrawersOptions.qml`). Both are thin. `EdgeDrawers` in that name is the roster's prefix.
- Colours come from `qml/drawers/kit/` only. No `Ryoku.PluginKit`.
- Settings: `~/.config/ryoku/subshells/edge-drawers/settings.json`. Data:
  `~/.local/state/ryoku/subshells/edge-drawers/`. Never the plugin's folder.
- Tests: `tests/run`, `tests/run-disk`, `tests/run-update` (an update, in Quickshell itself),
  `tests/run-carry`, `tests/run-sysinfo`, `tests/run-vim`, then `ryostore test . --check`.
- `.github/carry-over` copies the plugin's data and settings here; `--replace` for data that is here already. Run on the real data 2026-12-29.
