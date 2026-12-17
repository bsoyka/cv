#!/usr/bin/env bash
# Render the CV in my brand's main color, so it always matches everything else.
# Any arguments go to RenderCV, like --watch.
#
# The color comes from the published brand.json (bsoyka/bsoyka). Set BRAND_JSON
# to a local copy to try a change before publishing it.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [[ -n "${BRAND_JSON:-}" ]]; then
    brand="$(cat "$BRAND_JSON")"
else
    brand="$(curl --fail --silent --show-error --retry 3 https://assets.bensoyka.com/brand.json)"
fi

color="$(jq --raw-output '.colors.primary.hex' <<<"$brand")"
if [[ ! "$color" =~ ^#[0-9a-fA-F]{6}$ ]]; then
    echo "error: brand.json's primary color is '$color', not a hex color" >&2
    exit 1
fi

args=()
for part in name headline connections section_titles links; do
    args+=("--design.colors.$part" "$color")
done

uv run rendercv render Ben_Soyka_CV.yaml "${args[@]}" "$@"
