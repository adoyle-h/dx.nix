{
  nixos = {
    # The `backend` valid values: `nixos`, `darwin`, `system-manager`.
    backend = "nixos";
    system = "aarch64-linux";
    # The features must be the filename listed in moduleDirs
    features = [
      "nix"
      "linux"
      "cli"
    ];
  };
}
