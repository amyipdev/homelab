{ pkgs, ... }:

pkgs.stdenv.mkDerivation rec {
  name = "rufous";
  version = "1.0.41";
  src = pkgs.fetchzip {
    url = "https://downloads.wordpress.org/theme/${name}.${version}.zip";
    hash = "sha256-fj0z0clA2wB3OMW/EEAPXCF2ERElyW4czdD3fPMK+6M=";
  };
  installPhase = "mkdir -p $out; cp -R * $out/";
}
