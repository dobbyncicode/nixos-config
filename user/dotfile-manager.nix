{ config, pkgs, username, ... }:

let
	dots = path: config.lib.file.mkOutOfStoreSymlink "/home/${username}/nixos-config/user/dotfiles/${path}";
in {
	home.username = username;
	home.homeDirectory = "/home/${username}";
	home.stateVersion = "25.05";

	programs.home-manager.enable = true;

	imports = [
		./user-apps/packages.nix
	];

	home.file = {
		".config/hypr".source = dots "hypr";
		".config/nvim".source = dots "nvim";
		".config/fish".source = dots "fish";
		".config/foot".source = dots "foot";
	};
}
