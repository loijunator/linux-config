# !/bin/bash

function run {
	if ! pgrep $1 ;
	then 
	  $@&
	fi
}
run prime-offload & 

$HOME/.config/polybar/launch.sh &

run sxhkd -c ~/.config/sxhkd/sxhkdrc &

picom &

nitrogen --restore &

dunst &

nitrogen --restore & 

unclutter
