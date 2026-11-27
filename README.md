# Obsidian in the ACO theme (add-on)

An optional add-on: install it and Obsidian looks like the rest of the ACO desktop, in every vault, without manual
steps. Obsidian itself comes from the Arch repositories and is updated with `pacman -Syu`; this package only adds the
theme, so nothing has to be maintained here when Obsidian changes.

- The colours, fonts and rounding come from aco-theme (`obsidian.css`, rendered from aco-theme's
  `aco-theme/obsidian.css.tpl`) and follow profile, light/dark and accent.
- `sync.sh` copies that snippet into every vault Obsidian knows (`~/.config/obsidian/obsidian.json`) as
  `.obsidian/snippets/aco.css` and switches it on once per vault, with the base colour scheme set to *Adapt to
  system* if none was chosen. Turning the snippet off in a vault stays off.
- It runs after every theme change (`aco-theme/reload.sh`) and at login (`aco-theme/session.sh`), so new vaults
  get it at the next login or theme change at the latest; `~/.config/aco-obsidian/sync.sh` does it at once.

```bash
aco install obsidian          # or: sudo pacman -S aco-arch-dotfiles-aco-obsidian
```

Package: `aco-arch-dotfiles-aco-obsidian`. Dependencies: obsidian, jq, aco-theme. [MIT licence](LICENSE).
