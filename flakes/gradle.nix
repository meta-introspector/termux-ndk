{
  description = "A Nix flake providing Gradle";

  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs?ref=feature/CRQ-016-nixify";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.gradle;
      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.gradle ];
      };
    };
}
