{ inputs, lib, ... }:
theme:
let
  name = {
    rose-pine = "Rosé Pine";
    rose-pine-moon = "Rosé Pine Moon";
    rose-pine-dawn = "Rosé Pine Dawn";
  }.${theme};
in
{
  xdg.configFile = {
    "fish/themes/${name}.theme".source = "${inputs.fish}/themes/${name}.theme";
    # Always installed; the script itself checks for the pure prompt.
    "fish/conf.d/rose-pine-pure.fish".source = "${inputs.fish}/conf.d/rose-pine-pure.fish";
  };
  # First, so a theme the user sets later wins.
  programs.fish.interactiveShellInit = lib.mkBefore ''fish_config theme choose "${name}"'';
}
