# Overview

Personal **macOS** machine setup for:

- [Fish](https://fishshell.com/) (default login shell — [Carapace](https://carapace.sh/) completions, [zoxide](https://github.com/ajeetdsouza/zoxide), vi mode, mise integration)
- [mise](https://mise.jdx.dev/)
- [Neovim](https://neovim.io/) with [LazyVim](https://www.lazyvim.org/) (Aura, neo-tree float, language extras)
- [Obsidian](https://obsidian.md/) (default theme with a managed Aura CSS override)
- [Paneru](https://github.com/karinushka/paneru) (sliding tiling WM, niri-style scrolling layout)
- [Rex](https://www.superlogical.com/rex) (libghostty-based terminal with persistent sessions; installed with the Aura theme palette, configured in-app)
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

The Obsidian role installs the app, deploys the Aura snippet to
`~/wiki/.obsidian/snippets/`, and installs a local plugin that keeps the native
macOS traffic-light buttons hidden without revealing them on hover. Run it
independently with:

```sh
ansible-playbook main.yml --tags obsidian
```

Paneru (scrolling layout) provides:

- Option+H/J/K/L to focus windows
- Option+Shift+H/J/K/L to swap the window left/down/up/right
- Option+Backquote/Option+Shift+Backquote to stack the window onto its left neighbour / unstack it
- Option+Semicolon/Option+Shift+Semicolon to cycle column width presets forward/backward
- Option+Quote to balance all column widths to the focused window, Option+Shift+Quote to equalize window heights in a stack
- Option+Tab to show Paneru's overview and Option+Shift+Tab to toggle floating
- Option+Q to quit Paneru (config reloads automatically on save)

Paneru draws the active-window border itself (Aura purple), replacing JankyBorders.

Rex is installed from the `rex-app` cask. Its theme, cursor, padding, Option-as-Alt and
quick terminal are set in Rex > Settings. The Aura palette ships in `roles/rex/files/aura` and is
deployed to `~/.config/rex/themes/aura` for Rex's Import Theme.

Run any of these roles independently with `--tags rex` or
`--tags paneru`.

# Default login shell

To use fish as your default login shell, register the Homebrew binary in
`/etc/shells` and run `chsh` (requires sudo):

```sh
FISH="/opt/homebrew/bin/fish"
grep -qxF "$FISH" /etc/shells || echo "$FISH" | sudo tee -a /etc/shells
chsh -s "$FISH"
```

Log out and back in (or open a new terminal) for the change to take effect.
