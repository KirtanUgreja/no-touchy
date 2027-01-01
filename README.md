<div align="center">

<a href="https://no-touchy.byku.dev"><img src="docs/images/banner.png" width="1000" alt="Touch it. This locked MacBook takes your photo and tells you off. No Touchy is free and open source, for your MacBook. Try touching it."></a>

# No Touchy

Lock your MacBook and walk away. If someone touches it, No Touchy takes their photo and tells them off out loud.

Free, open source and written in [Blood](https://blood-lang.org). A 3.1 MB download for MacBooks with Apple silicon and macOS 15 or later.

<a href="https://no-touchy.byku.dev"><img src="docs/images/social.jpg" width="800" alt="Glossy red hands reaching for a locked MacBook, above the words No Touchy"></a>

[**Try touching it**](https://no-touchy.byku.dev) &nbsp;·&nbsp; [User guide](docs/using.md) &nbsp;·&nbsp; [Get help](SUPPORT.md) &nbsp;·&nbsp; [**♥ Sponsor**](#help-me-make-more-free-apps)

Made by [Kirtan Ugreja](https://www.kirtanugreja.me/)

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

To remove No Touchy, quit it and delete it from Applications.

## Help me make more free apps

> [!IMPORTANT]
> **I want to keep making small, free Mac apps, and I want anyone to be able to open them.**
>
> Today macOS blocks No Touchy the first time you open it, and you have to approve it in System Settings. That puts many people off.
>
> An Apple developer account would fix that. It costs $99 a year, and one account covers every app I make, [Eave](https://github.com/KirtanUgreja/eave) too. Each one would simply open: download it, drag it, done.
>
> Sponsorship is by email only: **[ugrejakirtan0@gmail.com](mailto:ugrejakirtan0@gmail.com)**.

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
<br>
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/history-dark.webp">
  <img src="docs/images/history-light.webp" width="700" alt="The History page, with photos of a cartoon culprit taken when a locked Mac was picked up">
</picture>
<br>
<sub>History: every visit, with its photos. The culprit is a cartoon.</sub>
<br><br>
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

[How it works](docs/how-it-works.md) shows where each of these is in the code.

## Small, and written in Blood

No Touchy is written in [Blood](https://blood-lang.org), a new language from the makers of [OpenCode](https://opencode.ai). It is about 3,500 lines of it, and there is no Swift, Objective-C or C file in this repository. It calls Apple's camera, motion sensor, Touch ID and menu bar straight from Blood, all from one file: [`apple.blood`](apple.blood).

## Next to Wee Woo

[Wee Woo](https://getweewooapp.com) inspired No Touchy. Each does things the other does not.

| | No Touchy 0.3 | Wee Woo |
|---|---|---|
| Price | **Free** | $4.99 once |
| Download | **3.1 MB** | Size not published |
| Code | **Open, MIT licence** | None linked |
| Photo of a wrong password | **Yes** | Not listed |
| Where alert photos go | Your own iCloud Drive or email | Email, and a private web page |
| Location, map and police report | No | **Yes** |
| Knows your iPhone is near | No | **Yes** |
| Oldest macOS | 15 | **13** |

<sub>Wee Woo's side is from its own page, read on 1 January 2027. [Tell me](https://github.com/KirtanUgreja/no-touchy/issues) if something has changed.</sub>

## What it cannot do

This is an early version. Please do not make it your only protection.

- Holding the power button turns the Mac off. No app can stop that.
- A lid that is slammed shut may be too fast for the camera, and the Mac falls asleep soon after.
- An M1 MacBook Air or the basic 13-inch M1 MacBook Pro has no motion sensor, as far as I know, so being picked up goes unnoticed there. The rest does not need it.
- It reads the motion sensor and the log in ways Apple does not document, so a macOS update could break it.
- It keeps the Mac awake while it watches, which uses battery.
- It does not say where your Mac is. Turn on Apple's [Find My](https://support.apple.com/guide/mac-help/mchl732d3c0a/mac) as well.
- Not yet tried much: alerts by email, USB, and Macs other than the maker's own.

Some places have rules about photographing people. Check yours.

The [changelog](CHANGELOG.md) lists what is new in each release.

## Build it yourself

You need the Xcode Command Line Tools and [Blood](https://blood-lang.org) 0.0.28.

```sh
git clone https://github.com/KirtanUgreja/no-touchy.git
cd no-touchy
./bundle.sh
open "dist/No Touchy.app"
```

## Who made this

Hi, I'm **Kirtan Ugreja**, an AI engineer in Gujarat, India, and co-founder of Swarvani AI. I build software end to end, and small free Mac apps like this one and [Eave](https://github.com/KirtanUgreja/eave).

[**See my portfolio**](https://www.kirtanugreja.me/)

## Help and contribute

- [Get help](SUPPORT.md) if something does not work.
- [Report a bug](https://github.com/KirtanUgreja/no-touchy/issues/new?template=bug.yml) or [suggest an idea](https://github.com/KirtanUgreja/no-touchy/issues/new?template=idea.yml).
- [Contribute](CONTRIBUTING.md) a change.
- [Report a security problem](SECURITY.md) in private.

No Touchy has an [MIT licence](LICENSE). It is inspired by [Wee Woo](https://getweewooapp.com), and not affiliated with it. The voice is synthetic, made with [Phonon](https://huggingface.co/gradium/phonon-31m-en).
