{ config, lib, pkgs, ... }:

let
  # --- [ Feature Toggle Check ] ---------------------------------
  feature-settings = config.manage-dots.software.essentials;
in {
  # --- [ Feature Implementation ] ---------------------------------
  config = lib.mkIf feature-settings.enable {
    # --- [ Shell Configuration ] ---------------------------------
    programs.fish.enable = true;

    # --- [ Core Utility Packages ] ---------------------------------
    environment.systemPackages = with pkgs; [
      wget
      curl
      git
      zip
      unzip
      tree
      ripgrep
      fzf
      fd
      eza
      neovim
      pavucontrol
      mpv
    ];
  };
}
