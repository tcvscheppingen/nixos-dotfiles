#!/usr/bin/env bash

folders=( "helix" "oxwm" "picom")

for folder in "${folders[@]}"
do
    echo copying $folder to dotiles
    cp -r ~/.config/$folder .

done
