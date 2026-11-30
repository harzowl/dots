{
  config,
  lib,
  modulesPath,
  ...
}:
let
  cfg = config.dots.system.lxc;
in
{
  imports = [ (modulesPath + "/virtualisation/proxmox-lxc.nix") ];

  options.dots.system.lxc.enable = lib.mkEnableOption "support for LXC virtualisation";

  config = lib.mkIf cfg.enable {
    proxmoxLXC = {
      enable = true;

      # Let NixOS manage the network configuration
      manageNetwork = lib.mkForce true;
    };

    # Disabling the Nix sandbox is required inside LXC
    nix.settings.sandbox = lib.mkForce false;
  };
}
