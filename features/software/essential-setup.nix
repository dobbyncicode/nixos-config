{ configuration, library, packages, ... }:

let
  # --- [ Feature Toggle Check ] ---------------------------------
  feature-settings = configuration.manage-dots.software.essentials;
in {
  # --- [ Feature Implementation ] ---------------------------------
  config = library.mkIf feature-settings.enable {
    # --- [ Shell Configuration ] ---------------------------------
    programs.fish.enable = true;

    # --- [ Core Utility Packages ] ---------------------------------
    environment.systemPackages = with packages; [
      wget
      curl
      git
      zip
      unzip
      tree
      ripgrep
      fzf
      fd
      eza
      neovim
      pavucontrol
      mpv
    ];
  };
}
