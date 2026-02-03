#!/bin/bash

# Directory containing your images
MOUNT="$HOME/Pictures/Wallpapers"

# Time between switches (300 = 5 minutes)
INTERVAL=300

# Function to handle the wallpaper switch safely
set_wallpaper() {
    img="$1"
    # 1. Preload the new image
    hyprctl hyprpaper preload "$img"
    
    # 2. Apply it (The comma means apply to ALL monitors)
    hyprctl hyprpaper wallpaper ",$img"
    
    # 3. Wait for the interval
    sleep $INTERVAL
    
    # 4. Clean up ONLY images that are not currently displayed
    # This fixes the "Black Screen" issue by ensuring the active one stays loaded
    hyprctl hyprpaper unload unused
}

# Infinite Loop
while true; do
    # Check if directory exists
    if [ -d "$MOUNT" ]; then
        # Find all images, SHUFFLE the list, and loop through them one by one
        # This ensures every image gets shown once before repeating (True Shuffle)
        find "$MOUNT" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \) | shuf | while read -r random_background; do
            set_wallpaper "$random_background"
        done
    else
        echo "Wallpaper directory not found."
        sleep 60
    fi
done
