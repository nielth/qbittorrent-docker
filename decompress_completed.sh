#!/bin/bash

# Input: Path to the completed torrent folder
TORRENT_PATH="$1"

# Ensure the input path is valid
if [ -z "$TORRENT_PATH" ] || [ ! -d "$TORRENT_PATH" ]; then
    echo "Invalid torrent path: $TORRENT_PATH"
    exit 1
fi

# Function to decompress files
decompress_files() {
    local folder="$1"

    # Find and decompress .rar files
    find "$folder" -type f -name '*.rar' -execdir unrar x -o+ "{}" \;

    # Find and decompress .zip files
    find "$folder" -type f -name '*.zip' -execdir unzip -o "{}" \;

    # You can add more archive types if needed
}

# Call the function
decompress_files "$TORRENT_PATH"

# Clean up compressed files (optional)
# Uncomment the next line to delete archives after decompression
# find "$TORRENT_PATH" -type f \( -name '*.rar' -o -name '*.zip' \) -delete

echo "Decompression completed for: $TORRENT_PATH"

exit 0

