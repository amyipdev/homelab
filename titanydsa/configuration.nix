{ config, pkgs, lib, ... }:

let
  siteName = "titanydsa.org";
  hostName = "titanydsa"; 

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
