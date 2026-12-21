{ inputs, config, lib, ... }:
let
  inherit (config.rose-pine.dank-material-shell) variant;
in
theme: {
  # Where DMS's own theme browser installs it; DMS skips symlinked folders.
  xdg.configFile."dms/themes/rosePine" = {
    source = "${inputs.dank-material-shell}/themes/rose-pine";
    recursive = true;
  };
  programs.dank-material-shell.settings = {
    currentThemeCategory = lib.mkDefault "registry";
    currentThemeName = lib.mkDefault "custom";
    customThemeFile = lib.mkDefault "${config.xdg.configHome}/dms/themes/rosePine/theme.json";
    # The theme's own name for main is "rosePine".
    registryThemeVariants.rosePine = lib.mkDefault (if variant == "main" then "rosePine" else variant);
  };
}
