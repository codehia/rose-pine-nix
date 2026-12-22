{
  inputs,
  config,
  lib,
  ...
}:
let
  palette = config.rose-pine.palette.${config.rose-pine.lazygit.variant};
in
theme: {
  # The theme's selection bar is the same color as staged file names.
  programs.lazygit.settings.gui.theme.selectedLineBgColor = lib.mkDefault [ palette.overlay ];

  home.sessionVariables.LG_CONFIG_FILE = lib.concatStringsSep "," (
    [ "${inputs.lazygit}/themes/${theme}.yml" ]
    # Home Manager writes this only when settings are set; lazygit fails if it is missing.
    ++ lib.optional (config.programs.lazygit.settings != { }) "${config.xdg.configHome}/lazygit/config.yml"
  );
}
