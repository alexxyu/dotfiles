{ config, lib, ... }:

{
  options.apps.vorssaint.enable = lib.mkEnableOption "Vorssaint settings";

  config = lib.mkIf config.apps.vorssaint.enable {
    # Vorssaint reads this on launch. Its explicit Save writes a full backup
    # through the link, so review the diff for snippets and device IDs.
    xdg.configFile."vorssaint/settings.plist".source = config.lib.file.mkOutOfStoreSymlink (
      config.home.homeDirectory + "/.dotfiles/home/apps/vorssaint/settings.plist"
    );
  };
}
