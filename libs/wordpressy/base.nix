siteName: hostName: { config, pkgs, lib, ... }:

let
  wp-redis-cache = import ./packages/wp-redis.nix (pkgs);
  wp-social-preview = import ./packages/social-preview.nix (pkgs); 
in
{
  imports = [
    ../proxmox-defaults.nix
    ./module.nix
    ./wp-fail2ban.nix 
  ];

  networking.hostName = lib.mkForce "${hostName}";
  networking.firewall.allowedTCPPorts = [ 8080 ];
  services.wordpressy.sites."${siteName}" = {
    settings = {
      FORCE_SSL_ADMIN = true;
    };
    extraConfig = ''
      $_SERVER['HTTPS']='on';
      define('FS_METHOD', 'direct');
    '';
    plugins = {
      inherit wp-redis-cache;
      #inherit wp-social-preview;
      inherit (pkgs.wordpressPackages.plugins) 
        webp-express
        wp-statistics
        wp-fail2ban
        simple-login-captcha
        disable-xml-rpc
        antispam-bee
        wordpress-seo
        breeze;
    };
    themes = {
      inherit (pkgs.wordpressPackages.themes)
        twentytwentyfive
        twentytwentyfour;
    };
  };

  services.phpfpm.pools."wordpress-${siteName}" = {
    phpOptions = ''
      upload_max_filesize=128M
      post_max_size=128M
    '';
    phpPackage = pkgs.php84.withExtensions ({ enabled, all }: enabled ++ (with all; [
      imagick
      redis
    ]));
  }; 

  services.redis.servers.default = {
    enable = true;
    port = 6379;
  };

  services.anubis.instances.default.settings = {
    TARGET = "http://localhost:80";
    BIND = "[::]:8080";
    BIND_NETWORK = "tcp";
  };
}
