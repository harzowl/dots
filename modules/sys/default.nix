# System-wide modules
{ lib, ... }:
with lib;
{
  imports = [
    ./host
    ./virt
  ];

  options.dots.enable = mkEnableOption "Dots configuration system";
}
