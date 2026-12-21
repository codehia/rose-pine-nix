{ inputs, lib, ... }:
theme: {
  programs.yazi = {
    flavors.${theme} = "${inputs.yazi}/flavors/${theme}.yazi";
    theme.flavor = {
      dark = lib.mkDefault theme;
      light = lib.mkDefault theme;
    };
  };
}
