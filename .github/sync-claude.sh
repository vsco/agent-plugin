#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

rm -rf claude/skills
cp -R skills claude/skills
cp icon.png LICENSE claude/
perl -0pe 's/\n+## Layout\n.*/\n/s' README.md > claude/README.md

root_version=$(jq -r .version plugin.json)
claude_version=$(jq -r .version claude/.claude-plugin/plugin.json)
if [[ "$root_version" != "$claude_version" ]]; then
    echo "Version mismatch: plugin.json is $root_version, claude/.claude-plugin/plugin.json is $claude_version" >&2
    exit 1
fi

generated=(claude/skills claude/icon.png claude/LICENSE claude/README.md)
drift=$(git diff --name-only -- "${generated[@]}"; git ls-files --others --exclude-standard -- "${generated[@]}")
if [[ "${1:-}" == "--check" && -n "$drift" ]]; then
    echo "$drift" >&2
    echo "claude/ is out of sync with the root. Run .github/sync-claude.sh and commit the result." >&2
    exit 1
fi
