{ configuration, library, packages, username, ... }:

{
  # --- [ User Profile Basics ] ---------------------------------
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.05";

  # --- [ Configuration Tools ] ---------------------------------
  programs.home-manager.enable = true;

  # --- [ User Application Selections ] ---------------------------------
  imports = [
    ./apps-and-tools/installed-packages.nix
  ];
}
