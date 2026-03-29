{ configuration, library, packages, ... }:

{
  # --- [ Feature Toggle Options ] ---------------------------------
  options.manage-dots = with library; {
    desktop.hyprland.enable = mkEnableOption "Hyprland Desktop Environment";
    audio.pipewire.enable = mkEnableOption "Pipewire Audio System";
    appearance.fonts.enable = mkEnableOption "System Fonts";
    software.essentials.enable = mkEnableOption "Essential Software";
  };

  # --- [ Feature Logic Imports ] ---------------------------------
  imports = [
    ./desktop/hyprland-setup.nix
    ./audio/pipewire-setup.nix
    ./appearance/font-setup.nix
    ./software/essential-setup.nix
  ];
}
