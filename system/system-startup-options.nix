{ configuration, library, packages, ... }:

{
  # --- [ Bootloader Configuration ] ---------------------------------
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  # --- [ Kernel Selection ] ---------------------------------
  boot.kernelPackages = packages.linuxPackages_latest;
}
