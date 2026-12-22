inputs: name:
{
  config,
  lib,
  options,
  pkgs,
  ...
}:
let
  cfg = config.rose-pine.${name};
  theme = if cfg.variant == "main" then "rose-pine" else "rose-pine-${cfg.variant}";
  # An app file may declare its own options under rose-pine.<name>.
  app = import ./${name}.nix { inherit inputs config lib pkgs; } theme;
in
{
  options.rose-pine.${name} = lib.mergeAttrs (app.options or { }) {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = config.rose-pine.enable;
      defaultText = lib.literalExpression "config.rose-pine.enable";
      description = "Whether to enable Rosé Pine for ${name}.";
    };
    variant = lib.mkOption {
      type = lib.types.enum [ "main" "moon" "dawn" ];
      default = config.rose-pine.variant;
      defaultText = lib.literalExpression "config.rose-pine.variant";
      description = "Rosé Pine variant for ${name}.";
    };
  };

  # Not every app's module ships with Home Manager.
  config = lib.optionalAttrs (options.programs ? ${name}) (
    lib.mkIf (cfg.enable && config.programs.${name}.enable) (
      lib.removeAttrs app [ "options" ]
    )
  );
}
