inputs:
{ lib, ... }:
let
  mkApp = import ./lib.nix inputs;
in
{
  imports = map mkApp [
    "bat"
    "btop"
    "claude-code"
    "dank-material-shell"
    "delta"
    "eza"
    "fish"
    "fzf"
    "ghostty"
    "kitty"
    "lazygit"
    "tmux"
    "yazi"
  ];

  options.rose-pine = {
    enable = lib.mkEnableOption "the Rosé Pine theme";
    variant = lib.mkOption {
      type = lib.types.enum [ "main" "moon" "dawn" ];
      default = "main";
      description = "Rosé Pine variant.";
    };
    tmux.extraConfig = lib.mkOption {
      type = lib.types.lines;
      default = "";
      example = "set -g @rose_pine_directory on";
      description = "Settings for the Rosé Pine tmux plugin, set before it loads.";
    };
  };
}
