# Gum colors for the current theme, sourced by the shell and the terminal launchers.
# Values are "#rrggbb": gum treats anything else as no color.
# Highlights use the accent: the selection colors of some themes are too faint for them.
# The background is left to the terminal, except where it marks the highlight.

# Gum Style (generic) Variables
export FOREGROUND="{{ foreground }}"
export BACKGROUND="{{ background }}"
export BORDER_FOREGROUND="{{ accent }}"
export BORDER_BACKGROUND="{{ background }}"

# Gum Confirm Style Variables
export GUM_CONFIRM_PROMPT_FOREGROUND="{{ accent }}"
export GUM_CONFIRM_SELECTED_FOREGROUND="{{ background }}"
export GUM_CONFIRM_SELECTED_BACKGROUND="{{ accent }}"
export GUM_CONFIRM_UNSELECTED_FOREGROUND="{{ foreground }}"
# Without it gum paints a dark gray button, unreadable on light themes.
export GUM_CONFIRM_UNSELECTED_BACKGROUND="{{ background }}"

# Gum Input Style Variables
export GUM_INPUT_PROMPT_FOREGROUND="{{ accent }}"
export GUM_INPUT_PLACEHOLDER_FOREGROUND="{{ color8 }}"
export GUM_INPUT_CURSOR_FOREGROUND="{{ cursor }}"
export GUM_INPUT_HEADER_FOREGROUND="{{ foreground }}"

# Gum Choose Style Variables
export GUM_CHOOSE_CURSOR_FOREGROUND="{{ accent }}"
export GUM_CHOOSE_HEADER_FOREGROUND="{{ foreground }}"
export GUM_CHOOSE_ITEM_FOREGROUND="{{ foreground }}"
export GUM_CHOOSE_SELECTED_FOREGROUND="{{ accent }}"

# Gum Filter Style Variables
export GUM_FILTER_PROMPT_FOREGROUND="{{ accent }}"
export GUM_FILTER_TEXT_FOREGROUND="{{ foreground }}"
export GUM_FILTER_MATCH_FOREGROUND="{{ accent }}"
export GUM_FILTER_CURSOR_TEXT_FOREGROUND="{{ accent }}"
export GUM_FILTER_INDICATOR_FOREGROUND="{{ accent }}"
export GUM_FILTER_HEADER_FOREGROUND="{{ foreground }}"
export GUM_FILTER_PLACEHOLDER_FOREGROUND="{{ color8 }}"
export GUM_FILTER_SELECTED_PREFIX_FOREGROUND="{{ accent }}"
export GUM_FILTER_UNSELECTED_PREFIX_FOREGROUND="{{ color8 }}"

# Gum Table Style Variables
export GUM_TABLE_HEADER_FOREGROUND="{{ foreground }}"
export GUM_TABLE_CELL_FOREGROUND="{{ foreground }}"
export GUM_TABLE_BORDER_FOREGROUND="{{ color8 }}"
export GUM_TABLE_SELECTED_FOREGROUND="{{ accent }}"

# Gum Spin Style Variables
export GUM_SPIN_SPINNER_FOREGROUND="{{ accent }}"
export GUM_SPIN_TITLE_FOREGROUND="{{ foreground }}"

# Gum File Style Variables
export GUM_FILE_CURSOR_FOREGROUND="{{ accent }}"
export GUM_FILE_SYMLINK_FOREGROUND="{{ foreground }}"
export GUM_FILE_DIRECTORY_FOREGROUND="{{ foreground }}"
export GUM_FILE_FILE_FOREGROUND="{{ foreground }}"
export GUM_FILE_PERMISSIONS_FOREGROUND="{{ color8 }}"
export GUM_FILE_SELECTED_FOREGROUND="{{ accent }}"
export GUM_FILE_FILE_SIZE_FOREGROUND="{{ color8 }}"
export GUM_FILE_HEADER_FOREGROUND="{{ foreground }}"

# Gum Pager Style Variables
export GUM_PAGER_FOREGROUND="{{ foreground }}"
export GUM_PAGER_LINE_NUMBER_FOREGROUND="{{ color8 }}"
export GUM_PAGER_MATCH_FOREGROUND="{{ accent }}"
export GUM_PAGER_MATCH_HIGH_FOREGROUND="{{ accent }}"
export GUM_PAGER_HELP_FOREGROUND="{{ color8 }}"

# Gum Write Style Variables
export GUM_WRITE_BASE_FOREGROUND="{{ foreground }}"
export GUM_WRITE_CURSOR_LINE_NUMBER_FOREGROUND="{{ color8 }}"
export GUM_WRITE_CURSOR_LINE_FOREGROUND="{{ foreground }}"
export GUM_WRITE_CURSOR_LINE_BACKGROUND="{{ selection_background }}"
export GUM_WRITE_CURSOR_FOREGROUND="{{ cursor }}"
export GUM_WRITE_END_OF_BUFFER_FOREGROUND="{{ color8 }}"
export GUM_WRITE_LINE_NUMBER_FOREGROUND="{{ color8 }}"
export GUM_WRITE_HEADER_FOREGROUND="{{ foreground }}"
export GUM_WRITE_PLACEHOLDER_FOREGROUND="{{ color8 }}"
export GUM_WRITE_PROMPT_FOREGROUND="{{ foreground }}"

# Gum Log Style Variables
export GUM_LOG_LEVEL_FOREGROUND="{{ accent }}"
export GUM_LOG_TIME_FOREGROUND="{{ color8 }}"
export GUM_LOG_PREFIX_FOREGROUND="{{ foreground }}"
export GUM_LOG_MESSAGE_FOREGROUND="{{ foreground }}"
export GUM_LOG_KEY_FOREGROUND="{{ foreground }}"
export GUM_LOG_VALUE_FOREGROUND="{{ foreground }}"
export GUM_LOG_SEPARATOR_FOREGROUND="{{ color8 }}"
