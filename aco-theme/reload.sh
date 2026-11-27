#!/usr/bin/env bash
# After a theme change: give every Obsidian vault the new colours.
exec bash "${XDG_CONFIG_HOME:-$HOME/.config}/aco-obsidian/sync.sh"
