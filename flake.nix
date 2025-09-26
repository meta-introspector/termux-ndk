{
  description = "A Nix flake for the base development environment and tool integration";

  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs?ref=feature/CRQ-016-nixify";
  };

  outputs = { self, nixpkgs }:
    let
      system = "aarch64-linux"; # Explicitly define the system based on the error message
      pkgs = nixpkgs.legacyPackages.${system};

      # Import modules
      android-ndk-module = import ./flakes/android-ndk.nix { inherit pkgs; };
      cmake-module = import ./flakes/cmake.nix { inherit pkgs; };
      gcc-module = import ./flakes/gcc.nix { inherit pkgs; };
      direnv-module = import ./flakes/direnv.nix { inherit pkgs; };
      gradle-module = import ./flakes/gradle.nix { inherit pkgs; };
      build-script-module = import ./flakes/build-script.nix { inherit pkgs; };

      # Pass dependencies to library modules
      gl2-module = import ./flakes/gl2.nix {
        inherit pkgs;
        androidPkgs = android-ndk-module.packages.default;
        cmakePkgs = cmake-module.packages.default;
        gccPkgs = gcc-module.packages.default;
      };
      gl3-module = import ./flakes/gl3.nix {
        inherit pkgs;
        androidPkgs = android-ndk-module.packages.default;
        cmakePkgs = cmake-module.packages.default;
        gccPkgs = gcc-module.packages.default;
      };
      rust-example-module = import ./flakes/rust-example.nix {
        inherit pkgs;
        androidPkgs = android-ndk-module.packages.default;
      };

    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          direnv-module.packages.default
          android-ndk-module.packages.default
          cmake-module.packages.default
          gcc-module.packages.default
          gradle-module.packages.default
        ];
      };

      devShells.${system}.build = build-script-module.devShells.default;
      devShells.${system}.gl2 = gl2-module.devShells.default;
      devShells.${system}.gl3 = gl3-module.devShells.default;
      devShells.${system}.rust-example = rust-example-module.devShells.default;

      packages.${system} = { # Define the set once
        android-ndk = android-ndk-module.packages.default;
        cmake = cmake-module.packages.default;
        gcc = gcc-module.packages.default;
        direnv = direnv-module.packages.default;
        gradle = gradle-module.packages.default;
        gl2 = gl2-module.packages.default;
        gl3 = gl3-module.packages.default;
        rust-example = rust-example-module.packages.default;
      };
    };
}