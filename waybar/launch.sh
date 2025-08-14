killall waybar

if [[$USER = "loijun"]]
then 
  waybar -c ~/.config/waybar/config & -s ~/.config/waybar/style.css
else
  waybar &
fi
