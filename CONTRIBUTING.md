# Contributing

A clear bug report helps as much as code. Say what you did, what happened, and your Mac and macOS version. Please do not attach photos of other people.

To change the code you need the Xcode Command Line Tools and [Blood](https://blood-lang.org).

```sh
git clone https://github.com/KirtanUgreja/no-touchy.git
cd no-touchy
git config core.hooksPath .githooks
blood test
./bundle.sh
open "dist/No Touchy.app"
```

1. One change at a time. For something new, open an issue first.
2. Add a test. `watch.blood` and `alarm.blood` decide everything and are the easiest to test.
3. Raise the version with `./version.sh patch`, or `minor` for something new.
4. Try it on a Mac that is really locked. The tests only pretend.

You may use AI tools. Read, understand and test what they write. Changes are shared under the [MIT licence](LICENSE), and the [code of conduct](CODE_OF_CONDUCT.md) applies.
