# Devices and services

[Orbiter](../README.md) · [Desktop](desktop.md) · [Windows and tools](workspace.md) · [Module index](modules.md)

## Check which machine you’re changing

Open the Orbiter menu. The name beside the Orbiter symbol tells you
which machine the menu controls. **Local** means this computer. Open
that name to see the other devices known to Silver. Pick **Local**
again before changing a service on your own desktop.

![The Local menu with a field for connecting to another computer](images/devices.webp)

The field takes a host name, an IPv4 address or an IPv6 address.
**Connect** opens a host by address. **Add** sets up access and
records the host in `devices.agi` in the startup folder. The device
list uses the same entries as Silver’s device selector.

For a computer reached over SSH, Orbiter asks that computer for its
software and service states. Reopen the device list to check uptime,
processor and memory use, temperature and clock difference when
available. A phone defined by a launch command instead of an SSH host
shows its platform, command and definition file.

| Control | Effect on the selected device |
| --- | --- |
| **Logs** | Follows the remote log in a console in the active pane. |
| **Restart orbiter** | Exits the remote shell so its supervisor can start it again. This acts on the first press. |
| **Restart** or **Power off** | Acts on the whole remote computer. Press the same control a second time within four seconds to confirm. |
| **Remove** | Removes a local device entry and its saved host key. This also takes a second press. |

## Start a service

Open **Apps** in the Orbiter menu and select a blue icon. Look beneath
its name for the **service** switch. If the app provides its own
panel, its controls appear here too.

- **Startup programs** run when the desktop starts. For example, the
  [Steam module](../featured/steam/steam.ag) asks to start its client
  silently. Its [game drawer](desktop.md#open-an-app-or-open-what-belongs-to-it)
  still lists the installed games independently.
- **Background services** use Silver’s [service manager](../services/services.ag).
  [Commune](../commune/commune.ag), for example, can run its chat
  server separately from its client.
- **Sensor providers** run on demand. [Star Reader](../star-reader/star-reader.ag)
  requests gaze input. Orbiter looks for an enabled provider locally,
  then on configured devices in order. Remote readings travel back over
  SSH. The provider can stop when no running app requests it.

A remote service switch sends the change to the selected machine,
then reads its software list again. If a device disappears, check
the machine name and connection before trying the switch again.

## Set up input, sound and the display

The panels depend on the hardware and on whether Orbiter controls
the screen. Desktop builds can run in a window on another system.
On orbiter-os, Orbiter also owns the system bar, device controls and
power actions.

| Panel | Controls |
| --- | --- |
| **Keyboard** | Set the repeat delay in milliseconds and the rate in repeats per second. Choose a physical layout, add languages and set the on-screen keyboard to **auto**, **on** or **off**. **Ctrl+Shift+K** toggles it. Phones also offer haptic feedback. |
| **Mouse** | Choose a scroll multiplier from 0.5× to 3× and how much easing to apply. |
| **Sound** | Set the speaker and microphone levels, mute the mic or choose the playback and recording devices. |
| **Display** | Choose a time zone, fonts and text size. Set [recording](desktop.md#capture-the-screen) options here. If a resolution change offers **keep** or **go back**, the countdown restores the old mode unless you confirm. |
| **Battery** | Check the charge and whether the battery is charging, holding or draining. Hardware that reports current and voltage also supplies power in watts and voltage in volts. |
| **Wi-Fi** | Scan, pick a network and choose **Join**. Enter the passphrase if requested. **Disconnect** leaves the network. **Forget** removes its saved details. |
| **Bluetooth** | Turn the adapter on, scan, select a device and choose **Pair**. Check the displayed code before accepting. A paired device offers **Connect**, **Disconnect** or **Forget** as appropriate. |

## On a phone

A short press of the device button returns to the desktop. Press it
there to see open apps, or hold it for 0.6 seconds to open the switcher
from an app. A second press within 0.4 seconds turns off the display.
When the display is dark, the first press wakes it. In the simulated
phone layout, **Ctrl+Space** stands in for that button.

**Screen off** sets the idle interval. **Sleep** sets how long the
phone stays awake after the display turns off. An active call keeps
the phone awake. The signal indicator opens Phone, which groups
contacts, calls and message conversations. Calls and texts need a
working modem and its services.

## The orbiter-os installer

The installer is a separate mode. You can use the desktop and its
scenes without installing an operating system.

![The setup wizard showing available kernels over Mars](images/setup.webp)

The first page lists kernels by hardware, version and drivers. Choose
**Desktop** for a graphical session or **Embedded** for a machine
managed without a screen. **Device Support** lists the detected
hardware and explains which drivers the selected kernel provides.

For a local installation the remaining pages choose a disk, a location
on the disk, a first account, a computer name and a time zone. Review
the planned steps and warnings before starting. The location choices
include a folder on an existing partition, a new partition in free
space and an entire disk. **The whole-disk choice erases that disk.**
Writing an installer to a USB drive also erases the destination.
The phone and board paths identify the storage they replace on the
target device.

[Device list](../devicecatalog/devicecatalog.ag) · [Remote controls](../orbiter/Machines.ag) ·
[Sensor providers](../orbiter/Senses.ag) · [System settings](../orbiter/Settings.ag) ·
[System bar](../orbiter/SystemBar.ag) · [Installer](../wizard/wizard.ag)
