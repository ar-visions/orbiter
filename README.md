# Orbiter

Orbiter is a desktop shell and editor built with Silver and Trinity.
This repository contains the Orbiter modules and their support scripts.
Silver supplies the compiler and shared libraries.

The desktop apps, browser and renderer live here. Featured lists
apps from Earth, Emulation and Hyperspace alongside the folders in
`featured/`. All of them use Silver’s existing installation.

When you build one of those apps, Silver uses the project under
`checkout/ar-visions/` in the Silver tree. If that path is missing,
Silver links a sibling project there when available. Otherwise it
checks out the project there. Orbiter also links itself into that
directory so Hyperspace can import Tray.

The embedded installer builds Hyperspace even on a fresh install.
The full desktop installer rebuilds the external apps you have
already installed.

To build individual apps or the browser, run these commands here.

```sh
silver --build speech
silver --build console
silver --build markdown
silver --build aura
silver --build featured/ubuntu
```

[Speech](speech/speech.ag) downloads Kokoro for text to speech and
Whisper for dictation. The models go in Silver’s shared
`install/models/` folder. Orbiter, Keyboard and Star Reader import Speech.

The avatar reads `aeon/flower888` and `fmodel` together. The generated
`orbiter-os/` tree stays local.

## Build and run

With Silver installed and `silver` on your PATH, run these commands
from this directory. Build the scenes once to register their
names and thumbnails in Silver's shared install. The scene builds
can download maps on the first run.

```sh
sh support/build-scenes.sh
silver --build orbiter
silver orbiter
```

The launcher finds Silver from its installation. You do not need to set
a Silver environment variable. Local project settings are in
[orbiter.agi](orbiter.agi).

See the [editor notes](orbiter/README.md) and
[third-party credits](THIRD_PARTY.md).
