# GitHub Dark Default colors — managed by Ansible.
# Keywords/operators red, commands purple, strings light blue, comments grey.

set -g fish_color_normal "#e6edf3"
set -g fish_color_command "#d2a8ff"
set -g fish_color_keyword "#ff7b72"
set -g fish_color_quote "#a5d6ff"
set -g fish_color_redirection "#ff7b72"
set -g fish_color_end "#ff7b72"
set -g fish_color_error "#f85149"
set -g fish_color_param "#e6edf3"
set -g fish_color_comment "#8b949e"
set -g fish_color_gray "#8b949e"
set -g fish_color_selection --background="#30363d"
set -g fish_color_search_match --background="#30363d"
set -g fish_color_option "#79c0ff"
set -g fish_color_operator "#ff7b72"
set -g fish_color_escape "#7ee787"
set -g fish_color_autosuggestion "#6e7681"
set -g fish_color_cancel "#f85149"
set -g fish_color_valid_path
set -g fish_pager_color_progress "#8b949e"
set -g fish_pager_color_prefix "#58a6ff" --bold
set -g fish_pager_color_completion "#e6edf3"
set -g fish_pager_color_description "#8b949e"
set -g fish_pager_color_selected_background --background="#30363d"

# Prompt colors (referenced by 20-prompt.fish)
set -g fish_color_cwd "#58a6ff"
set -g fish_color_vcs "#d2a8ff"

# vi-mode indicator colors (referenced by 20-prompt.fish)
# normal=blue, insert=green, replace=red, visual=yellow.
set -g fish_mode_color_insert  "#3fb950"
set -g fish_mode_color_default "#58a6ff"
set -g fish_mode_color_replace "#f85149"
set -g fish_mode_color_visual  "#d29922"
# Foreground for the mini.nvim-style mode block (dark text on colored bg).
set -g fish_mode_fg "#0d1117"
