# Overview

Personal **macOS** machine setup for:

- [Fish](https://fishshell.com/) (default login shell — [Carapace](https://carapace.sh/) completions, [zoxide](https://github.com/ajeetdsouza/zoxide), vi mode, mise integration)
- [mise](https://mise.jdx.dev/)
- [Neovim](https://neovim.io/) with [LazyVim](https://www.lazyvim.org/) (GitHub Dark High Contrast, neo-tree float, language extras)
- [Obsidian](https://obsidian.md/) (default theme with a managed GitHub Dark High Contrast CSS override)
- [Rift](https://github.com/acsandmann/rift) (tiling WM, configured with the niri-style scrolling layout)
- [JankyBorders](https://github.com/FelixKratz/JankyBorders) (active-window border in the theme accent (GitHub blue) color)
- [Ghostty](https://ghostty.org/) (terminal; GitHub Dark High Contrast theme and quick terminal) with [zmx](https://zmx.sh/) for session persistence
- [Ardia](https://ardia.dev/) (Chromium-based browser with a vertical tab sidebar)
- [LastPass CLI](https://github.com/lastpass/lastpass-cli) (`flpass` fuzzy picker via [fzf](https://github.com/junegunn/fzf))

Fish config is deployed to `~/.config/fish/`.

# Prerequisites

- Python 3
- `pip`

# Runbook

Bootstrap Ansible and Galaxy collections:

```sh
pip install ansible ansible-lint
ansible-galaxy collection install -r requirements.yml
```

Run the full setup:

```sh
ansible-playbook main.yml
```

Run a specific role:

```sh
ansible-playbook main.yml --tags fish
```

The Obsidian role installs the app, deploys the GitHub Dark High Contrast snippet to
`~/wiki/.obsidian/snippets/`, and installs a local plugin that keeps the native
macOS traffic-light buttons hidden without revealing them on hover. It also
installs the Mermaid Next plugin (pinned release) plus a small local plugin that
re-tags plain ```mermaid blocks so they render with Mermaid Next in reading view
(Obsidian 1.15 ignores the plugin's own replace toggle; Live Preview still uses the
built-in renderer). Run it independently with:

```sh
ansible-playbook main.yml --tags obsidian
```

Rift (scrolling layout) is configured in `roles/rift/files/config.toml`, including its
keybindings. JankyBorders draws the active-window border (GitHub blue) from
`roles/borders/files/bordersrc`.

Ghostty's config lives in `roles/ghostty/files/config` and is deployed to
`~/.config/ghostty/config`.

zmx (libghostty-vt-based session persistence, no panes or windows) has its own role: a
pinned release binary in `~/.local/bin`; bump `zmx_version` in
`roles/zmx/defaults/main.yml` to upgrade.

Run any of these roles independently with `--tags ghostty`,
`--tags zmx`, `--tags rift` or `--tags borders`.

# Default login shell

To use fish as your default login shell, register the Homebrew binary in
`/etc/shells` and run `chsh` (requires sudo):

```sh
FISH="/opt/homebrew/bin/fish"
grep -qxF "$FISH" /etc/shells || echo "$FISH" | sudo tee -a /etc/shells
chsh -s "$FISH"
```

Log out and back in (or open a new terminal) for the change to take effect.
