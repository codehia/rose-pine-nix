{
  inputs,
  config,
  lib,
  ...
}:
theme: {
  programs = {
    git.includes = [ { path = "${inputs.delta}/dist/rose-pine.gitconfig"; } ];
    delta.options.features = lib.mkDefault theme;
  };
  warnings = lib.optional (
    !(config.programs.git.enable && config.programs.delta.enableGitIntegration)
  ) "rose-pine: the delta theme needs programs.git.enable and programs.delta.enableGitIntegration.";
}
