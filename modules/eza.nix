{ inputs, lib, ... }:
theme: {
  xdg.configFile."eza/theme.yml".source = lib.mkDefault "${inputs.eza}/dist/${theme}.yml";
}
