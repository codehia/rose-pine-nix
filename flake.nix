{
  description = "Passionately Subtle theme for Nix";
  inputs = {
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
  };

  outputs = inputs: {
    homeModules.default = { lib, config, ... }: {
      options.rose-pine = {
        enable = lib.mkEnableOption "Enable Rose Pine Theme";

        fish.enable = lib.mkOption {
          type = lib.types.bool;
          default = config.rose-pine.enable or false;
          defaultText = lib.literalExpression "config.rose-pine.enable";
          description = "Enable Rose Pine for fish shell";
        };
        ghostty.enable = lib.mkOption {
          type = lib.types.bool;
          default = config.rose-pine.enable or false;
          defaultText = lib.literalExpression "config.rose-pine.enable";
          description = "Enable Rose Pine for ghostty";
        };
        kitty.enable = lib.mkOption {
          type = lib.types.bool;
          default = config.rose-pine.enable or false;
          defaultText = lib.literalExpression "config.rose-pine.enable";
          description = "Enable Rose Pine for kitty";
        };
        delta.enable = lib.mkOption {
          type = lib.types.bool;
          default = config.rose-pine.enable or false;
          defaultText = lib.literalExpression "config.rose-pine.enable";
          description = "Enable Rose Pine for delta";
        };
        lazygit.enable = lib.mkOption {
          type = lib.types.bool;
          default = config.rose-pine.enable or false;
          defaultText = lib.literalExpression "config.rose-pine.enable";
          description = "Enable Rose Pine for lazygit";
        };
      };
      config = lib.mkMerge [
        (lib.mkIf (config.rose-pine.fish.enable && config.programs.fish.enable) {
          xdg.configFile."fish/themes/rose-pine.theme".source = "${inputs.fish}/themes/Rosé Pine.theme";
          programs.fish.interactiveShellInit = "fish_config theme choose rose-pine";
        })

        (lib.mkIf (config.rose-pine.ghostty.enable && config.programs.ghostty.enable) {
          programs.ghostty.settings.theme = "Rose Pine";
        })
        (lib.mkIf (config.rose-pine.kitty.enable && config.programs.kitty.enable) {
          programs.kitty.themeFile = "rose-pine";
        })
        (lib.mkIf (config.rose-pine.delta.enable && config.programs.delta.enable) {
          programs.git.includes = [ { path = "${inputs.delta}/dist/rose-pine.gitconfig"; } ];
          programs.delta.options.features = "rose-pine";
          warnings = lib.optional (
            !(config.programs.git.enable && config.programs.delta.enableGitIntegration)
          ) "rose-pine: the delta theme needs programs.git.enable and programs.delta.enableGitIntegration.";
        })
        (lib.mkIf (config.rose-pine.lazygit.enable && config.programs.lazygit.enable) {
          home.sessionVariables.LG_CONFIG_FILE = "${inputs.lazygit}/themes/rose-pine.yml,${config.xdg.configHome}/lazygit/config.yml";
        })
      ];
    };
  };
}
