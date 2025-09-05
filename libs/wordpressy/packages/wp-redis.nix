{ pkgs, ... }:

pkgs.stdenv.mkDerivation rec {
  name = "redis-cache";
  version = "2.6.5";
  src = pkgs.fetchzip {
    url = "https://downloads.wordpress.org/plugin/${name}.${version}.zip";
    hash = "sha256-FhIeCkbUqhdHtUQS+4kPkPfYtJJKzcSmbk1tko6sv+o=";
  };
  installPhase = "mkdir -p $out; cp -R * $out/";
}
