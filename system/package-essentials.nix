{ config, pkgs, ... }:

{

	programs.fish.enable = true;


	environment.systemPackages = with pkgs; [
		git
		wget
		curl
		zip
		unzip
		tree
		ripgrep
		fzf
		fd
		neovim
		eza
		pavucontrol
		mpv

	];
}
