{ inputs, lib, ... }:
theme: {
  # First, so a theme the user sets wins.
  programs.kitty.extraConfig = lib.mkBefore "include ${inputs.kitty}/dist/${theme}.conf";
}
