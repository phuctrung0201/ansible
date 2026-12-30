# Catppuccin Mocha colors — managed by Ansible.
# Keywords mauve, commands blue, strings green, operators pink, comments grey.

set -g fish_color_normal "#cdd6f4"
set -g fish_color_command "#89b4fa"
set -g fish_color_keyword "#cba6f7"
set -g fish_color_quote "#a6e3a1"
set -g fish_color_redirection "#f5c2e7"
set -g fish_color_end "#fab387"
set -g fish_color_error "#f38ba8"
set -g fish_color_param "#f2cdcd"
set -g fish_color_comment "#7f849c"
set -g fish_color_gray "#6c7086"
set -g fish_color_selection --background="#45475a"
set -g fish_color_search_match --background="#45475a"
set -g fish_color_option "#a6e3a1"
set -g fish_color_operator "#f5c2e7"
set -g fish_color_escape "#eba0ac"
set -g fish_color_autosuggestion "#6c7086"
set -g fish_color_cancel "#f38ba8"
set -g fish_color_valid_path
set -g fish_pager_color_progress "#6c7086"
set -g fish_pager_color_prefix "#89b4fa" --bold
set -g fish_pager_color_completion "#cdd6f4"
set -g fish_pager_color_description "#6c7086"
set -g fish_pager_color_selected_background --background="#45475a"

# Prompt colors (referenced by 20-prompt.fish)
set -g fish_color_cwd "#89b4fa"
set -g fish_color_vcs "#cba6f7"

# vi-mode indicator colors (referenced by 20-prompt.fish)
# normal=blue, insert=green, replace=red, visual=yellow.
set -g fish_mode_color_insert  "#a6e3a1"
set -g fish_mode_color_default "#89b4fa"
set -g fish_mode_color_replace "#f38ba8"
set -g fish_mode_color_visual  "#f9e2af"
# Foreground for the mini.nvim-style mode block (dark text on colored bg).
set -g fish_mode_fg "#1e1e2e"

# bat (also the pager for git)
set -gx BAT_THEME "Catppuccin Mocha"
