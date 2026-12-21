{ inputs, lib, ... }:
theme: {
  programs.bat = {
    config.theme = lib.mkDefault theme;
    themes.${theme}.src = "${inputs.bat}/dist/${theme}.tmTheme";
  };
}
