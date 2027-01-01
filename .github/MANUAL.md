# Edge drawers: the manual

Slide-out drawers on the edges of the screen, a widget for the Ryoku shell. Put any
drawer on any of the four edges, in any order, or turn it off, in the **Arrange
view**: open it from the widget's settings or with
`qs -c shell ipc call edgeDrawers arrange`. The settings all drawers share are in the
widget's settings and, the same ones, under "All drawers" in every drawer's gear. The
rest of the gear is that drawer's own.

## Adding it, and its settings

- Install it from the Store and turn on **Edge Drawers** among the desktop's widgets. Its
  tile is hidden, and the drawers appear on every monitor that has it.
- **Its settings:** edit the desktop and double-click the tile, or in any drawer's gear choose
  "Turn drawers on or off, arrange…". They have a tab of Ryoku's, Look, and four of ours: Drawers (on and off, Arrange),
  Strips, Opening and Tile. Strips and Opening each have a **Reset** for that tab;
  "Reset these for every drawer" in a gear does both. Neither touches the style, the layout,
  the tile or a drawer's own settings, which have their own "Reset" in the gear.
- A drawer you turn on slides out for a moment to show where it is. No other setting
  opens one.
- Coming from the plugin: turn the plugin off, then run `.github/carry-over` from a clone. It copies your tasks,
  notes, events and settings, and leaves the plugin's as they are.
- Removing the tile, or turning desktop widgets off, takes the drawers away. Nothing you
  wrote is lost.
- **If the older Edge drawers plugin is on**, the widget waits, so that there are never two
  sets. Its settings say so and have a button to turn the plugin off. The two keep their
  tasks, notes and settings apart.
- A drawer that cannot be loaded, or a settings file that cannot be read, is told of in a
  notification and in the widget's settings. The other drawers go on.

## The tile

Hidden until you turn on "Show on the desktop" under Tile. Then it shows an image of yours
or an icon without one. Its size, place and shape are Ryoku's own controls: **Preset**, under Look,
steps through Card, Circle and the 4, 9 and 12 sided cookie. Card follows Ryoku's corner radius, and in Original has two corners cut.
"A click opens" chooses what clicking it does: open these settings, the Arrange view or one
drawer (a second click closes it), run a command, or nothing. The command runs in `sh` as you, just as
a keybind's would, so quotes, pipes and `&&` work.

There are five drawers: a todo list, a system monitor, a calendar, notes and the
system tray. By default the system drawer and the todo list sit on the right edge
and the others are off.

They all work the same way. Hover a drawer's stretch of the screen edge to
peek, and it slides away when you leave. Click inside and it stays until you
click somewhere else; the pin keeps it until you say so. `?` lists the drawer's
keys and mouse actions, and the gear its own settings.

| Key | Does, in every drawer |
| --- | --- |
| F1 or Ctrl+/ | show the drawer's keys |
| Ctrl+, | settings: Up/Down or Tab move, Left/Right change (or close and open "Look"), Enter or Space flip or type |
| Ctrl+P | pin the drawer, or let it go |
| Up / Down, or Ctrl+K / Ctrl+J | move through a list, or scroll (calendar: Ctrl+K / Ctrl+J choose the event) |
| Ctrl+H / Ctrl+L | left and right: the category of tasks, the open note, the day, or into an app's menu and back |
| Ctrl+Shift+H / Ctrl+Shift+L | one level up: the category of tasks or notes, or the month |
| Ctrl+N | a new task, note or event |
| Ctrl+D, twice | delete the selected task, note or event, or hide the app. Any other key in between calls it off |
| Ctrl+Shift+D | delete the category shown, which asks what to do with what is in it; in the calendar, twice deletes the day's events |
| Ctrl+M | what right click does: the menu of the selected task, event or app, or of the note |
| Ctrl+Shift+M | the menu of the category or the day |
| Escape | go back from settings or keys, then close the drawer |

## Categories

The todo and the notes drawer can each be divided into categories, shown as a row
of tabs. The label button at the top makes the first one; until then there is no row.

- **All** shows everything. A task or note made there has no category; one made
  in a category belongs to it.
- Right click a task or a note, or press Ctrl+M, to move it to a category or to a
  new one.
