{ config, lib, pkgs, ... }:

let
  # --- [ Feature Toggle Check ] ---------------------------------
  feature-settings = config.manage-dots.appearance.fonts;
in {
  # --- [ Feature Implementation ] ---------------------------------
  config = lib.mkIf feature-settings.enable {
    # --- [ Essential Font Selection ] ---------------------------------
    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-sans
    ];
  };
}
