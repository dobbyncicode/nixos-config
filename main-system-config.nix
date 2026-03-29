{ configuration, library, packages, ... }:

{
  # --- [ System Components ] ---------------------------------
  imports = [
    ./hardware-configuration.nix
    ./system/user-account-setup.nix
    ./system/system-startup-options.nix
    ./system/internet-connection-setup.nix
    ./features/default.nix
  ];

  # --- [ Feature Toggles ] ---------------------------------
  manage-dots = {
    desktop.hyprland.enable = true;
    audio.pipewire.enable = true;
    appearance.fonts.enable = true;
    software.essentials.enable = true;
  };

  # --- [ Nix Store Settings ] ---------------------------------
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
  };

  # --- [ Automatic Cleanup ] ---------------------------------
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 3d";
  };

  # --- [ System Compatibility ] ---------------------------------
  system.stateVersion = "25.05";
}
