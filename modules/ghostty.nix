{ inputs, lib, ... }:
theme: {
  programs.ghostty.settings.theme = lib.mkDefault "${inputs.ghostty}/dist/${theme}";
}
