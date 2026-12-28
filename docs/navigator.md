# Navigator

[Orbiter](../README.md) · [Desktop](desktop.md) · [Scenes](scenes.md) · [Windows and tools](workspace.md)

Press **Ctrl+Space** or select the globe in the top bar. Navigator
takes the space below the bar. You can use it to find a file, switch
projects or review changes. An app asking for a file uses the same
browser with a more specific job.

## Find a file

Here the open folder contains two directories, a Markdown document,
a text file and a CSV table. Select the list or grid button in the
top bar to change how they appear.

![Navigator showing the contents of the Observatory folder](images/navigator.webp)

1. Type `plan`. The list narrows to `planets.txt` in this example.
2. Use the arrow keys to move through the results and **Enter** to open
   the selected item. Opening a folder shows its contents. A match
   inside a file takes you to that line.
3. Select a folder in the path above the list to go back up. Use
   **Ctrl+Left** and **Ctrl+Right** for back and forward while Navigator
   is open.
4. Press **Esc** to leave the current selection or search. Another
   **Esc** returns you to your work if the browser is still open.

File search matches the file’s name. Folder results are collected
separately. The project index lists up to 500 matching files and 50
matching folders. A match near the start or end of the filename can
rank above a match buried in the middle.

For a word **inside the open file**, use **Ctrl+F** in the editor.
For a running window or app, use [Quick Find](desktop.md#find-something-by-name).

## Keep a place and organize files

Drag a folder or file to **favorites** on the left. A folder takes
you there. A file opens directly. Drag to reorder. Hold **Shift** to
reveal the minus at a favorite’s right edge. Removing the favorite
leaves the original in place.

- **Select several items** with **Ctrl** or **Cmd** while clicking.
  Use **Shift** for a range starting at the last selected item.
- **Right-click an item** for **Open**, **Open in a new tab**,
  **Run**, **Rename**, **Copy**, **Cut**, **Paste**, **New folder**,
  **New file**, **Copy path** and **Delete**. Available actions depend
  on the item and the current selection.
- **Copy or move** with **Ctrl+C**, **Ctrl+X** and **Ctrl+V**.
  A cut item dims until you paste. A single selected folder can be
  the destination. Otherwise the current folder is used. A copy that
  needs a new name gets a suffix such as `planets (copy).txt`.
- **Delete** moves an item to the trash. Navigator protects the
  project it started in and the folders that contain it.

![The file actions for observations.md, with notes in Favorites](images/actions.webp)

Check write access before moving or renaming files. A folder shared
read-only with a hosted app can still be browsed. File changes in that
folder will fail. A writable destination is required to paste a copy.

When another app asks for a file, open a folder to keep browsing or
choose a file to hand its path back to the app. For **Save As…**,
choose a folder and check the name at the bottom. A red name already
exists. Enter a different name to keep the original. **OK** writes
the file. **Cancel** returns to the document.
The Git controls stay out of this selection view.

## Users, projects and search scope

The column at the left separates **users**, **projects**, **system**
and **favorites**. System entries take you to a drive or home folder.
The **+** beside users adds a repository owner. Select an owner to
browse their projects. A local project opens its checkout. Opening a
project that is absent can start a clone and build. The row shows
progress while this happens.

The mark at the right of a project row includes or excludes its checkout
from the search set. Selecting the project name browses it. These are
separate controls. For example, keep two projects in the search set
while looking at the contents of only one.

## Review changes in Git

Navigator has Git built in. The changed-file strip and commit form are
part of the folder view. The editor also offers a **git** view for a
file in a checkout.

### Read the strip

The changed-file strip can combine files from several included
checkouts. Select a filename to open it. Select the **ring** at the
left of its label to include or exclude the file from the next commit.
A filled ring means included. The count control expands the list.
The totals show files and lines added and removed.

The commit form acts on the **repository you are browsing**. If the
strip contains files from two projects, check the repository, branch
and destination printed on the form. Files from the other project
stay out of this commit. Selection is by whole file.

### Inspect an earlier revision

Choose **Compare to…** in the file menu to see branches and revisions. Each
revision lists a short identifier, a summary and its age. Picking one
sets the comparison for that repository and reloads the file view.
The initial comparison is against **HEAD**. Picking a comparison
does not switch the working branch.

### Read the action before confirming

Choose **make commit** to open the message field. The form has up to
three lines. **Enter** moves to the next line. **Esc** collapses the
form. Select at least one file in the current repository and supply a
message. The action depends on the repository and the current branch.

| Action shown | Effect |
| --- | --- |
| **commit & push** | Commits the included files locally, then pushes the current branch. A push failure can leave a completed local commit. |
| **commit** | Hold **Shift** while the ordinary **commit & push** action is visible. Check that the button changes to **commit** for a local commit only. |
| **propose** | For a GitHub project without direct push access, starts a branch when necessary, commits, forks, pushes and opens a pull request. Requires a GitHub token. |
| **update proposal** | Commits and pushes to the branch of the existing pull request. |

The form reports which step is running and shows the result or error.
The Shift shortcut applies to the ordinary commit action. Proposal
actions publish changes.

[File list and actions](../navigator/View.ag) ·
[Index and project selection](../navigator/navigator.ag) ·
[Commit and proposal handling](../navigator/Contrib.ag) ·
[Revision list](../githistory/githistory.ag) ·
[How Orbiter opens Navigator](../orbiter/Nav.ag)
