# Module index

[Orbiter](../README.md) · [Desktop](desktop.md) · [Navigator](navigator.md) · [Windows and tools](workspace.md) · [Devices](system.md)

Start with something you can see on the desktop. The first table
shows what a module tells Orbiter. The remaining tables link the
controls and apps to their source. The set installed on any one
machine depends on its platform, software and devices.

## What a module contributes

| What appears | Where it comes from |
| --- | --- |
| An icon under **games**, **creative** or another category | The module’s `software` export names the group. [The catalog](../appcatalog/appcatalog.ag) reads source and installed metadata. |
| A drawer of items | Steam reads game manifests. Screenshots declares a folder with `contains`. The [desktop](../orbiter/Desktop.ag) can present either set of items in place. |
| Controls in the blue Apps view | [Apps](../orbiter/Apps.ag) loads the module’s `panels` class or `menus` provider. If the app declares a service, its switch comes first. |
| A setting before or during a run | A `Launch` property contributes an argument. A `Live` property can change on the running instance. [Properties](../properties/properties.ag) draws the controls. |
| A scene and its options | The module registers its `scenes`. [The scene drawer](../orbiter/Scenes.ag) reads the selected scene’s properties. Each enum supplies its own choices. |
| A desktop widget | The app declares a `widget` size. The desktop can show it in the side column or in a tab. |
| A shortcut, file type or link | `chords`, `extensions`, `views` and `protocols` tell the shell which module can act on a key, a file or a URL. |
| A process that starts with the desktop | Steam declares `startup`. [Apache](../featured/apache/apache.ag) uses `daemon` for a background process. Commune declares a server mode with `serves`. |
| Sensor input | A consumer declares `senses`, a provider declares `provides` and [Orbiter](../orbiter/Senses.ag) chooses an enabled provider. |

## Desktop, windows and documents

| Look here | For |
| --- | --- |
| [Shell](../orbiter/orbiter.ag) · [Frame](../orbiter/Frame.ag) · [Session](../orbiter/Session.ag) | Startup, screen updates, what stays open across a reload and which documents return at the next launch. |
| [Bar](../orbiter/SystemBar.ag) · [Menus](../orbiter/Chrome.ag) · [Input](../orbiter/Input.ag) | Window commands, the active title, drawers, menu filtering, keyboard focus and pointer actions. |
| [Desktop](../orbiter/Desktop.ag) · [Task bar](../orbiter/Dock.ag) · [Themes](../themes/themes.ag) | App rows, drawers, widgets, pins, windows, Quick Find and color palettes. |
| [Project](../project/project.ag) · [Catalog](../appcatalog/Catalog.ag) · [Build progress](../buildprogress/buildprogress.ag) | Finding source or installed apps, recommendations, platform checks and install progress. |
| [Instances](../instancing/instancing.ag) · [App view](../instancing/AppView.ag) · [App pane](../orbiter/AppPane.ag) | A module’s running copies, which one a window shows and whether the code or app is in front. |
| [Panes](../orbiter/Panes.ag) · [Splits](../splits/splits.ag) · [Preview](../instancing/Preview.ag) | Docking, free windows, nested splits and the movable picture-in-picture view. |
| [Navigator](../navigator/navigator.ag) · [Rows](../navigator/View.ag) · [Shell integration](../orbiter/Nav.ag) | Folders, projects, favorites, file operations, search scope and file selection for another app. |
| [Changes](../navigator/Contrib.ag) · [History](../githistory/githistory.ag) | Git file selection, branch and revision comparisons, commits and proposals. |
| [Editor](../editor/editor.ag) · [Buffer](../editor/BufferView.ag) · [Find](../orbiter/Find.ag) · [File matching](../filematch/filematch.ag) | Text, selection, line edits, saving, byte views, file patterns, search results and replacement. |
| [Language service](../lang/lang.ag) · [Code](../code/code.ag) | Keeping Silver syntax information current and coloring C, C++ and Python files. |
| [Run](../orbiter/CodeApp.ag) · [Debug](../orbiter/Debug.ag) · [Debugger](../dbg/dbg.ag) · [Panels](../orbiter/Panels.ag) | Build and run controls, breakpoints, call stacks, coverage, logs, recording and app instruments. |
| [Agents](../orbiter/Agents.ag) · [Platform](../orbiter/Platform.ag) · [Dictate](../orbiter/Dictate.ag) | Agent and model choices, session consoles, avatars and adding an app picture or state to a request. |

## Applications

