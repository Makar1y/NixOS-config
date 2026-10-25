#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

tmp="$(mktemp)"

# Dump the merged user config (config.toml + GUI overrides from the state dir).
if noctalia config export > "$tmp" 2>/dev/null; then
	# Keep the home path as @HOME@ so it tracks vars.nix instead of a hardcoded user.
	sed -i "s|${HOME}|@HOME@|g" "$tmp"
	mv "$tmp" ./modules/features/noctalia.toml
else
	echo "noctalia config export failed; keeping existing noctalia.toml" >&2
	rm -f "$tmp"
fi
