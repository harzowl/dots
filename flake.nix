{
  description = "NixOS configuration for hosts of the local homelab, desktop and other devices.";

  inputs = {
    # Stable Nix packages
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    # Multi-host deployment system
    deploy-rs = {
      url = "github:serokell/deploy-rs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      deploy-rs,
    }:
    let
      inherit (nixpkgs) lib;
      system = "x86_64-linux";

      domain = "ovowl.cc";
    in
    {
      nixosConfigurations.boone = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs.mkDot = import ./lib/mkDot.nix;

        modules = [
          ./modules/sys
          ./hosts/boone
        ];
      };

      deploy.nodes.boone = {
        hostname = "boone.${domain}";

        profiles.system = {
          user = "root";
          sshUser = "root";
          path = deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.boone;
        };
      };

      # Required to deploy configurations
      packages.${system}.deploy-rs = deploy-rs.packages.${system}.deploy-rs;

      # Configuration formatter
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt;

      # Good to have
      checks = builtins.mapAttrs (system: deployLib: deployLib.deployChecks self.deploy) deploy-rs.lib;
    };
}
