{ config, pkgs, lib, ... }:

{
  imports = [
    ../libs/proxmox-defaults.nix
    (import ../libs/nixos-mail.nix)
  ];

  mailserver = {
    enable = true;
    stateVersion = 3;
    fqdn = "mail.amyip.net";
    domains = [ "amyip.net" ];
    certificateScheme = "acme-nginx";
    loginAccounts = {
      "amy@amyip.net" = {
        hashedPasswordFile = "/etc/mailpasswords/amy.amyip.net";
        aliases = [
          "admin@amyip.net"
          "admin.internal@amyip.net"
        ];
      };
    };
    dmarcReporting.enable = true;
  };
  security.acme.acceptTerms = true;
  security.acme.defaults.email = "admin@amyip.net";

  services.roundcube = {
    enable = true;
    hostName = "mail.amyip.net";
    extraConfig = ''
      $config['smtp_host'] = "tls://mail.amyip.net";
    '';
  };
  services.nginx.virtualHosts."mail.amyip.net".forceSSL = lib.mkForce false;

  networking.firewall.allowedTCPPorts = [ 8080 ];
  services.anubis.instances.default.settings = {
    TARGET = "http://localhost:80";
    BIND = "[::]:8080";
    BIND_NETWORK = "tcp";
  };

  environment.etc = {
    "mailpasswords/amy.amyip.net".source = ../secrets/mailpasswords/amy.amyip.net;
    "ddclient.key".source = ../secrets/amyip-cf-dns.key;
  };

  services.ddclient = {
    enable = true;
    protocol = "cloudflare";
    zone = "amyip.net";
    domains = [ "mailsend.amyip.net" ];
    passwordFile = "/etc/ddclient.key";
    usev4 = "webv4";
    usev6 = "disabled";
  };

  networking.extraHosts = ''
    127.0.0.3 mail.amyip.net
  '';
}
