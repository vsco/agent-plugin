#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

files=(plugin.json mcp.json icon.png LICENSE skills)
version=$(git show HEAD:plugin.json | jq -r .version)

for file in "${files[@]}"; do
    git cat-file -e "HEAD:$file" 2>/dev/null || { echo "$file is not committed" >&2; exit 1; }
done

mkdir -p dist
name="vsco-chatgpt-$version"
zip="dist/$name.zip"
git archive --format=zip --prefix="$name/" -o "$zip" HEAD "${files[@]}"
echo "Wrote $zip"
