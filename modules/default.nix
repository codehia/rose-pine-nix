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
    palette = lib.mkOption {
      type = lib.types.attrsOf (lib.types.attrsOf lib.types.str);
      readOnly = true;
      default = lib.mapAttrs (
        _variant: colors:
        lib.listToAttrs (map (color: lib.nameValuePair color.role "#${color.hex}") colors)
      ) (lib.importJSON "${inputs.palette}/palette.json");
      description = "Official Rosé Pine colors by variant, for example `palette.moon.overlay`.";
    };
  };
}
