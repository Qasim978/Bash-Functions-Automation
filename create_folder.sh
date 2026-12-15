#!/bin/bash

create_folder_if_not_exists() {

    local FOLDER=$1

    # Check if the argument is empty
    if [ -z "$FOLDER" ]; then
        echo "Error: No folder name provided."
        echo "Usage: create_folder_if_not_exists <folder_name>"
        exit 1
    fi

    # Check if the folder already exists
    if [ -d "$FOLDER" ]; then
        echo "Folder '$FOLDER' already exists."
    else
        mkdir "$FOLDER"
        echo "Folder '$FOLDER' created."
    fi
}

# Example usage
create_folder_if_not_exists my-app-folder
