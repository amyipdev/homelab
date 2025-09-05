{ config, modulesPath, pkgs, lib, ... }:

{
  imports = [
    (modulesPath + "/virtualisation/proxmox-lxc.nix")
  ];
  proxmoxLXC = {
    manageHostName = true;
    manageNetwork = false;
    privileged = false;
  };
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "yes";
      PasswordAuthentication = false;
    };
  };
  services.fail2ban = {
    enable = true;
    bantime = "24h";
  };
  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJHdrALH2wGcvwOCKGwZobNs387aHt2JWvn2tHNjBIo2 amy@clairo"
  ];
  services.getty.autologinUser = "root";
  system.stateVersion = "25.05";
}
