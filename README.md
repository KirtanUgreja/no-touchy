<div align="center">

<img src="docs/images/icon.png" width="128" alt="No Touchy icon: a white shield with a camera lens">

# No Touchy

Lock your MacBook and walk away. If someone touches it, No Touchy takes their photo and tells them off out loud.

Free, open source and written in [Blood](https://blood-lang.org). For MacBooks with Apple silicon and macOS 15 or later.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/history-dark.webp">
  <img src="docs/images/history-light.webp" width="760" alt="The History page, with photos of a cartoon culprit taken when a locked Mac was picked up">
</picture>

</div>

## Install

### [Download NoTouchy.dmg](https://github.com/KirtanUgreja/no-touchy/releases/latest/download/NoTouchy.dmg)

1. Open `NoTouchy.dmg` and drag No Touchy to **Applications**.
2. Double-click it there. macOS blocks it the first time. Press **Done**, not Move to Trash.
3. Open **System Settings → Privacy & Security**, scroll down to **Security** and press **Open Anyway**.
4. Enter your Mac's password. If macOS asks once more, press **Open**.
5. Press **Allow** when it asks for the camera.

**No Open Anyway button?** It only appears after you try to open the app and macOS blocks it, and it goes away after about an hour. Do step 2 again, then look again.

> [!NOTE]
> macOS blocks No Touchy at first because Apple has not checked it. That needs a paid developer account. Only approve apps you trust: all of its code is here to read.

<details>
<summary>Install with Terminal instead</summary>

```sh
curl -fsSL https://raw.githubusercontent.com/KirtanUgreja/no-touchy/main/install.sh | sh
```

[The script](install.sh) checks that the download is complete and signed by this project before it installs anything.

</details>

## What sets it off

| While your Mac is locked, someone | In Café mode |
|---|---|
| picks it up | Photo, then the alarm after about 5 seconds |
| opens or closes the lid | Photo, then the alarm after about 20 seconds |
| presses a key | Photo, then the alarm after about 20 seconds |
| gets the password wrong | Photo on every try, and the alarm on the third or after about 20 seconds |
| unplugs the charger or plugs in USB | Photo, then the alarm |

Unlock in time and there is no alarm. Most photos from that moment are thrown away too. A short bump of the table is ignored.

- **Café** takes photos and sounds the alarm. **Library** takes silent photos. **Home** turns it off. Switch from the shield in the menu bar.
- Every cause has its own photo and sound setting.
- The alarm turns the volume up, and puts it back when you unlock.

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/settings-dark.webp">
  <img src="docs/images/settings-light.webp" width="560" alt="The Settings page">
</picture>
</div>

## Privacy

- **Photos stay on your Mac** and are deleted after 1 to 30 days, as you choose.
- **Touch ID can lock them.** They are then encrypted on your Mac.
- **Alerts are off until you turn them on.** They go to your own iCloud Drive, or from your own email address to itself. There is no No Touchy server and no account.
- **It never sees a password.** It reads from the Mac's log only that a try was refused.
- **Once a day it asks GitHub** for the newest version's number. You can turn that off.

## What it cannot do

This is an early version. Please do not make it your only protection.

- Holding the power button turns the Mac off. No app can stop that.
- A lid that is slammed shut may be too fast for the camera, and the Mac falls asleep soon after.
- It reads the motion sensor and the log in ways Apple does not document, so a macOS update could break it.
- It keeps the Mac awake while it watches, which uses battery.
- It does not say where your Mac is. Turn on Apple's [Find My](https://support.apple.com/guide/mac-help/mchl732d3c0a/mac) as well.
- Not yet tried much: alerts by email, USB, and Macs other than the maker's own.

Some places have rules about photographing people. Check yours.

## Build it yourself

You need the Xcode Command Line Tools and [Blood](https://blood-lang.org).

```sh
git clone https://github.com/KirtanUgreja/no-touchy.git
cd no-touchy
./bundle.sh
open "dist/No Touchy.app"
```

## Help

[Report a problem](https://github.com/KirtanUgreja/no-touchy/issues), [contribute](CONTRIBUTING.md), or [report a security problem](SECURITY.md) in private.

[MIT licence](LICENSE). Inspired by [Wee Woo](https://www.producthunt.com/products/wee-woo), and not affiliated with it. The voice is synthetic, made with [Phonon](https://huggingface.co/gradium/phonon-31m-en).
