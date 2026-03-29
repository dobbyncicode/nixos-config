{ configuration, library, packages, ... }:

let
  # --- [ Feature Toggle Check ] ---------------------------------
  feature-settings = configuration.manage-dots.appearance.fonts;
in {
  # --- [ Feature Implementation ] ---------------------------------
  config = library.mkIf feature-settings.enable {
    # --- [ Essential Font Selection ] ---------------------------------
    fonts.packages = with packages; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only
      noto-fonts
      noto-fonts-emoji
      noto-fonts-cjk-sans
    ];
  };
}
