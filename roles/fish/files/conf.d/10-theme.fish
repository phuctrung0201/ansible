# GitHub Dark colors — managed by Ansible.
# Keywords/operators red, commands purple, strings light blue, comments grey.

set -g fish_color_normal "#f0f6fc"
set -g fish_color_command "#d2a8ff"
set -g fish_color_keyword "#ff7b72"
set -g fish_color_quote "#a5d6ff"
set -g fish_color_redirection "#ff7b72"
set -g fish_color_end "#ff7b72"
set -g fish_color_error "#f85149"
set -g fish_color_param "#f0f6fc"
set -g fish_color_comment "#9198a1"
set -g fish_color_gray "#9198a1"
set -g fish_color_selection --background="#1e4273"
set -g fish_color_search_match --background="#1e4273"
set -g fish_color_option "#79c0ff"
set -g fish_color_operator "#ff7b72"
set -g fish_color_escape "#7ee787"
set -g fish_color_autosuggestion "#9198a1"
set -g fish_color_cancel "#f85149"
set -g fish_color_valid_path
set -g fish_pager_color_progress "#9198a1"
set -g fish_pager_color_prefix "#4493f8" --bold
set -g fish_pager_color_completion "#f0f6fc"
set -g fish_pager_color_description "#9198a1"
set -g fish_pager_color_selected_background --background="#1e4273"

# Prompt colors (referenced by 20-prompt.fish)
set -g fish_color_cwd "#4493f8"
set -g fish_color_vcs "#d2a8ff"

# vi-mode indicator colors (referenced by 20-prompt.fish)
# normal=blue, insert=green, replace=red, visual=yellow.
set -g fish_mode_color_insert  "#3fb950"
set -g fish_mode_color_default "#4493f8"
set -g fish_mode_color_replace "#f85149"
set -g fish_mode_color_visual  "#d29922"
# Foreground for the mini.nvim-style mode block (dark text on colored bg).
set -g fish_mode_fg "#0d1117"
