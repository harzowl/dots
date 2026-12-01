# Function to quickly define a dot module.
{
  # The full path to the dot module, e.g. "sys.virt.pve-lxc"
  path,

  # Description of the dot module
  description,

  # Additional options of the dot module
  opts ? (_: { }),

  # Additional imports required for the dot module
  imports ? [ ],

  # Condition for activating the dot module, by default `cfg.enable && config.dots.enable`
  when ? (cfg: cfg.enable),

  # Default config for the dot module
  default,
}:
{
  imports = [
    (
      {
        config,
        lib,
        ...
      }@args:
      with lib;
      let
        path' = [ "dots" ] ++ (splitString "." path);
        cfg = getAttrFromPath path' config;
      in
      {
        inherit imports;

        options = setAttrByPath path' ({ enable = mkEnableOption description; } // opts args);

        config = lib.mkIf (when cfg && config.dots.enable) (default (args // { inherit cfg; }));
      }
    )
  ];
}
