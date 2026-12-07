{ config, pkgs, lib, ... }:

let
  cfg = config.tesujimath.sf-mono-font;
  inherit (lib) mkEnableOption mkIf;
in
{
  options.tesujimath.sf-mono-font = {
    enable = mkEnableOption "sf-mono-font";
  };

  config = mkIf cfg.enable {
    fonts.packages = [
      (pkgs.callPackage ./package.nix { })
    ];
  };
}
