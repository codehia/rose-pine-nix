{
  description = "Passionately Subtle theme for Nix";
  inputs = {
    palette = {
      url = "github:rose-pine/palette";
      flake = false;
    };
    fish = {
      url = "github:rose-pine/fish";
      flake = false;
    };
    delta = {
      url = "github:rose-pine/delta";
      flake = false;
    };
    lazygit = {
      url = "github:rose-pine/lazygit";
      flake = false;
    };
    ghostty = {
      url = "github:rose-pine/ghostty";
      flake = false;
    };
    kitty = {
      url = "github:rose-pine/kitty";
      flake = false;
    };
    fzf = {
      url = "github:rose-pine/fzf";
      flake = false;
    };
    bat = {
      url = "github:rose-pine/tm-theme";
      flake = false;
    };
    btop = {
      url = "github:rose-pine/btop";
      flake = false;
    };
    eza = {
      url = "github:rose-pine/eza";
      flake = false;
    };
    yazi = {
      url = "github:rose-pine/yazi";
      flake = false;
    };
    claude-code-themes = {
      url = "github:bobalki/claude-code-themes";
      flake = false;
    };
    tmux = {
      url = "github:rose-pine/tmux";
      flake = false;
    };
    dank-material-shell = {
      url = "github:duxlabs-dev/dux-plugin-registry";
      flake = false;
    };
  };

  outputs = inputs: {
    homeModules.default = import ./modules inputs;
  };
}
