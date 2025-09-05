{ pkgs, ... }:

pkgs.stdenv.mkDerivation rec {
  name = "wp-social-preview";
  version = "1.0.2";
  src = pkgs.fetchzip {
    url = "https://downloads.wordpress.org/plugin/${name}.${version}.zip";
    hash = "sha256-WZc8i6z/6kfQv1uy7AC5BBG8g4PMwJpNXvcjLtvAzoQ=";
  };
  installPhase = "mkdir -p $out; cp -R * $out/";
}
