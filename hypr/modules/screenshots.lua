-- Screenshot shortcuts via ~/dotfiles/scripts/screenshot.sh

-- Print: Spectacle-style frozen screen editor (crop, arrows, blur, text)
hl.bind("Print", hl.dsp.exec_cmd("$HOME/dotfiles/scripts/screenshot.sh edit"))

-- SUPER + Print: instant silent fullscreen screenshot to Screenshots/Direct + clipboard
hl.bind("SUPER + Print", hl.dsp.exec_cmd("$HOME/dotfiles/scripts/screenshot.sh direct"))

-- SUPER + G: Select area -> Google Lens search in browser
hl.bind("SUPER + G", hl.dsp.exec_cmd("$HOME/dotfiles/scripts/lens.sh"))
