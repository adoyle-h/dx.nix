inputs @ {
  nixpkgs,
  flake-parts,
  home-manager,
  ...
}: userConfig: let
  hostname = builtins.getEnv "HOSTNAME";
  moduleDirs = import ./load-modules.nix {inherit userConfig hostname;};
  mkHost = import ./mk-host.nix;
in
  flake-parts.lib.mkFlake {
    # dx.nix.inputs combines userConfig.inputs from user passed flake inputs
    inputs = inputs // userConfig.inputs;
  } {
    # the systems are used for perSystem
    systems = [
      "x86_64-darwin"
      "aarch64-darwin"
      "x86_64-linux"
      "aarch64-linux"
    ];

    imports = [
      flake-parts.flakeModules.modules
      home-manager.flakeModules.home-manager
      ({config, ...}: mkHost {inherit hostname userConfig config inputs;})
      (inputs.import-tree moduleDirs)
    ];
  }
