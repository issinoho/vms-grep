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
repos=$(jq -r '.[].repo' "$here/site/projects.json")  # set -e: a bad list stops here
for repo in $repos; do
    # The releases go through a file, not jq's argv: with their notes, ten of
    # them can pass the kernel's 128 KiB limit on one argument (vms-vupdate did
    # at v0.4.2, and the repo silently dropped out of the snapshot). Any failure
    # stops the script, so the job fails and the last good site stays up rather
    # than one missing a port. A repo with no releases yet is left out.
    if ! gh api "repos/$owner/$repo/releases?per_page=10" >"$tmp.rels"; then
        echo "site-releases: $repo: reading its releases from GitHub failed" >&2
        exit 1
    fi
    if ! n=$(jq 'length' "$tmp.rels"); then
        echo "site-releases: $repo: the releases reply is not JSON" >&2
        exit 1
    fi
    [ "$n" -gt 0 ] || continue
    if ! jq --arg repo "$repo" --slurpfile rels "$tmp.rels" '.[$repo] = [$rels[0][] | {
            tag_name, name, published_at, html_url, draft, prerelease,
            assets: [.assets[] | {name, size, browser_download_url}] }]' \
            "$tmp" >"$tmp.new"; then
        echo "site-releases: $repo: jq could not add its releases" >&2
        exit 1
    fi
    mv "$tmp.new" "$tmp"
done
jq --arg now "$(date -u +%Y-%m-%dT%H:%M:%SZ)" '{generated: $now, releases: .}' "$tmp" >"$out"
echo "wrote $out ($(jq '.releases | length' "$out") releases)"
