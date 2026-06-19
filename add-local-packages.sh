#!/bin/bash

neovim_config_path="$XDG_CONFIG_HOME/nvim"

if [[ ! -d "$neovim_config_path" ]]; then
    echo "Neovim config folder does not exist."
    exit 1
fi

plugin_path=$1

if [[ $plugin_path = "" ]]; then
    echo "Type the path where your local plugin is located."
    exit 1
fi

if [[ ! -d "$plugin_path" ]]; then
    echo "This directory ($plugin_path) does not exist or it is not a directory."
    exit 1
fi

plugin_name=$(basename "$plugin_path")
package_folder_path="$neovim_config_path/pack/vendor/start"
plugin_pack_folder_path="$package_folder_path/$plugin_name"

mkdir -p "$package_folder_path"

ln -s "$plugin_path" "$plugin_pack_folder_path" && echo "Done! '$plugin_name' belongs to Neovim packages and it's located at: $plugin_pack_folder_path"
