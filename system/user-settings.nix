{ config, pkgs, username, ... }:

{
	time.timeZone = "Asia/Manila";
	i18n.defaultLocale = "en_PH.UTF-8";
	services.getty.autologinUser = username;

	users.users.${username} = {
		isNormalUser = true;
		shell = pkgs.fish;
		extraGroups = [
			"wheel"
			"networkmanager"
			"video"
			"audio"
		];
	};
}
