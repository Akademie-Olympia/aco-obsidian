#!/usr/bin/env bash
# At login: vaults created since the last theme change get the snippet too.
exec bash "${XDG_CONFIG_HOME:-$HOME/.config}/aco-obsidian/sync.sh"
