# Windows and tools

[Orbiter](../README.md) · [Desktop](desktop.md) · [Navigator](navigator.md) · [Devices](system.md)

## Put two apps side by side

Suppose you have a list of observations and a telescope schedule. You
want to read the schedule while working on the notes.

1. Open the notes in [Navigator](navigator.md). Click in the text and
   press **Ctrl+F**. Type `Moon` to find the first mention. **Enter**
   moves to the next match. **Esc** returns to the file.
2. Drag the title sideways along the top bar until the desktop appears
   beside the notes. Release it with the notes on the right.
3. Choose **Console** on the exposed desktop. The terminal takes the
   left side. Here it shows the contents of `schedule.csv`.
4. Drag the dividing line to give one side more room. Click in a
   pane to use its keyboard shortcuts and menus.

![Console showing Friday and Saturday’s schedule beside the observing notes](images/split.webp)

The title is also a handle. Drag it down from the top bar to pull the
window free. Move it by the title, resize it by an edge or corner and
drag the title back to the top to dock it again.

![The observing notes in a free window over Mars](images/editor.webp)

## Get back to a window

Select a task bar button to bring its window forward. Right-click it
for actions on that window and, when available, its other instances.

![The task bar menu for the active document](images/tasks.webp)

| Action | When to use it |
| --- | --- |
| **Minimize** or **Show** | Put the window away or bring it back. The action changes with the window’s state. |
| **Keep in task bar** | Keep a way to open it after you close the window. **Remove from task bar** removes the pin. |
| **New window** | Open a second window. A running app can also offer **New Instance** in its own menu. |
| **Minimize all** or **Close all** | Act on all windows grouped under that task. These commands appear when there is more than one. |
| **Close** | Close the one window you picked. Save any work you need first. |

For an open file, **Ctrl+D** toggles its pin. With a module’s own
source in front, this pins the module. If you have several windows with
similar names, open [Quick Find](desktop.md#find-something-by-name)
and type part of the title.

## Edit a file

Choose **Save** or press **Ctrl+S** to write the file. **Save As…**
opens Navigator with the current name at the bottom. A name in red
already exists in that folder. Enter a new name to keep both files.

The editor menu offers the views available for the file. **B16**
shows the byte offset on the left, hexadecimal values in the middle
and readable characters on the right. Choose it again to return to
the text. In a checkout, [Compare to…](navigator.md#inspect-an-earlier-revision)
shows another revision alongside your changes.

![The five names in planets.txt as bytes and readable text](images/bytes.webp)

**Ctrl+K** cuts the current line. Cut several lines in succession to
collect them for one paste. **Ctrl+Z** undoes an edit. **Ctrl+Y**
redoes it. Use **Ctrl+Left** and **Ctrl+Right** to return to earlier
and later places when the editor has focus.

For a search across files, set a file pattern and review the matching
lines before replacing anything. Replacing in the current buffer is
an edit. Replacing across search results writes to the matching files
directly. Lines that changed after the search are skipped. Search
again to include those lines.

## Look inside a running app

Open an app’s menu and choose **Show IDE**. Here the left window
belongs to Console. The editor opens `console.ag` and the strip below
it shows the app’s output. The observing notes are still on the right.

![Console’s Silver source and output with the notes in the adjoining pane](images/ide.webp)

**Save work in the app before switching modes.** Opening the IDE can
stop a release build. Going back can start a fresh instance. For
example, a Console window may open a new terminal session.

- **Output**. Open the console control in the window’s lower bar.
  Choose **Standard output** for the app log or **lldb** for the
  debugger. Search for a word such as `shell` to narrow the log.
  Clear the search to see the other lines. **Clear** clears the log.
- **Build type**. Choose **Debug** for stepping through source,
  **Release** for a normal run or **Automatic** to let the IDE decide.
  **Verbose build** includes the full build output. Source modules can
  also offer **Install**, **Build** and **Clean build**.
- **Run**. With the editor focused, **Ctrl+R** starts or stops the
  app. **F5** runs it again. The launch controls come from the
  selected module. An app with several instances can switch between
  them without opening the same source a second time.
- **Debug**. Click beside a line number to set or remove a breakpoint.
  Pause the app with **F8**. At a stop, inspect the call stack, step
  over a call, step into it, step out or continue. If a build error
  names a file and line, select the error to go there.
- **Reload**. The app menu offers **Reload** and an **Auto** switch
  for live builds. **Ctrl+Shift+R** applies a ready reload in the shell.
  A build that requires tests must be marked tested first.

## Inspect a running instance

Open **Properties** for the app. Where the **display** setting is
offered, **PIP** keeps a small preview with the source. Drag the
preview to move it or drag its edges to resize it. **Embed** puts
the app in the pane. **Window** and **Screen** request separate
display modes from the app.

A module can supply **Instruments** with its own live readouts. The
debugger’s call stack has a different job. Select a frame with source
available to open the corresponding line. Coverage data, when present,
marks lines in the editor. A new coverage run replaces the previous
map.

## Return to your work

Orbiter remembers which files are open, the caret and scroll positions,
pinned document strips and the selected scene. A fresh session can
restore those places. Running app processes have their own lifetimes.
Save the contents of your documents separately.

## Ask about the file or app

The exchange in a Trinity app can start from the current file and line
or a selected area of the screen. For a screen selection, press
**Ctrl+Shift+S**, drag over the area and press **Enter**. Review the
selection and choose a configured agent and model before sending.

An app’s **Dictate** page accepts typed words or a microphone take.
Check the **Screenshot** and **App state** switches before choosing
**Send**. **Back** or **Esc** discards the request. Availability
depends on the app and the agent tools configured on this machine.

[Window layout](../orbiter/Panes.ag) · [Key handling](../orbiter/Input.ag) ·
[Editor](../editor/BufferView.ag) · [Find and replace](../orbiter/Find.ag) ·
[Session state](../orbiter/Session.ag) · [Run controls](../orbiter/CodeApp.ag) · [Debugger](../orbiter/Debug.ag) ·
[Dictation](../orbiter/Dictate.ag)
