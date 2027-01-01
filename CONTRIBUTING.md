# Contributing to No Touchy

Thank you for helping. You do not need to write code: a clear bug report helps just as much, above all from a MacBook model that nobody has tried yet.

| You want to | Do this |
|---|---|
| Report a bug | Fill in the [bug form](https://github.com/KirtanUgreja/no-touchy/issues/new?template=bug.yml) |
| Suggest something | Fill in the [idea form](https://github.com/KirtanUgreja/no-touchy/issues/new?template=idea.yml) |
| Fix a typo or unclear text | Send a pull request straight away |
| Fix a bug | Comment on its issue first, so that two people do not fix the same one |
| Add something new | Open an idea first, and wait for a yes before you write the code |
| Report a security problem | Follow [SECURITY.md](SECURITY.md), not a public issue |

## What fits

No Touchy guards a locked MacBook, and stays small. A new feature fits if it:

- helps while the Mac is locked and its owner is away
- keeps photos with the owner: no server of ours, and no account
- does not photograph or record anyone while the Mac is unlocked
- is clear without a manual
- is written in Blood, without files in another language

## Set up

You need an Apple silicon MacBook with macOS 15 or later, the Xcode Command Line Tools and [Blood](https://blood-lang.org) 0.0.28. Newer versions of Blood may need changes to the code.

[Fork No Touchy](https://github.com/KirtanUgreja/no-touchy/fork), then run this with your GitHub name in place of `YOUR-NAME`:

```sh
git clone https://github.com/YOUR-NAME/no-touchy.git
cd no-touchy
git config core.hooksPath .githooks
blood test
./bundle.sh
open "dist/No Touchy.app"
```

The third line turns on a check that every commit raises the version. Quit any other copy of No Touchy first. macOS asks for the camera again after each build of your own.

[How it works](docs/how-it-works.md) says what each file holds. `blood guide` explains the language.

## Send a change

1. Keep it to one change, on a branch of its own.
2. Add a test for it. `watch.blood` and `alarm.blood` decide everything and are the easiest to test.
3. Raise the version: `./version.sh patch` for a fix, `./version.sh minor` for something new.
4. Run `blood test`.
5. Try it on a Mac that is really locked. The tests only pretend.
6. If a screen changed, add a picture of it, without anyone's face.
7. Open the pull request, and say in your own words what changed and why.

You may use AI tools. Read, understand and test what they write, because you answer for it.

One person reviews everything in their spare time. If you hear nothing for two weeks, add a comment.

By sending a change, you agree to share it under the [MIT licence](LICENSE). Everyone here follows the [code of conduct](CODE_OF_CONDUCT.md).
