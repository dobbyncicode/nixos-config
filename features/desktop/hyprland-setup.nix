{ config, lib, pkgs, username, ... }:

let
  # --- [ Feature Toggle Check ] ---------------------------------
  feature-settings = config.manage-dots.desktop.hyprland;

  # --- [ Configuration Path ] ---------------------------------
  active-path = "my-personal-dotfiles";
  dots = path: config.home-manager.users.${username}.lib.file.mkOutOfStoreSymlink "/home/${username}/nixos-config/user/${active-path}/${path}";
in {
  # --- [ Feature Implementation ] ---------------------------------
  config = lib.mkIf feature-settings.enable {
    # --- [ System Level Setup ] ---------------------------------
    programs.hyprland.enable = true;
    
    # --- [ Required Packages ] ---------------------------------
    environment.systemPackages = with pkgs; [
      kitty
      waybar
      rofi
      hyprpolkitagent
    ];

    # --- [ Automatic Desktop Launch ] ---------------------------------
    environment.loginShellInit = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
        exec start-hyprland
      fi
    '';

    # --- [ User Level Dotfiles ] ---------------------------------
    home-manager.users.${username} = {
      home.file = {
        ".config/hypr".source = dots "hypr";
      };
    };
  };
}
