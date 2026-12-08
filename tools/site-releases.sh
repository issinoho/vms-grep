#!/bin/bash
# Write the recent GitHub releases (up to 10) of every port listed in
# site/projects.json to site/releases.json (or to $1). The web site reads this
# snapshot first and then asks the GitHub API directly, so a page is never
# staler than the last deploy. It combines each port's list itself (app.js,
# combineReleases): per architecture, the kit from the newest release that has
# one, so an Alpha-only release doesn't hide the other architectures' kits.
# Needs gh (authenticated, or GH_TOKEN set) and jq.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
out=${1:-$here/site/releases.json}
owner=${SITE_OWNER:-issinoho}

tmp=$(mktemp)
trap 'rm -f "$tmp" "$tmp.rels" "$tmp.new"' EXIT
echo '{}' >"$tmp"
for repo in $(jq -r '.[].repo' "$here/site/projects.json"); do
    # The releases go through a file, not jq's argv: with their notes, ten of
    # them can pass the kernel's 128 KiB limit on one argument (vms-vupdate did
    # at v0.4.2, and the repo silently dropped out of the snapshot).
    if gh api "repos/$owner/$repo/releases?per_page=10" >"$tmp.rels" 2>/dev/null &&
        [ "$(jq 'length' "$tmp.rels")" -gt 0 ]; then
        jq --arg repo "$repo" --slurpfile rels "$tmp.rels" '.[$repo] = [$rels[0][] | {
            tag_name, name, published_at, html_url, draft, prerelease,
            assets: [.assets[] | {name, size, browser_download_url}] }]' \
            "$tmp" >"$tmp.new" && mv "$tmp.new" "$tmp"
    fi
done
jq --arg now "$(date -u +%Y-%m-%dT%H:%M:%SZ)" '{generated: $now, releases: .}' "$tmp" >"$out"
echo "wrote $out ($(jq '.releases | length' "$out") releases)"
