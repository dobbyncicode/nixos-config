{ configuration, library, packages, ... }:

let
  # --- [ Feature Toggle Check ] ---------------------------------
  feature-settings = configuration.manage-dots.audio.pipewire;
in {
  # --- [ Feature Implementation ] ---------------------------------
  config = library.mkIf feature-settings.enable {
    # --- [ Audio Engine Setup ] ---------------------------------
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      jack.enable = true;
    };

    # --- [ Performance Tuning ] ---------------------------------
    security.rtkit.enable = true;
  };
}
