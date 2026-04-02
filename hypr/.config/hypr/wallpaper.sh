#!/bin/bash

# Path to your wallpaper folder
WALLPAPER_DIR="$HOME/Bilder/wallpapers"
# Path where hyprlock expects the image
LINK_PATH="$HOME/.config/hypr/current_wallpaper.png"

# Select a random file
RANDOM_PIC=$(find "$WALLPAPER_DIR" -type f | shuf -n 1 | head -n 1)

# 1. Update the symlink for hyprlock
# '-sf' forces the update even if the link already exists
ln -sf "$RANDOM_PIC" "$LINK_PATH"

# 2. Update the session wallpaper via hyprpaper
# We use the actual file path here to ensure hyprpaper loads it correctly
hyprctl hyprpaper preload "$RANDOM_PIC" > /dev/null 2>&1
hyprctl hyprpaper wallpaper ",$RANDOM_PIC" > /dev/null 2>&1
hyprctl hyprpaper unload unused > /dev/null 2>&1
