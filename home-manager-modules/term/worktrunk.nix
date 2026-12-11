{ config, lib, ... }:
let
  cfg = config.modules.term.worktrunk;
  enable = cfg.enable;
in {
  options.modules.term.worktrunk.enable =
    lib.mkEnableOption "worktrunk";

  config = lib.mkIf enable {
    programs.worktrunk = {
      enable = true;
    };
  };
}
