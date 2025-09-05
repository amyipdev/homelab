{ config, pkgs, lib, ... }:

let
  siteName = "ydsauci.org";
  hostName = "ydsauci"; 

  rufous = import ../libs/wordpressy/packages/rufous.nix (pkgs);
in
{
  imports = [
    ((import ../libs/wordpressy/base.nix) siteName hostName)
  ];
  services.wordpressy.sites."${siteName}" = {
    themes = {
      inherit rufous;
    };
  };
}
