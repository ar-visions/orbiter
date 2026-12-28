# The desktop

[Orbiter](../README.md) · [Scenes](scenes.md) · [Navigator](navigator.md) · [Windows and tools](workspace.md)

## Open an app, or open what belongs to it

Start with **games**. Select **steam** and the rows below it move down
to make room for the library. The first card opens the client. Choose a
game to start it directly. Select the Steam heading again to fold the
library away.

![Installed games in Steam’s drawer](images/steam.webp)

An app supplies the contents of its own drawer. What you see depends on
which modules you have installed and what they can find on this machine.

| App | Where the items come from | What to check if something is missing |
| --- | --- | --- |
| [Steam](../featured/steam/steam.ag) | Steam library folders, game manifests and cover art | Wait for the install or update to finish. Steam tools and partial downloads are skipped. A library on another drive must be accessible. |
| [Ubuntu](../featured/ubuntu/ubuntu.ag) | Desktop entries for this installation or another Linux partition | An unmounted installation needs to be opened first. The drawer can ask for authorization to mount it read-only. |
| [Windows](../featured/windows/windows.ag) | Start Menu shortcuts on the Windows partition | Check the selected partition. Supported programs run through Wine. A shortcut alone cannot guarantee compatibility. |
| [Android](../featured/android/android.ag) | Apps associated with a signed-in Google Play account and downloaded packages | Availability depends on the account, package and platform. The Android module also handles APK files. |
| [Aura](../aura/aura.ag) | Bookmarks saved in the browser | Add a bookmark in Aura. Its card goes in Aura’s folder. |
| [Screenshots](../screenshots/screenshots.ag) | Pictures and recordings made by the app | Open the app’s folder on the desktop. The newest items appear first. |

Changing a library and changing a desktop shortcut are different operations.
For example, removing a pin from the task bar leaves the game installed.
Orbiter watches the folders a store lists and asks the store to refresh
its entries when those folders change.

## Open, install or inspect a card

Right-click an icon to see which actions it supports. **Show** expands
a drawer. **Open** launches the app or file. A running app can list
its windows by title and offer **New instance**. Use **Add to dock**
to keep a shortcut.

**Properties** shows a module’s folder, size on disk, source line
count and a repository link when available. **Edit** opens its source.
Set any launch options shown below the actions before selecting
**Launch**. Options vary by module.

Choosing an available app that has yet to be built can start an
install. Its card shows progress as Silver prepares the dependencies
and builds the app. Check the install log if a card reports a failure.

**Delete** depends on the item under the pointer. A module’s
**Delete the build** leaves the source in place. A file in an app’s
drawer can be the actual saved picture or recording. Deleting it
removes that file. To remove just a shortcut, use **Remove from dock**.

## Find something by name

- **On the desktop**, type a few letters to narrow the apps. Press
  **Enter** for the first match or **Esc** to restore the full list.
- **At the bottom left**, select the magnifying glass for **Quick Find**.
  With no search words it offers open windows. Type to include apps and
  indexed files. **Enter** chooses the match closest to the field.
  Choose **Show all in navigator** to keep searching.
- **Inside a menu**, type to narrow the commands in that menu.
  **Enter** runs the first matching command.
- **In a folder**, type to filter files. [Navigator](navigator.md) also
  handles favorites, file selection, project folders and Git changes.

![Quick Find showing an open window and the matching file](images/quickfind.webp)

If you already have a window open, Quick Find can take you back to it.
To start another copy, use **New window** on its task bar menu when
that action is available.

## Configure an app

Select the Orbiter symbol at the upper left. The desktop keeps the same
categories and positions, and the icons turn blue. Select **steam** here
and you get its service switch in place of the game library.

![Steam’s switch in the Apps section of the Orbiter menu](images/service.webp)

The switch takes effect when you change it. A startup app such as Steam
can start with Orbiter and run in the tray. Other modules use the service
manager. An app can supply its own settings panel or menu pages below
the switch. The controls depend on the app. Select the Orbiter symbol
again to return to the desktop.

## Set up the desktop

Open the Orbiter menu and choose a section along the bottom.

| Section | What you can change |
| --- | --- |
| **Apps** | Open an app’s configuration, service switch or settings pages. |
| **Scenes** | Choose a rendered background, a color or a gradient. Open **settings** for the selected scene’s own controls. [Compare the views](scenes.md). |
| **Themes** | Choose a palette for controls and panels. You can keep the same background while trying palettes. |
| **Widgets** | Add or remove a desktop widget. On narrower layouts, use the tabs to switch between widgets. |
| **Keyboard** | Set key repeat delay and rate, keyboard layout and when the on-screen keyboard appears. Add an input language, then select it in the language list. |
| **Display** | Set time zone, text size, fixed-width font, tool font and recording preferences. Resolution appears when Orbiter controls the display. Confirm a mode with **keep** or let the countdown restore the old mode. |
| **Sound** | Adjust speaker and microphone levels, mute the microphone and select an output or input device from those available. |

The two buttons at the top right show or hide the app grid and widget
column independently. Hide the column to get space back without removing
the widgets. Use **Widgets** to change which ones belong there.

A widget is a view supplied by an app. [Console](../console/console.ag)
offers a terminal. [Stocks](../stocks/stocks.ag) offers a quote display.
The list depends on which apps provide widgets in your installation.

For remote computers, Wi-Fi, Bluetooth, battery and power controls,
see [Devices and services](system.md).

## Capture the screen

With the Screenshots module installed, use **Ctrl+1** for the screen,
**Ctrl+2** for a window or **Ctrl+3** for a region. Use **Cmd** on macOS.
Select a picture or a video. **Enter** takes the picture or begins the
recording. **Esc** cancels the selection. Use the capture shortcut again
to stop a recording.

For a recording of Orbiter or one running app, open **Display**.
Under **recording**, select the source and one of **stream**, **high**,
**stage** or **lossless**. Set **with mic** before starting. Choose
**start**, then choose the destination in Navigator. The source stays
fixed for the recording. Return to the same control to stop.

## Where this lives in the source

[Desktop and widgets](../orbiter/Desktop.ag) ·
[App catalog and services](../orbiter/Apps.ag) ·
[Task bar and Quick Find](../orbiter/Dock.ag) ·
[Display and input settings](../orbiter/Chrome.ag) ·
[Recording](../orbiter/Debug.ag)
