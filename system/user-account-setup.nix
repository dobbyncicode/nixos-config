{ configuration, library, packages, username, ... }:

{
  # --- [ User Regional Settings ] ---------------------------------
  time.timeZone = "Asia/Manila";
  i18n.defaultLocale = "en_PH.UTF-8";
  services.getty.autologinUser = username;

  # --- [ User Account Privileges ] ---------------------------------
  users.users.${username} = {
    isNormalUser = true;
    shell = packages.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
  };
}
