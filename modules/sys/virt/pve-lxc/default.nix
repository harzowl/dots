{
  mkDot,
  modulesPath,
  lib,
  ...
}:
mkDot {
  description = "the Proxmox VE LXC module";
  path = "sys.virt.pve-lxc";

  imports = [ (modulesPath + "/virtualisation/proxmox-lxc.nix") ];

  opts = { lib, ... }: with lib;
    {
      manageNetwork = mkEnableOption "managing network interfaces through nix options";
      manageHostName = mkEnableOption "hostname management through nix options";
      privileged = mkEnableOption "privileged mounts";
      useSandbox = mkEnableOption "let Nix perform builds in a sandboxed environment";
    };

  default = { cfg, ... }: with lib;
    {
      proxmoxLXC = {
        enable = mkForce true;

        manageHostName = cfg.manageHostName;
        manageNetwork = cfg.manageNetwork;
        privileged = cfg.privileged;
      };

      nix.settings.sandbox = cfg.useSandbox;
    };
}
