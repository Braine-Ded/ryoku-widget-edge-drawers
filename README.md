# Edge drawers

![Notes and calendar, Ryoku style](preview.webp)

| | |
|---|---|
| ![Todo, Tab style](screenshots/todo-tab.webp) | ![Four drawers, Cyber style](screenshots/drawers-cyber.webp) |
| ![System and todo, Bracket style](screenshots/system-todo-bracket.webp) | ![Arranging the drawers, Line style](screenshots/arrange-line.webp) |
| ![Settings, and the tile with a picture](screenshots/settings-tile.webp) | |

## What it does

Slide-out drawers on the edges of your screen: a todo list, a system monitor, a
calendar with events, notes, and the system tray.

## How you use it

Until it is in the Store:

    git clone https://github.com/Braine-Ded/ryoku-widget-edge-drawers
    ryostore test ryoku-widget-edge-drawers

Then right-click the desktop, Edit desktop, Widgets, and turn on Edge Drawers. Its tile is hidden, and shows only while
you edit the desktop, unless you give it an icon or an image and something to do on a click. The drawers appear on every monitor that has it.

Hover a strip to peek, click inside to stay, press `?` for the keys. The gear has a
drawer's own settings, and from there "Turn drawers on or off, arrange…" opens the
tile's settings, for all of them.

Bind a key to a drawer:

    qs -c shell ipc call edgeDrawers toggle todo

Removing the tile, or turning desktop widgets off, takes the drawers away. Nothing you
wrote is lost.

## Why install it

Your lists and notes are one push of the pointer away, over any window, and everything
works from the keyboard. They follow Ryoku's style and colours.

## Credits

By Braine-Ded. MIT licence. Needs Hyprland.
