# GitHub Dark High Contrast colors — managed by Ansible.
# Keywords/operators red, commands purple, strings light blue, comments light grey.

set -g fish_color_normal "#f0f3f6"
set -g fish_color_command "#dbb7ff"
set -g fish_color_keyword "#ff9492"
set -g fish_color_quote "#addcff"
set -g fish_color_redirection "#ff9492"
set -g fish_color_end "#ff9492"
set -g fish_color_error "#ff6a69"
set -g fish_color_param "#f0f3f6"
set -g fish_color_comment "#bdc4cc"
set -g fish_color_gray "#9ea7b3"
set -g fish_color_selection --background="#204770"
set -g fish_color_search_match --background="#204770"
set -g fish_color_option "#91cbff"
set -g fish_color_operator "#ff9492"
set -g fish_color_escape "#72f088"
set -g fish_color_autosuggestion "#9ea7b3"
set -g fish_color_cancel "#ff6a69"
set -g fish_color_valid_path
set -g fish_pager_color_progress "#bdc4cc"
set -g fish_pager_color_prefix "#71b7ff" --bold
set -g fish_pager_color_completion "#f0f3f6"
set -g fish_pager_color_description "#bdc4cc"
set -g fish_pager_color_selected_background --background="#204770"

# Prompt colors (referenced by 20-prompt.fish)
set -g fish_color_cwd "#71b7ff"
set -g fish_color_vcs "#dbb7ff"

# vi-mode indicator colors (referenced by 20-prompt.fish)
# normal=blue, insert=green, replace=red, visual=yellow.
set -g fish_mode_color_insert  "#26cd4d"
set -g fish_mode_color_default "#71b7ff"
set -g fish_mode_color_replace "#ff6a69"
set -g fish_mode_color_visual  "#f0b72f"
# Foreground for the mini.nvim-style mode block (dark text on colored bg).
set -g fish_mode_fg "#0a0c10"
