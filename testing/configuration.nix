{ config, modulesPath, pkgs, lib, ... }:
{
  imports = [ (modulesPath + "/virtualisation/proxmox-lxc.nix") ];
  proxmoxLXC = {
    manageNetwork = false;
    privileged = false;
  };
  services.openssh = {
    enable = true;
    #openFirewall = true;
    settings = {
      PermitRootLogin = "yes";
      PasswordAuthentication = false;
    };
  };
  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJHdrALH2wGcvwOCKGwZobNs387aHt2JWvn2tHNjBIo2 amy@clairo"
  ];
  environment.systemPackages = with pkgs; [
    lolcat
    blahaj
  ];
  services.getty.autologinUser = "root";
  system.stateVersion = "25.05";
}