- Right click a category for its menu: rename, move, delete, or add another. Or
  double-click it to rename it, drag it to change the order, and click its
  cross to delete it, which asks first. "Delete category" deletes no task or note:
  they are still under All. "Delete category and its tasks", or "its notes", deletes
  those too. One Ctrl+Z brings them all back, under All, since the category itself
  stays deleted.
- Tasks can be brought back until the shell restarts, up to 20 deletes back. Notes
  come back with what you had typed and not saved, but only until you type in a
  note, delete another or restart the shell. After that they are in the trash.

  | Key | Does |
  | --- | --- |
  | Ctrl+Shift+H / Ctrl+Shift+L, Ctrl+Shift+Tab / Ctrl+Tab, or Ctrl+PgUp / Ctrl+PgDn | the category before, or the next |
  | Ctrl+1 to Ctrl+9 | a category by its place; 1 is All |
  | Ctrl+M | the menu of the selected task, or the note, to move it and more |
  | Ctrl+Shift+N | a new category; Enter without a name makes none |
  | Ctrl+Shift+M | the menu of the category shown |

- In the todo drawer, "open" and "clear done" are about the category shown.
- A category of notes is a folder in the notes folder, and every folder there is a
  category, except hidden ones and those inside others. Moving a note moves its
  file; if the name is taken there, it gets a number. A folder that holds other
  things than notes stays when its category is deleted.

## Todo drawer

- Type a task and press Enter to add it. Click the circle to tick it.
- Double-click a task to edit it (empty text deletes it); hover and click the
  cross to delete. "Clear done" removes ticked tasks.
- Everything on a task also works from the keyboard:

  | Key | Does |
  | --- | --- |
  | Up / Down, or Ctrl+K / Ctrl+J | select a task |
  | Enter | add what you typed, or tick the selected task if the field is empty |
  | Ctrl+E | edit the selected task |
  | Ctrl+D, twice | delete the selected task |
  | Ctrl+Shift+M | a menu with "Clear done" (it asks if "Confirm before clearing" is on) |
  | Ctrl+Z | undo the last delete or clear (up to 20, until the shell restarts) |
  | Escape | clear the field, then close the drawer |

- If the task file is ever damaged, it is copied to a dated
  `todos.corrupt-*.json` beside it before anything is written, and the drawer
  says where.
- The tasks are kept in the widget's own folder, or in the one you choose under
  "Where tasks are kept" in the gear (a synced folder, say). They move there when
  you choose it. If that folder has a `todos.json` already, that list is used and
  the one from before stays where it was. A chosen folder that is missing, on a
  drive that is not mounted for example, is never made anew: the drawer says so and
  goes on when it is back. "Reset" leaves the folder as it is.
- The tasks are one JSON file, `todos.json`, not Markdown: a list of

      { "id": "mj3k2x91a", "text": "Call the bank", "done": false,
        "created": 1766830000000, "category": "Home" }

  with the newest first. `created` is in milliseconds since 1970, and a task in no
  category has no `category`. Another program may change the file: the drawer
  shows it at once, and keeps fields it does not know. The names and order of the
  categories are beside it in `todo-categories.json`.

## System drawer

The machine at a glance, in compact rows: CPU and GPU (usage, temperature),
memory and disks (used, total), network (down, up), battery (charge, draw,
time left), and the top three processes by CPU. CPU, GPU and network have small
graphs of the last 30 seconds.

- It reads only while it is open, once a second. Closed, it costs nothing. When
  it opens again, the graphs show what they had, dimmed, until new readings
  push it out.
- The top of the CPU and GPU graphs is 10, 25, 50 or 100%, the lowest that fits
  what is shown. The number beside them is the real one.
- It never wakes a sleeping NVIDIA GPU: the GPU row then says "asleep".
- Rows with no hardware behind them are hidden (no battery, no GPU that
  reports usage). Intel integrated graphics have no row: reading their usage
  needs root. Each row can be turned off in the drawer's settings.
- CPU figures, the processes' included, are shares of the whole machine.
- Read-only.

## Calendar drawer

A month, the events of the chosen day, and a field to add one. Its strip shows
the date and the time: on one line, or on a side edge also stacked upright. It can
also show a text instead.

- The arrows choose a day, Page Up/Down or the wheel change the month, Home goes
  back to today.
