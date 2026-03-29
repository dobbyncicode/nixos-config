{ config, lib, pkgs, ... }:

{
  # --- [ Bootloader Configuration ] ---------------------------------
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  # --- [ Kernel Selection ] ---------------------------------
  boot.kernelPackages = pkgs.linuxPackages_latest;
}
