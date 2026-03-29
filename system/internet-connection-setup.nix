{ config, lib, pkgs, hostname, ... }:

{
  # --- [ Networking Core ] ---------------------------------
  networking = {
    hostName = hostname;
    networkmanager.enable = true;
    firewall.enable = true;
  };
}
