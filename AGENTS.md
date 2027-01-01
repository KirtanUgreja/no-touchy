This is a Blood package (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.
Run `blood check` and `blood test` after edits (both auto-sync disk).

- Every call to Apple's code goes in `apple.blood`. `watch.blood`, `alarm.blood`, `rules.blood` and `history.blood` call none, so that they can be tested.
- Never use a photo of a real person in a test, a picture or an issue.

## Every change raises the version

However small the change, code or not, raise the version as part of it, before committing:

- `./version.sh patch` for a fix or a small change
- `./version.sh minor` for something new
- `./version.sh major` when people's settings or photos stop working

The commit hook refuses the commit if this was forgotten. In a new clone, turn it on with `git config core.hooksPath .githooks`.

No Touchy compares its version with the tag of the latest GitHub release, and offers an update when that one is newer. So a release's tag is always `v` and the version it was built from, such as `v0.3.0`.
