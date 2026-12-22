{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.rose-pine.tmux;
  themeFile = pkgs.writeText "rose-pine.tmux.conf" ''
    set -g @rose_pine_variant "${cfg.variant}"
    ${cfg.settings}
    run-shell ${inputs.tmux}/rose-pine.tmux
    ${cfg.extraConfig}
  '';
in
_theme: {
  options = {
    settings = lib.mkOption {
      type = lib.types.lines;
      default = "";
      example = "set -g @rose_pine_directory 'on'";
      description = "Lines read before the theme loads, such as `@rose_pine_*` options.";
    };
    extraConfig = lib.mkOption {
      type = lib.types.lines;
      default = "";
      example = lib.literalExpression ''"run-shell ''${pkgs.tmuxPlugins.mode-indicator.rtp}"'';
      description = "Lines read after the theme loads: plugins that need it, and overrides.";
    };
  };
  # Last, so the theme reads the user's tmux settings first.
  programs.tmux.extraConfig = lib.mkAfter "source-file ${themeFile}";
}
