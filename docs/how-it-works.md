# How it works

```mermaid
flowchart LR
    A[Motion sensor, lid, keys,<br>charger, USB] --> B[sensors.blood<br>what changed?] --> C[watch.blood<br>a theft or a bump?] --> D[alarm.blood<br>what should it do?]
    L[macOS lock screen's log] --> R[refused.blood<br>a wrong password?] --> D
    D --> E[camera.blood<br>takes photos]
    D --> F[voice.blood<br>warning and alarm]
    D --> G[alerts.blood<br>iCloud Drive and email]
```

| File | Holds |
|---|---|
| `watch.blood` | Tells a theft from a bumped table. Calls nothing of Apple's, so it is easy to test. |
| `alarm.blood` | Decides when to take a photo, warn and sound the alarm. Also easy to test. |
| `rules.blood` | The modes, and what each cause sets off |
| `refused.blood` | Reads from the Mac's log that a password was refused |
| `sensors.blood` | Whether the Mac is locked, moved, closed, unplugged or typed on |
| `camera.blood` | Takes a burst of photos and keeps the best |
| `voice.blood` | The warning and the alarm |
| `history.blood` | Sorts photos and logs into visits |
| `lock.blood` | Encrypts photos and logs, and opens them with Touch ID |
| `alerts.blood` | Copies to iCloud Drive, and email |
| `news.blood` | Offering a newer version, and putting it in place |
| `login.blood`, `menu.blood` | Opening at login, and the menu bar icon |
| `window.blood`, `screens.blood`, `widgets.blood` | The window |
| `apple.blood` | Every call to Apple's code, and nothing else |
| `main.blood` | Puts it all together |

## All in Blood

There is no Swift, Objective-C or C file here. `apple.blood` calls macOS directly, and `package.blood` lists every outside function the app may call. That list is a good place to start if you want to know what No Touchy can do.

## Two processes

The part that watches has no window. The window is a process of its own and shares only the settings file and the photo folder with it, so closing the window does not stop the watching.

## Safety

- **Passwords.** macOS writes in its log that the lock screen refused someone, and never what was typed. No Touchy asks for those lines only.
- **Photos.** They stay in `~/Library/Application Support/No Touchy`. With the Touch ID lock on, they are encrypted, and a key in the Mac's security chip opens them. New ones can still be added while the Mac is locked. File names stay readable.
- **Email.** It goes from your address to your address. The app password is kept in the Keychain.
- **Updates.** One is put in place only if it is signed with this project's certificate and newer than what is running.
- `bundle.sh` turns on the hardened runtime, so other programs cannot load code into the app to borrow its camera permission.

## Good to know

- The motion sensor, the lid's angle and the lock screen's log are not documented by Apple. A macOS update could break them.
- `bundle.sh` signs with a certificate named **Edgeglide Signing** if your keychain has one, so macOS keeps the camera permission between builds. Without it, macOS asks again after each rebuild.

## Release

Raise the version and add what is new to `CHANGELOG.md`. `./release.sh` builds `dist/NoTouchy.dmg` for people, `dist/NoTouchy.zip` with its checksum for `install.sh` and updates, and prints the line that publishes them. The release's tag must be `v` and the version.
