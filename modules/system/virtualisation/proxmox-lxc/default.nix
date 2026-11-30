{
  config,
  lib,
  modulesPath,
  ...
}:
let
  cfg = config.dots.system.virtualisation.proxmox-lxc;
in
{
  imports = [ (modulesPath + "/virtualisation/proxmox-lxc.nix") ];

  options.dots.system.virtualisation.proxmox-lxc = {
    enable = lib.mkEnableOption "the Proxmox VE LXC module";

    manageNetwork = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = ''
        Whether to manage network interfaces through nix options.
        When false, systemd-networkd is enabled to accept network
        configuration from proxmox.
      '';
    };

    manageHostName = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Whether to manage hostname through nix options
        When false, the hostname is picked up from /etc/hostname
        populated by proxmox.
      '';
    };

    privileged = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Whether to enable privileged mounts.
      '';
    };

    useSandbox = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Whether to let Nix perform builds in a sandboxed environment.
        Not recommended for Proxmox VE LXC.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    proxmoxLXC = {
      enable = true;

      manageHostName = cfg.manageHostName;
      manageNetwork = cfg.manageNetwork;
      privileged = cfg.privileged;
    };

    nix.settings.sandbox = cfg.useSandbox;
  };
}
