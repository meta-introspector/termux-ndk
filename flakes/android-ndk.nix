{
  description = "A Nix flake providing the Android NDK";

  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs?ref=feature/CRQ-016-nixify";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.android-ndk;
      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.android-ndk ];
      };
    };
}
