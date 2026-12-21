{ inputs, config, lib, pkgs, ... }:
theme: {
  # First, so plugins that build on the theme load after it.
  programs.tmux.plugins = lib.mkBefore [
    {
      plugin = pkgs.tmuxPlugins.rose-pine.overrideAttrs { src = inputs.tmux; };
      extraConfig = ''
        set -g @rose_pine_variant "${config.rose-pine.tmux.variant}"
        ${config.rose-pine.tmux.extraConfig}
      '';
    }
  ];
}
