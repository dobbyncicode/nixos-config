{ config, pkgs, ... }: 

{
	programs.hyprland = {
		enable = true;
		xwayland.enable = true;
	};

	environment = {
		systemPackages = with pkgs; [
			hyprland
			kitty
			waybar
			rofi
		];

		loginShellInit = ''
			if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
				exec start-hyprland
			fi
		'';
	};
}