- Type `14:00 dentist`, `14:00-15:00 dentist`, or just `dentist` for all day, and
  press Enter. Ctrl+J / Ctrl+K select an event, Ctrl+E or a double click changes it,
  Ctrl+D twice deletes it and Ctrl+Z brings it back.
- Ctrl+H / Ctrl+L go by day and Ctrl+Shift+H / Ctrl+Shift+L by month. Right click an
  event or a day for its menu. Ctrl+Shift+D twice deletes the day's events; one Ctrl+Z
  brings them all back.
- The events are this drawer's own; they are not shared with any other calendar.

## Notes drawer

Notes in tabs, each a `.md` or `.txt` file of its own. The + after the last tab, or Ctrl+N, starts a new one in the
category shown.

- Only Ctrl+S writes a note's file. What you type
  goes to a draft within two seconds, so neither closing the drawer nor a crash
  loses it. A dot on the tab means unsaved.
- Double-click a note's tab, or press F2, to name it. That renames its file. One
  you never named goes by its first line until you save it.
- New notes go to the widget's own folder, or to the one you choose in the gear.
  Ctrl+Shift+S keeps one somewhere else, and Ctrl+O opens any `.md` or `.txt` file.
- Ctrl+L and Ctrl+H go to the next open note, or the one before. Ctrl+J and Ctrl+K
  scroll the note.
- Ctrl+I lists every note. Deleting moves a note to the trash, and Ctrl+Z
  brings it back. A file that is not text stays in the trash: take it back from there.
- A file another program changed is never written over: yours is saved beside
  it as "(mine)".
- Ctrl+U shows the note as Markdown.
- Vim keys are off until you turn them on with "Vim" or in the gear. They are an
  imitation of the everyday ones, not vim itself.

## Tray drawer

The apps in the system tray, for a desktop without a bar.

- Click an app to open it, right click for its menu, middle click for its second
  action, and turn the wheel over its icon to scroll on it. Menus open inside the
  drawer.
- With the keyboard, type a name to select an app; Enter opens it and Right or Ctrl+M shows
  its menu.
- The drawer closes once you have opened an app or chosen from a menu, unless it is
  pinned.
- Ctrl+D twice, or the eye on a row, hides an app. Ctrl+I, or "Hidden" at the bottom, lists
  the hidden ones, to bring them back.
- The strip shows the apps' icons, or the drawer's name if you prefer that.
- It works beside a bar's own tray. One thing to know: if Ryoku's background program
  (`ryoku-shell`) ever crashes while this drawer is on, tray icons may be missing
  everywhere until `systemctl --user restart ryoku-shell`.

## Layout

- What has a place on an edge is a drawer's strip. The drawer itself is as
  large as you like: it opens at the middle of its strip, moved only as far as it
  must to stay on the screen.
- Each strip can have a text of your own, up to 16 characters, in its drawer's gear.
- Drag either end of a strip in the Arrange view (or press + and -, or use its
  gear) to make it longer or shorter, from what is written on it up to the next
  strip. One that is alone can take the whole edge. The strip is also what you
  hover, so a shorter one is harder to hit; that goes for the invisible zone too,
  with strips off. Every strip is as thick as "Strip thickness" says.
- Open drawers may overlap. The one opened last lies on top. One you only
  hovered closes when it is covered; one you clicked in or pinned is greyed out
  until it is free again, or until you click it.
- Each edge holds its drawers in order with a separator before, between and
  after them. Its anchor (start, center or end) picks the separator that
  stretches to fill what is left; the others are set by where you put the drawers. A strip that grows
  (one more tray icon) pushes only the strips beyond it, away from the anchor.
- Too long for the screen: the separators you set shrink first, then the
  strips. So a strip can go all the way to either end of its edge, and
  stays on the screen when another one grows. Pushed all the way to an end, it
  is held there: it stays when the other strips get longer or shorter, until
  you move it off again or change the edge's anchor.
- A drawer's width and height are in its gear, under "Look" (click it to open it). On "Auto" the height follows the
  content; otherwise the list inside fills the drawer, or scrolls.
- A settings page taller than the drawer grows from where the drawer is, only
  while it is open.
