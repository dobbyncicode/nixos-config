{ config, lib, pkgs, ... }:

{
  # --- [ Graphical Application Selection ] ---------------------------------
  home.packages = with pkgs; [
    brave
    gemini-cli
    thunar
  ];
}
