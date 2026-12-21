{ inputs, lib, ... }:
theme: {
  xdg.configFile."btop/themes/${theme}.theme".source = "${inputs.btop}/${theme}.theme";
  programs.btop.settings.color_theme = lib.mkDefault theme;
}
