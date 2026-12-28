# Orbiter

Orbiter is a desktop shell built with [Silver](https://github.com/ar-visions/silver)
and Trinity. One desktop groups apps by what you use them for.
Each app can open a drawer of its own. Choose **Steam** under **games**
and your installed games appear in the next row. Pick a game there
or keep browsing the desktop.

![Steam’s library open on the Orbiter desktop above Valles Marineris on Mars](docs/images/steam.webp)

[Desktop](docs/desktop.md) · [Navigator](docs/navigator.md) · [Windows and tools](docs/workspace.md) · [Scenes](docs/scenes.md) · [Devices](docs/system.md) · [Build](#build-and-run)

## The same icons open settings

Select the Orbiter symbol in the upper left. The icons turn blue and
stay in place. Now select **Steam**. Where you saw games, you’ll find
the switch that starts the client with the desktop. Select the
Orbiter symbol again to go back to launching apps.

![Steam’s service switch in the blue Apps view](docs/images/service.webp)

The app decides what belongs in its drawer. **Aura** lists bookmarks.
**Screenshots** lists pictures and recordings. **Ubuntu** and
**Windows** can show programs from other installations on your
drives. What you can launch depends on the installed modules and
the software they find.

## From a folder to a workspace

Press **Ctrl+Space** to open [Navigator](docs/navigator.md). Type part
of a filename, choose a result and press **Enter**. Drag a folder to
**favorites** to keep it handy. In a Git checkout you can
[compare revisions, select changed files and prepare a commit](docs/navigator.md#review-changes-in-git).

Here the notes are open on the right. Dragging the title along the
top bar made room for **Console** on the left. The schedule and the
notes can stay in view together. Drag a title down to give that
window its own place on the desktop.

![A schedule in Console beside the observing notes, with Moon highlighted](docs/images/split.webp)

For an app built from source, **Show IDE** brings the module’s code,
output and debugger into its window. The [window guide](docs/workspace.md)
walks through the same workspace with Console’s source open.

## Choose a scene

Open **Orbiter → Scenes**, choose **Jupiter** and open **settings**.
Set **stage** to **clear**. Under **vantage**, choose **close** for
the whole planet or **orbit** for a pass over the clouds.

| Close | Orbit |
| --- | --- |
| [![Jupiter’s full disk, with the Great Red Spot below the equator](docs/images/jupiter.webp)](docs/images/jupiter.webp) | [![Jupiter’s cloud belts curving away toward the horizon](docs/images/orbit.webp)](docs/images/orbit.webp) |

The five choices in Jupiter’s drawer come straight from its Silver
[`JupiterView` enum](jupiter/jupiter.ag). Saturn supplies its own list,
including **Enceladus** and **Titan**. Orbiter remembers each scene’s
settings separately. To get the view in the first screenshot, choose
**Mars**, **far** and **clear**.

[Compare all 43 views](docs/views.md) · [How scenes and previews work](docs/scenes.md)

## Explore Orbiter

| Guide | What it covers |
| --- | --- |
| [Desktop](docs/desktop.md) | App drawers, Quick Find, services, widgets, themes and recording. |
| [Navigator](docs/navigator.md) | Files, folders, projects, search, Git history and publishing changes. |
| [Windows and tools](docs/workspace.md) | Splits, free windows, pins, editing, builds, debugging and the exchange. |
| [Devices and services](docs/system.md) | Local and remote controls, hardware, the phone interface and orbiter-os setup. |
| [Module index](docs/modules.md) | Where each feature comes from, with links to the implementation. |

## Build and run

From the root of this repository, with Silver in the adjacent
`../silver` directory, run

```sh
make
../silver/install/bin/silver orbiter
```

If the sibling tree is missing, the [Makefile](Makefile) can fetch
and build Silver. To use a different installation, set
`SILVER=/path/to/silver` on the `make` command and run that tree’s
`install/bin/silver orbiter` here.

The first build prepares speech models, keyboard dictionaries and
planetary maps. Scene modules render their own preview images. A
normal build checks for missing previews and recreates them.

[Project settings](orbiter.agi) · [Third-party credits](THIRD_PARTY.md)
