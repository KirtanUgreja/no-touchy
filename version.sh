#!/bin/sh
# No Touchy's version. Every change raises it: No Touchy compares it with the latest release on GitHub.
#   ./version.sh                             says it
#   ./version.sh patch | minor | major       raises it
#   ./version.sh check                       fails if something changed since the last commit and it did not
#   ./version.sh check --staged [commit]     the same for what is about to be committed, for the commit hook
# It is written in news.blood. package.blood repeats it, and bundle.sh puts it in the app.
set -eu
cd "$(dirname "$0")"

stop() { echo "version.sh: $1" >&2; exit 1; }
in_app() { sed -n 's/^pub const VERSION: str = "\([0-9.]*\)"$/\1/p'; }
in_package() { sed -n 's/^    version: "\([0-9.]*\)"$/\1/p'; }
# One number that grows with the version, so that two can be compared.
number() { echo "$1" | awk -F. 'NF == 3 { print $1 * 1000000 + $2 * 1000 + $3 }'; }

now=$(in_app < news.blood)
[ -n "$(number "$now")" ] || stop "news.blood should say VERSION is three numbers, such as 1.2.3"

case "${1:-}" in
"") echo "$now" ;;
number) number "$now" ;;
patch|minor|major)
    next=$(echo "$now" | awk -F. -v part="$1" '{
        if (part == "major") print ($1 + 1) ".0.0"
        else if (part == "minor") print $1 "." ($2 + 1) ".0"
        else print $1 "." $2 "." ($3 + 1) }')
    sed -i '' "s/^pub const VERSION: str = \".*\"\$/pub const VERSION: str = \"$next\"/" news.blood
    sed -i '' "s/^    version: \".*\"\$/    version: \"$next\"/" package.blood
    echo "$now is now $next" ;;
check)
    git rev-parse --git-dir >/dev/null 2>&1 || exit 0
    since=${3:-HEAD}
    # Nothing to compare the very first commit with.
    git rev-parse -q --verify "$since" >/dev/null || exit 0
    if [ "${2:-}" = --staged ]; then
        ! git diff --cached --quiet "$since" || exit 0
        now=$(git show :news.blood | in_app)
        package=$(git show :package.blood | in_package)
    else
        ! git diff --quiet "$since" || exit 0
        package=$(in_package < package.blood)
    fi
    [ "$now" = "$package" ] || stop "news.blood says $now, and package.blood says $package"
    was=$(git show "$since:news.blood" | in_app)
    [ "$(number "$now")" -gt "$(number "$was")" ] ||
        stop "something changed, and the version is still $now. Raise it: ./version.sh patch (or minor, or major)" ;;
*) stop "say patch, minor, major or check, or nothing to see the version" ;;
esac