- Drawers keep out of the space Ryoku's bar and dock reserve, and leave a hidden
  bar the pixel it is hovered by. The border Ryoku draws around the screen does
  belong to the drawer, so pushing the pointer against the very edge opens it
  (Hyprland only; elsewhere the last few pixels don't react).
- A bar or dock that hides itself in the other bar styles (QS Bar, Orpheus,
  Python) reserves nothing, so a drawer on the same edge covers part of the
  strip that reveals it. Keep them on different edges.
- New drawers that arrive with an update start off.

## Style, edge strips and opening

These are in the widget's settings and under "All drawers" in every gear, and apply to
every drawer.

- **Style** is Ryoku's own switch, and the same for all drawers and their strips. In the widget's settings it is under
  **Look**; it is also in the tile's right-click menu while you edit the desktop. The colours are always Ryoku's.

  | Style | Drawer | Strip |
  | --- | --- | --- |
  | Ryoku (the default) | as Ryoku's own windows, in the style chosen in Ryoku Settings > Appearance > Style: Lithic, Material, Adwaita or Fluent. It changes with it at once | a button of that style, with the drawer's name |
  | Original | armour with a circuit on it: a stepped outline, hatching and traces; what is selected turns solid; code font | a plate with slanted ends, slashes before one of them and a line alongside |

  If a Ryoku has no library to draw its style with, Original is drawn instead. Before 1.1.0 there were more styles of
  ours. If you had chosen Tab, Cyber, Line or Bracket, you now have Original.
- **Fill the strips**, on at first. Off, a strip is only its outline and its name, in either style.
- **Fill**, while they are filled: **Accent** is Ryoku's accent, which follows your wallpaper.
  **Background** is the background of the drawers, with the outline and the name in the accent.
- An edge strip is a visible handle that marks where a drawer is. While strips
  are on, they are the only trigger, and they can open on click instead of
  hover. Turned off, a drawer has an invisible hover zone instead.
- Also there: names on or off, thickness, opacity until hovered, the open and
  close delays, and whether a click inside keeps a drawer open until a click
  elsewhere.

## Keyboard

The widget binds no keys. Bind a key to one drawer's command, for example in
Ryoku Settings > Windows > Keyboard shortcuts:

    qs -c shell ipc call edgeDrawers toggle todo
    qs -c shell ipc call edgeDrawers toggle system
    qs -c shell ipc call edgeDrawers toggle calendar
    qs -c shell ipc call edgeDrawers toggle notes
    qs -c shell ipc call edgeDrawers toggle tray

The same target takes `open`, `close`, `settings` and `state`, each with the
drawer's name, and `arrange`.

In the Arrange view:

| Key | Does |
| --- | --- |
| H J K L, or the arrows | select the next drawer that way: along the edge, around the corner, across, or in the middle, where the drawers that are off are |
| Shift + those | carry the selected drawer that way: past its neighbour, around the corner, into the middle to turn it off, or from there to an edge to turn it on |
| Ctrl + those | nudge it along its edge (with Shift: 1 px) |
| + / - | make its strip longer or shorter (Ctrl: 1 px) |
| D twice, or X or Delete | turn it off |
| U | undo the last change, and the ones before it, since the view opened |
| M or Enter, right click | the drawer's menu |
| Shift+M | the edge's menu, which can also turn all its drawers off |
| A | change the edge's anchor |
| Tab | the next drawer, wherever it is |
| , | leave for the widget's settings |
| ? or F1 | show the keys |
| Escape or Q | save and leave |

So Shift+L puts a drawer that is off on the right edge, and Shift+H takes it off again.
Ctrl+M, Ctrl+, and Ctrl+/ work here too, as in the drawers.

The mouse can do all of it too. **Done** on the card in the middle saves and
leaves. **More** on it shows the keys, and which way drawers on the selected
drawer's edge grow: away from the edge's anchor. Drag a drawer
along its edge: its neighbours step aside as it passes. Pull it away from the
edge and it is in your hand; bring it to another edge and it clicks on there, or
let go anywhere and it goes to the closest edge, where the outline is. Dropped on
the card in the middle it is turned off. Dragged with the right button it comes off its edge
at once, and Escape puts it back. Drag
either end of a drawer to resize it. The space between drawers is what they leave.

## Where Ryoku has it

It is a Store item of components only. Ryoku loads the tile
(`qml/components/desktopWidgets/edge-drawers/Widget.qml`) on each monitor that has the widget,
and the settings pane beside it. Every tile joins one set of drawers, made once per shell.

## Why the drawers are not in the tile

A tile lies on the wallpaper, under every window. So the set (`qml/drawers/Main.qml`) draws each
drawer as a layer surface of its own, on the monitors that have a tile. It stops when the last tile
is gone for 5 seconds (a reload brings it back sooner), at once when you turn the widget off, and
it does not draw while the plugin is on or an update has replaced it.

## What it runs, reads and writes

- While the system drawer is open, runs its own `bin/edge-drawers-sysinfo`
  once a second. That script reads `/proc` and `/sys` (CPU, memory, network,
  processes, battery, sensors) itself and with `cat` and `getconf`, runs
  `df` for the use of local disks, and runs `nvidia-smi` (optional; only on NVIDIA machines)
  only when the GPU is already awake. `timeout` ends those two if they hang. It also runs once when the shell loads,
  to learn which hardware there is, so the drawer's size on the edge is known
  before it first opens.
- Runs `mkdir -p` for its own folders and `cp` to back up a damaged file of its own.
- Runs `notify-send` when a drawer or its settings file cannot be loaded.
- Runs the command you typed for the tile, with `sh -c`, when you click the tile.
- Runs `ryoku-plugins-place edge-drawers enabled false` when you press "Turn the plugin off and
  use these". It reads `~/.config/ryoku/plugins.json` to know whether the plugin is on.
- Reads and writes its settings in `$XDG_CONFIG_HOME/ryoku/subshells/edge-drawers/settings.json`. A
  change made there by another program shows at once.
- Reads the image you choose for the tile, and lists the folders you browse to find it.
- Reads and writes, in `$XDG_STATE_HOME/ryoku/subshells/edge-drawers/`: `todos.json`
  (an array of `{ id, text, done, created, category }`), `todo-categories.json`, `events.json` (an array of `{ id, date,
  time, endTime, text }`), `notes.json`
  (the open tabs, and the order of the categories), `drafts/`, `notes/`, and `tray.json` (the hidden tray apps).
- When you choose a folder for the tasks: `mkdir -p` to make it, `find` to look in
  it, and `mv -n` to move `todos.json` and `todo-categories.json` there. They are
  then read and written in that folder, with any `todos.corrupt-*.json`.
- Otherwise it writes outside its own folder only notes, only where you put them: in the
  folder chosen in the gear and its categories' folders, with Ctrl+Shift+S, or by
  saving or renaming a file you opened.
- While the notes drawer is on an edge, runs `mkdir -p` for its folders, `find` to
  list notes and folders, `rm` on its own drafts and on the copy it makes for the trash if that fails, `mv -n` to rename or
  move a note or a category, `rmdir` on an empty category, and `gio trash` when you delete or
  move a note.
- While the tray drawer is on an edge, talks to the tray apps over the session bus and
  runs `ryoku-shell icons <name>` to find icons they give by name.
- No network access and no privileged commands of its own.

## Colours and Ryoku's library

`qml/drawers/kit/` is the only place that knows them. `Theme` has the colours and fonts every
view uses. The `Ryoku*.qml` files beside it draw the Ryoku style with `import Lithic`,
and are loaded by file name, so nothing else depends on that library.

## Adding a drawer

Its content is a `DrawerBody` (`qml/drawers/DrawerBody.qml`): the drawer's own page,
its settings and its keys as data. `qml/drawers/Main.qml` gets a `DrawerCtl` for it, with the
file's name and what it is given, and its defaults. The header, settings, help, strip, window, layout and saving are
shared and need nothing more.

## Tests

`tests/run` runs everything offscreen, or only the files named:
`tests/run tst_drawer.qml`. Quickshell's types are stand-ins (`tests/stubs`), and so is
Ryoku's `Lithic` library.
`tests/run-disk` checks the notes on a real disk: a full one, being killed while
typing, the trash, moving notes between categories, and moving the tasks to another folder. `tests/run-vim` compares the vim keys with vim itself.
`tests/run-update` updates the widget in Quickshell itself, from one version to the next. `tests/run-sysinfo` runs the system drawer's script on a made-up machine, with programs that hang. They are
left out of `git archive`, so an install from an export skips them.

To have the tests and `ryostore test --check` run on what is staged before each commit, run
`git config core.hooksPath .githooks` once in a clone. It takes about 15 seconds;
`git commit --no-verify` skips it.