| App | What to open or try |
| --- | --- |
| [Console](../console/console.ag) | A shell in a window or a desktop widget. The window can run a command in a selected folder. |
| [Aura](../aura/aura.ag) · [WebGFX](../webgfx/webgfx.ag) | HTTP and HTTPS links, local HTML, bookmarks and the drawing and video support used by the browser. |
| [Writer](../writer/writer.ag) · [Markdown](../markdown/markdown.ag) | Writer displays a formatted page while exposing the Markdown of the block being edited. The Markdown module renders documents in a canvas. |
| [Screenshots](../screenshots/screenshots.ag) · [Composer](../composer/composer.ag) | Screen, window and region captures. Composer works with recorded takes, cuts and inserted media. |
| [Player](../player/player.ag) · [Wave](../player/Wave.ag) · [Tube](../player/Tube.ag) | Local movie containers, H.264 and H.265 streams, WAV audio and supported online video links. |
| [Stocks](../stocks/stocks.ag) | A watch list, selected symbol, chart ranges from a day to five years and a compact desktop widget. Quotes require network access. |
| [Birdsong](../birdsong/birdsong.ag) · [Explore](../birdsong/Explore.ag) | Listen, choose **Identify** and inspect candidate bird calls. Recognition uses the local model and its labels. |
| [Phone](../phone/phone.ag) · [Modem](../modem/modem.ag) | Contacts, calls, conversations and attachments. Mobile service depends on the device and its modem. |
| [Commune](../commune/commune.ag) · [Server](../commune/Server.ag) · [Sync](../commune/Sync.ag) | A group’s chat server, channels and workspaces synchronized to folders. |
| [Aeon](../aeon/aeon.ag) · [Design](../design/design.ag) · [Example model](../fmodel/fmodel.agi) | Project folders with meshes, materials, objects and named nodes. Aeon also opens [SVG shapes](../aeon/Svg.ag) in its 2D view. |
| [Chess](../chess/chess.ag) · [Rules](../chess/Rules.ag) | A board and pieces with legal moves and a Stockfish opponent. |
| [Star Reader](../star-reader/star-reader.ag) | A question on the front of a turning star and an answer on the back, with optional gaze input. |

## Other software

[Featured software](../featured/software.agi) records a display order.
A name in that file alone does not install a program. The module
describes how to build it and where to find the launcher.

| Group | Integrations in this tree |
| --- | --- |
| Libraries and systems | [Steam](../featured/steam/steam.ag), [Ubuntu](../featured/ubuntu/ubuntu.ag), [Windows](../featured/windows/windows.ag), [Android](../featured/android/android.ag), [Wine](../featured/wine/wine.ag), [Sober](../featured/sober/sober.ag) |
| Creative tools | [Blender](../featured/blender/blender.ag), [Inkscape](../featured/inkscape/inkscape.ag), [GIMP](../featured/gimp/gimp.ag), [Audacity](../featured/audacity/audacity.ag) |
| Browsing and editing | [Firefox](../featured/firefox/firefox.ag), [gedit](../featured/gedit/gedit.ag), [Code - OSS](../featured/vscode/vscode.ag) |
| Agent adapters | [Claude](../featured/claude/claude.ag), [Codex](../featured/codex/codex.ag), [Gemini](../featured/gemini/gemini.ag) |

## Scenes and simulation

The [scene guide](scenes.md) links each of the nine modules that
supply the ten rendered cards. [Compare all 43 views](views.md).
**Solid** belongs to the shell. The following modules have other jobs.

| Source | Role |
| --- | --- |
| [Scenes](../scenes/scenes.ag) · [Build script](../support/build-scenes.sh) | Shared backdrop controls, globe projection, offscreen preview rendering and the list of modules to build individually. |
| [Clouds](../clouds/clouds.ag) · [Ocean](../clouds/Ocean.ag) · [Aurora](../aurora/aurora.ag) | Volumetric clouds, water and auroral light. See **Sea** and **Aurora** in Earth’s settings. |
| [Galaxy](../galaxy/galaxy.ag) · [Lunar](../lunar/lunar.ag) | A generated spiral galaxy and lunar elevation data. **Milky Way** and **Moon** in the scene picker have their own rendering code. |
| [Mission](../mission/mission.ag) · [IMU](../imu/imu.ag) · [Dock](../dock/dock.ag) | Orbital flight, vehicle guidance, inertial measurements and docking cameras. The desktop task bar lives in [Orbiter’s Dock file](../orbiter/Dock.ag). |

## Hardware and the operating system

| Source | Role |
| --- | --- |
| [Settings](../orbiter/Settings.ag) · [Machine](../machine/machine.ag) · [Keyboard](../keyboard/keyboard.ag) | Local audio, screen, battery, clock, keyboard layouts, language support and on-screen input. |
| [Devices](../devicecatalog/devicecatalog.ag) · [Remote actions](../orbiter/Machines.ag) · [Services](../services/services.ag) | Named machines, remote status, service switches, logs and background processes. |
| [Wi-Fi](../wifi/wifi.ag) · [Bluetooth](../bluetooth/bluetooth.ag) | Network selection through iwd and device discovery, pairing and connection through BlueZ. |
| [Wayland](../wayland/wayland.ag) · [Tray](../tray/tray.ag) · [Portal](../tray/Portal.ag) | External program windows, tray menus and file requests from other programs. |
| [OS drive](../osdrive/osdrive.ag) · [Wizard](../wizard/wizard.ag) · [OS build](../os-bootstrap/os-bootstrap.ag) · [Fastboot](../fastboot/fastboot.ag) | Other installations on disk, the install plan, system images and supported USB bootloaders. |
| [Boot screen](../bootcube/bootcube.ag) · [Avatar](../avatar/avatar.ag) · [Login](../orbiter/Login.ag) | Startup graphics, the shared Orbiter emblem and account selection. |
| [Speech](../speech/speech.ag) · [Node list](../nodelist/nodelist.ag) | Speech models for dictation and shared code for scrolling, selecting and drawing rows. |
