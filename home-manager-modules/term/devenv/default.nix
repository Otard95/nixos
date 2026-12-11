{ config, lib, ... }:
let
  cfg = config.modules.term.devenv;
  enable = cfg.enable;
in {
  options.modules.term.devenv.enable =
    lib.mkEnableOption "devenv";

  config = lib.mkIf enable {

    programs.devenv = {
      enable = true;
      enableBashIntegration = false;
    };
    # home.packages = [ pkgs.devenv ];

    # programs.bash.bashrcExtra = ''
    #   source ${./auto-activate-bash.sh}
    # '';

  };
}
