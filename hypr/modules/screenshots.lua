-- Screenshot keybindings using grim, slurp, and wl-copy

-- Press PrintScreen: select area -> save to Pictures/Screenshots + copy to clipboard
hl.bind("Print", hl.dsp.exec_cmd('GEOM=$(slurp) && FILE=~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png && grim -g "$GEOM" "$FILE" && wl-copy < "$FILE"'))

-- Press SUPER + PrintScreen: full screen -> save to Pictures/Screenshots + copy to clipboard
hl.bind("SUPER + Print", hl.dsp.exec_cmd('FILE=~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png && grim "$FILE" && wl-copy < "$FILE"'))
