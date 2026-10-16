#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

nix flake update niridm
./update-craft-apps.sh

sudo nixos-rebuild switch --flake .#main
