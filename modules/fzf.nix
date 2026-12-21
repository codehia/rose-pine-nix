{ inputs, pkgs, ... }:
theme: {
  # Upstream only ships shell scripts; run one and save the options it sets.
  home.sessionVariables.FZF_DEFAULT_OPTS_FILE = pkgs.runCommand "${theme}-fzf" { } ''
    source ${inputs.fzf}/dist/${theme}.sh
    echo "$FZF_DEFAULT_OPTS" > $out
  '';
}
