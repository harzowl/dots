# Basic configuration for the host.
{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.dots.sys.host;
in
{
  options.dots.sys.host.type = mkOption {
    type = types.enum [
      "metal"
      "lxc"
      "do"
    ];
    description = ''
      Type of host. Must be explicitly set.

      Available types are:
      - metal - real hardware, no virtualisation
      - lxc - Proxmox VE LXC
      - do - DigitalOcean VPS
    '';
  };

  config = mkIf config.dots.enable {
    dots.sys.virt.pve-lxc.enable = cfg.type == "lxc";
  };
}
