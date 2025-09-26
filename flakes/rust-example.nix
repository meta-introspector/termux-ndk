{
  description = "A Nix flake for the Rust example";

  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs?ref=feature/CRQ-016-nixify";
    android-ndk-flake.url = "flake:./android-ndk.nix"; # Rust for Android still needs NDK for linking
  };

  outputs = { self, nixpkgs, android-ndk-flake }: 
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      androidPkgs = android-ndk-flake.packages.${system}.default;
      androidTarget = "aarch64-linux-android"; # Example target
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          rustc
          cargo
          androidPkgs # For Android Rust development
        ];
        shellHook = ''
          export RUST_TARGET=${androidTarget}
          export CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER=${androidPkgs}/bin/aarch64-linux-android-clang
          # You might need to set up other environment variables for Rust Android toolchain
        '';
      };

      packages.${system}.default = pkgs.rustPlatform.buildRustPackage {
        pname = "rust-example";
        version = "0.1.0";

        src = pkgs.lib.cleanSource ../build-app/rust-example/rust; # Point to the Rust source directory

        cargoLock = {
          lockFile = ../build-app/rust-example/rust/Cargo.lock;
        };

        buildInputs = [ androidPkgs ];

        # For cross-compilation to Android
        RUST_TARGET = androidTarget;
        CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER = "${androidPkgs}/bin/aarch64-linux-android-clang";
      };
    };
}