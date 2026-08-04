#!/bin/sh
# Sets colors from pywal to cava dynamically

# 1. Generate the template (if wal was just run, this happens automatically)
# If you're running this separately, you might need:
# wal -R  # to regenerate from current wallpaper

# 2. Copy just the color config (assuming your template is named 'cava')
cp ~/.cache/wal/cava-config ~/.config/cava/config

# 3. Tell cava to reload
pkill -USR2 cava
