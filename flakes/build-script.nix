{
  description = "A Nix flake for running the build script";

  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs?ref=feature/CRQ-016-nixify";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          bash
          direnv # Add direnv here
        ];
        shellHook = ''
          echo "Entering build script shell..."
          ./build.sh
        '';
      };
    };
}