#!/usr/bin/env bash
# ============================================================================
# Obsidian in the ACO theme (aco-obsidian).
# Copies the ACO snippet (rendered by aco-theme) into every vault Obsidian
# knows and switches it on once per vault; afterwards only the colours are
# refreshed, so turning the snippet off in Obsidian stays off.
# Runs after every theme change (reload.sh) and at login (session.sh).
# ============================================================================
set -euo pipefail

config_home=${XDG_CONFIG_HOME:-$HOME/.config}
snippet=$config_home/aco/theme/aco-theme/obsidian.css
vaults=$config_home/obsidian/obsidian.json
# Vaults where the snippet was switched on already.
enabled=${XDG_STATE_HOME:-$HOME/.local/state}/aco/obsidian-vaults

[[ -f $snippet && -f $vaults ]] || exit 0
command -v jq >/dev/null || exit 0
mkdir -p "${enabled%/*}"
touch "$enabled"

jq -r '.vaults // {} | to_entries[] | .value.path' "$vaults" | while IFS= read -r vault; do
    [[ -d $vault/.obsidian ]] || continue
    mkdir -p "$vault/.obsidian/snippets"
    # A copy, not a link: Obsidian notices the change and restyles at once.
    cp -f "$snippet" "$vault/.obsidian/snippets/aco.css"
    grep -Fxq -- "$vault" "$enabled" && continue
    appearance=$vault/.obsidian/appearance.json
    [[ -s $appearance ]] || echo '{}' >"$appearance"
    jq '.enabledCssSnippets = ((.enabledCssSnippets // []) + ["aco"] | unique)
        | .theme = (.theme // "system")' "$appearance" >"$appearance.tmp"
    mv -f "$appearance.tmp" "$appearance"
    printf '%s\n' "$vault" >>"$enabled"
done
