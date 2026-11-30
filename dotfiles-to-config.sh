#!/usr/bin/env bash


folders=("zed" "helix" "alacritty" "oxwm" "picom")

for folder in "${folders[@]}"
do
  echo copying $folder to .config
  cp -r $folder ~/.config/
done
