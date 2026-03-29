{ configuration, library, packages, ... }:

{
  # --- [ Graphical Application Selection ] ---------------------------------
  home.packages = with packages; [
    brave
    gemini-cli
  ];
}
