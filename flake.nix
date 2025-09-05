{
  description = "Homelab deployment";

  # For accessing `deploy-rs`'s utility Nix functions
  inputs.deploy-rs.url = "github:serokell/deploy-rs";

  outputs = { self, nixpkgs, deploy-rs }:
    let
      defaultSSHOpts = [ "-i" "secrets/id_ed25519_deploy" "-o" "StrictHostKeyChecking=no" ];
      serversList = builtins.fromJSON (builtins.readFile ./deploys.json);
    in {
      nixosConfigurations = builtins.mapAttrs (name: port: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ ./${name}/configuration.nix ]; 
      }) serversList;

      deploy.nodes = builtins.mapAttrs (name: port: {
        hostname = "localhost";
        sshUser = "root";
        sshOpts = [ "-p" "${builtins.toString port}" ] ++ defaultSSHOpts;
        profiles.system = {
          path = deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations."${name}";
        };
      }) serversList;

      # This is highly advised, and will prevent many possible mistakes
      checks = builtins.mapAttrs (system: deployLib: deployLib.deployChecks self.deploy) deploy-rs.lib;
    };
}
