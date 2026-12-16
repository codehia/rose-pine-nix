{
  description = "Passionately Subtle theme for Nix";
  inputs = {
    fish = {
      url = "github:rose-pine/fish";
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
      ];
    };
  };
}
