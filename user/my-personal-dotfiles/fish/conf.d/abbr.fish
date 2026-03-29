alias ls="eza --icons --group-directories-first -1"

abbr --set-cursor gac 'git add . && git commit -m "%"' 
abbr gp 'git push -u origin main'
abbr lla 'ls -la'
abbr yay 'cd ~/nixos-config && git add . && sudo nixos-rebuild switch --flake ~/nixos-config#DobbynciCode'
