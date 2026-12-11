{ sources, ... }:
{
  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "24.05";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  home.username = "otard";
  home.homeDirectory = "/home/otard";

  modules = {
    desktopEnvironment = {
      enable = true;
      app-launcher.launcher = "vicinae";
      background-image = {
        horizontal = sources.images.background.catppuccin.koi;
      };
      splash-image = sources.images.splash.black-hole;
      power-menu.rofi.splash-image.scale = "width";
      notifications.provider = "quickshell";
      quickshell.enable = true;
    };
    packages = {
      voxtype.enable = false;
      sonora.enable = true;
    };
    term = {
      defaultTerminal = "ghostty";
      atuin.enable = true;
      aven.enable = true;
      workmux.enable = true;
      worktrunk.enable = true;
      kitty.enable = true;
      devenv.enable = true;
      gh.enable = true;
      gh-dash.enable = true;
      tuicr.enable = true;
      git = {
        user = {
          name = "Stian Myklebostad";
          email = "stian.myklebostad@mittanbud.no";
        };
        signingKey = "B2D64340F9493B0A";
      };
      pi-coding-agent.enable = true;
      pass.enable = true;
      scripts.enable = true;
      ssh.identity-preset = "work";
      k9s.enable = true;
      zsh.enable = true;
    };
    nixvim = {
      enable = true;
      defaultTerminal = "ghostty";
      plugins.preset = "all";
    };
  };

  # home.packages = with pkgs; [ ];
}
