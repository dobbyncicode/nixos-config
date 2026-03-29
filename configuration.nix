{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./system/user-settings.nix
      ./system/boot-settings.nix
      ./system/network-settings.nix
      ./system/desktop-environment.nix
      ./system/audio-settings.nix
      ./system/package-essentials.nix
    ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "25.05"; # Did you read the comment?
}

