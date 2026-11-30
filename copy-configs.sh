#!/usr/bin/env bash

folders=("zed" "helix" "alacritty" "oxwm" "picom")

for folder in "${folders[@]}"
do
    echo copying $folder to dotiles
    cp -r ~/.config/$folder .

done
