{
  inputs,
  config,
  lib,
  ...
}:
theme: {
  home.sessionVariables.LG_CONFIG_FILE = lib.concatStringsSep "," (
    [ "${inputs.lazygit}/themes/${theme}.yml" ]
    # Home Manager writes this only when settings are set; lazygit fails if it is missing.
    ++ lib.optional (config.programs.lazygit.settings != { }) "${config.xdg.configHome}/lazygit/config.yml"
  );
}
