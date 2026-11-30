# ❄️ dots

NixOS configuration for hosts of the local homelab, desktop and other devices.

## Deployment

You deploy the configuration using the following command:

`nix run .#deploy-rs -- .#host`

## Configuration

Custom modules are placed in `/modules` directory. The settings are defined under `config.dots.*`. Example:

```nix
{
    config.dots.system.virtualisation.lxc.enable = true; # enables LXC virtualisation support
}
```
