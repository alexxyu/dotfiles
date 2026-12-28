{ lib, ... }:

with lib;
{
  imports = [
    ./firefox.nix
    ./ghostty.nix
    ./vorssaint.nix
    ./vscode.nix
  ];

  options = {
    apps.enable = mkEnableOption "apps";
  };
}
