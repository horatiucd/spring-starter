#!/usr/bin/env bash
# Usage: new-spring-starter-project.sh <artifact-id> [group-id] [base-package] [target-dir]
set -euo pipefail

OLD_ARTIFACT=spring-starter
OLD_GROUP=com.hcd
OLD_PACKAGE=com.hcd.springstarter
OLD_CLASS=SpringStarter

SKILL_PATH=.claude/skills/new-spring-starter-project

fail() {
    echo "ERROR: $1" >&2
    exit 1
}

[[ $# -ge 1 && $# -le 4 ]] || fail "usage: new-spring-starter-project.sh <artifact-id> [group-id] [base-package] [target-dir]"

template=$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)
template=$(cd "$template" && pwd)

artifact=$1
group=${2:-$OLD_GROUP}
package=${3:-$group.${artifact//-/}}
target=${4:-$(dirname "$template")/$artifact}

package_regex='^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)*$'
[[ $artifact =~ ^[a-z][a-z0-9]*(-[a-z0-9]+)*$ ]] || fail "artifact id must be kebab-case: $artifact"
[[ $artifact != "$OLD_ARTIFACT" ]] || fail "artifact id must differ from the template's"
[[ $group =~ $package_regex ]] || fail "invalid group id: $group"
[[ $package =~ $package_regex ]] || fail "invalid base package: $package"

class=
IFS=- read -ra words <<< "$artifact"
for word in "${words[@]}"; do
    class+=${word^}
done

[[ ! -e $target || -d $target ]] || fail "target is not a directory: $target"
[[ ! -d $target || -z $(ls -A "$target") ]] || fail "target directory is not empty: $target"

# Checked before creating anything, on the closest existing ancestor.
ancestor=$target
while [[ ! -d $ancestor ]]; do
    ancestor=$(dirname "$ancestor")
done
! git -C "$ancestor" rev-parse --git-dir > /dev/null 2>&1 || fail "target is inside a git repository: $target"

if [[ -n $(git -C "$template" status --porcelain -- . ":(exclude)$SKILL_PATH") ]]; then
    echo "WARNING: the template has uncommitted changes, these are not copied" >&2
fi

mkdir -p "$target"
target=$(cd "$target" && pwd)
git -C "$template" archive HEAD -- . ":(exclude)$SKILL_PATH" | tar -x -C "$target"
cd "$target"

find . -type f -exec grep -IlE "$OLD_ARTIFACT|${OLD_PACKAGE//./[./]}|$OLD_CLASS|<groupId>$OLD_GROUP</groupId>" {} + |
    while IFS= read -r file; do
        sed -i \
            -e "s|<groupId>${OLD_GROUP//./\\.}</groupId>|<groupId>$group</groupId>|g" \
            -e "s|${OLD_PACKAGE//./\\.}|$package|g" \
            -e "s|${OLD_PACKAGE//.//}|${package//.//}|g" \
            -e "s|$OLD_CLASS|$class|g" \
            -e "s|$OLD_ARTIFACT|$artifact|g" \
            "$file"
    done

for root in src/main/java src/test/java; do
    # Moved aside first, as the new package may be nested in the old one.
    mv "$root/${OLD_PACKAGE//.//}" "$root/.moving"
    find "$root" -mindepth 1 -type d -empty ! -name .moving -delete
    mkdir -p "$(dirname "$root/${package//.//}")"
    mv "$root/.moving" "$root/${package//.//}"
done

find src -type f -name "$OLD_CLASS*" | while IFS= read -r file; do
    name=$(basename "$file")
    mv "$file" "$(dirname "$file")/$class${name#"$OLD_CLASS"}"
done

git init -q

echo "Created $artifact in $target"
echo "  group id:     $group"
echo "  base package: $package"
echo "  main class:   ${class}Application"
