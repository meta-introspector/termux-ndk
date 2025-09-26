{
  description = "A Nix flake for the base development environment and tool integration";

  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs?ref=feature/CRQ-016-nixify";
    android-ndk-flake.url = "./flakes/android-ndk.nix";
    cmake-flake.url = "./flakes/cmake.nix";
    gcc-flake.url = "./flakes/gcc.nix";
    build-script-flake.url = "./flakes/build-script.nix";
    direnv-flake.url = "./flakes/direnv.nix";
    gl2-flake.url = "./flakes/gl2.nix";
    gl3-flake.url = "./flakes/gl3.nix";
    rust-example-flake.url = "./flakes/rust-example.nix";
    gradle-flake.url = "./flakes/gradle.nix"; # New input
  };

  outputs = { self, nixpkgs, android-ndk-flake, cmake-flake, gcc-flake, build-script-flake, direnv-flake, gl2-flake, gl3-flake, rust-example-flake, gradle-flake, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          direnv-flake.packages.${system}.default
        ] ++ [
          android-ndk-flake.packages.${system}.default
          cmake-flake.packages.${system}.default
          gcc-flake.packages.${system}.default
          gradle-flake.packages.${system}.default # Add gradle to default devShell
        ];
      };

      devShells.${system}.build = build-script-flake.devShells.${system}.default;
      devShells.${system}.gl2 = gl2-flake.devShells.${system}.default;
      devShells.${system}.gl3 = gl3-flake.devShells.${system}.default;
      devShells.${system}.rust-example = rust-example-flake.devShells.${system}.default;

      packages.${system}.android-ndk = android-ndk-flake.packages.${system}.default;
      packages.${system}.cmake = cmake-flake.packages.${system}.default;
      packages.${system}.gcc = gcc-flake.packages.${system}.default;
      packages.${system}.direnv = direnv-flake.packages.${system}.default;
      packages.${system}.gl2 = gl2-flake.packages.${system}.default;
      packages.${system}.gl3 = gl3-flake.packages.${system}.default;
      packages.${system}.rust-example = rust-example-flake.packages.${system}.default;
      packages.${system}.gradle = gradle-flake.packages.${system}.default; # New package
    };
}
