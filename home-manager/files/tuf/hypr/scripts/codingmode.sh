HYPRCODINGMODE=$(hyprctl getoption animations:enabled | sed -n '2p' | awk '{print $2}')
if [ $HYPRCODINGMODE = 1 ] ; then
  systemctl --user is-active waybar && systemctl --user stop waybar
    hyprctl --batch "\
        keyword animations:enabled 0;\
        keyword decoration:drop_shadow 0;\
        keyword decoration:blur:enabled 0;\
        keyword general:gaps_in 0;\
        keyword general:gaps_out 0;\
        keyword general:border_size 1;\
        keyword decoration:rounding 0"
    exit
fi
hyprctl reload
systemctl --user is-active waybar && systemctl --user stop waybar || systemctl --user start waybar
