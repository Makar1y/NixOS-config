#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

nix flake update niridm
sudo nixos-rebuild switch --flake .#main
