#!/bin/bash

# Usage info
show_help()
{
echo "
        Usage: bg [OPTION]
	  or:  bg [-n] [SOURCE]

	bg is a simple script written to allow changing desktop 
	wallpaper from a terminal window.

	Choosing one of the below options is mandatory.

        -h	Show this (h)elp information.
	-c	Show (c)urrent file path in use as wallpaper.
	-n	Set (n)ew file path for wallpaper. Must include
		a full path to the desired source file.
"
}

# Retrieve current wallpaper path
get_current()
{
local current=$(cat /etc/sway/config.d/40-sway-background.conf)
local delim="* bg "
local delim2=" fill"
local current2=${current#*$delim}
local current3=${current2%%$delim2*}
echo "
	Current wallpaper file: ${current3}
"
}

# Set new wallpaper path (always set as fill)
set_new()
{
local new=$OPTARG
echo "
	New wallpaper file: ${new}
	Use Mod + Shift + c to reload.
"
echo "output * bg ${new} fill" > /etc/sway/config.d/40-sway-background.conf
}

while getopts "hcn:" opt; do
	case $opt in
    		h) show_help ;;
		c) get_current ;;
		n) set_new ;;
    		\?) echo "Invalid option -$OPTARG" ;;
  	esac
done
