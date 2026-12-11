{ config, lib, ... }:
let
  cfg = config.modules.term.direnv;
  enable = cfg.enable;
in {

  options.modules.term.direnv.enable = lib.mkEnableOption "direnv";

  config = lib.mkIf enable {
    programs.direnv = {
      enable = true;
    };
  };

}
