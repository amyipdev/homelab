{ config, modulesPath, pkgs, lib, ... }:

{
  imports = [ ../libs/proxmox-defaults.nix ];
  
  services.nginx = {
    enable = true;
    virtualHosts = {
      "titanydsa.org" = import ./titanydsa.nix;
      "mail.amyip.net" = import ./mail.nix;
      "default-nginx.amyip.net" = import ./default-server.nix;
      "ydsauci.org" = import ./ydsauci.nix;
    };
    appendHttpConfig = ''
      add_header X-Clacks-Overhead "GNU Terry Pratchett, Marsha P. Johnson, Aaron Swartz, Aaron Bushnell, Lynn Conway, Dennis Ritchie, Technoblade, Casey Purser" always;
    '';
  };

  security.acme = {
    acceptTerms = true;
    defaults.email = "admin@amyip.net";
  };

  environment.etc = {
    "cloudflare-cert.pem".source = ../secrets/cloudflare-cert.pem;
    "cloudflare-creds.pem".source = ../secrets/2848c3db-d557-45d8-9add-c1b1c4484f94.json;
  };

  services.cloudflared = {
    enable = true;
    certificateFile = "/etc/cloudflare-cert.pem";
    tunnels.amyip-nginx = {
      default = "http_status:404";
      credentialsFile = "/etc/cloudflare-creds.pem";
      ingress = {
        "titanydsa.org" = "https://localhost:443";
        "mail.amyip.net" = "http://localhost:80";
        "default-nginx.amyip.net" = "https://localhost:443";
        "ydsauci.org" = "https://localhost:443";
      };
    };
  };
}
