{ inputs, config, ... }:
theme: {
  # Only installs the theme; pick it once with /theme.
  home.file."${config.programs.claude-code.configDir}/themes/${theme}.json".source =
    "${inputs.claude-code-themes}/themes/${theme}.json";
}
