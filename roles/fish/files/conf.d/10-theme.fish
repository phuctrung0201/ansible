# Aura colors — managed by Ansible.
# Keywords/operators orange, commands purple, strings green, comments grey.

set -g fish_color_normal "#edecee"
set -g fish_color_command "#a277ff"
set -g fish_color_keyword "#ffca85"
set -g fish_color_quote "#61ffca"
set -g fish_color_redirection "#ffca85"
set -g fish_color_end "#ffca85"
set -g fish_color_error "#ff6767"
set -g fish_color_param "#edecee"
set -g fish_color_comment "#6d6d6d"
set -g fish_color_gray "#6d6d6d"
set -g fish_color_selection --background="#3d375e"
set -g fish_color_search_match --background="#3d375e"
set -g fish_color_option "#61ffca"
set -g fish_color_operator "#ffca85"
set -g fish_color_escape "#54c59f"
set -g fish_color_autosuggestion "#6d6d6d"
set -g fish_color_cancel "#ff6767"
set -g fish_color_valid_path
set -g fish_pager_color_progress "#6d6d6d"
set -g fish_pager_color_prefix "#ffca85" --bold
set -g fish_pager_color_completion "#edecee"
set -g fish_pager_color_description "#6d6d6d"
set -g fish_pager_color_selected_background --background="#3d375e"

# Prompt colors (referenced by 20-prompt.fish)
set -g fish_color_cwd "#82e2ff"
set -g fish_color_vcs "#a277ff"
set -g fish_color_zmx "#54c59f"

# vi-mode indicator colors (referenced by 20-prompt.fish)
# normal=blue, insert=green, replace=peach, visual=mauve.
set -g fish_mode_color_insert  "#61ffca"
set -g fish_mode_color_default "#82e2ff"
set -g fish_mode_color_replace "#ffca85"
set -g fish_mode_color_visual  "#a277ff"
# Foreground for the mini.nvim-style mode block (dark text on colored bg).
set -g fish_mode_fg "#15141b"
