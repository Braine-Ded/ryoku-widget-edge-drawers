# Edge drawers

![Four drawers open over a terminal, in the Cyber style](assets/screenshots/drawers-cyber.webp)

| | |
|---|---|
| ![Todo, Tab style](assets/screenshots/todo-tab.webp) | ![Notes and calendar, Ryoku style](assets/screenshots/notes-calendar-ryoku.webp) |
| ![System and todo, Bracket style](assets/screenshots/system-todo-bracket.webp) | ![Arranging the drawers, Line style](assets/screenshots/arrange-line.webp) |

## What it does

Slide-out drawers on the edges of your screen, for Ryoku: a todo list, a system
monitor, a calendar with events, notes, and the system tray.

## How you use it

    ryoku plugin add https://github.com/Braine-Ded/edge-drawers

Hover a strip to peek, click inside to stay, press `?` for the keys. The gear has a
drawer's own settings, and "Arrange drawers…" moves them to any edge or turns them off.
What they share, style included, is in **Ryoku Hub > Add-ons > Edge drawers**.

Bind a key to a drawer:

    qs -c shell ipc call edgeDrawers toggle todo

After a login the drawers may stay away until `ryoku-shell plugin edge-drawers` has run
once. That is how Ryoku 2 loads plugins like this one.

## Why install it

Your lists and notes are one push of the pointer away, over any window, and everything
works from the keyboard. They follow Ryoku's style and colours, or wear one of four looks
of their own.

## What it touches

It runs small system tools to read your machine's state, and Ryoku's own commands to save
settings. It writes its own folder, and the folders or files you choose for tasks and
notes. No network, no privileged commands. [Every command and file](.github/MANUAL.md#what-it-runs-reads-and-writes)
is in the [manual](.github/MANUAL.md).

MIT licence.
