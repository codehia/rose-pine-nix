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
      };
      config = lib.mkIf (config.rose-pine.fish.enable && config.programs.fish.enable) {
        xdg.configFile."fish/themes/rose-pine.theme".source = "${inputs.fish}/themes/Rosé Pine.theme";
        programs.fish.interactiveShellInit = "fish_config theme choose rose-pine";
      };
    };
  };
}
