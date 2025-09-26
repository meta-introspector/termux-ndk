{
  description = "A Nix flake for the GL2 example/library";

  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs?ref=feature/CRQ-016-nixify";
    android-ndk-flake.url = "./android-ndk.nix";
    cmake-flake.url = "./cmake.nix";
    gcc-flake.url = "./gcc.nix";
  };

  outputs = { self, nixpkgs, android-ndk-flake, cmake-flake, gcc-flake }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      androidPkgs = android-ndk-flake.packages.${system}.default;
      cmakePkgs = cmake-flake.packages.${system}.default;
      gccPkgs = gcc-flake.packages.${system}.default;
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          androidPkgs
          cmakePkgs
          gccPkgs
        ];
        # You might want to add specific environment variables for Android NDK here
        # For example:
        # ANDROID_NDK_HOME = "${androidPkgs}/share/android-ndk";
      };

      packages.${system}.default = pkgs.stdenv.mkDerivation {
        pname = "gl2-example";
        version = "0.1.0";

        src = pkgs.lib.cleanSource ../build-app/GL2/app/src/main/cpp; # Point to the GL2 source directory

        nativeBuildInputs = [ cmakePkgs ];
        buildInputs = [ androidPkgs gccPkgs ]; # Assuming gcc is needed for linking

        # Configure phase for CMake
        configurePhase = ''
          mkdir -p build
          cd build
          cmake .. \
            -DCMAKE_TOOLCHAIN_FILE=${androidPkgs}/share/android-ndk/build/cmake/android.toolchain.cmake \
            -DANDROID_ABI=arm64-v8a \
            -DANDROID_NATIVE_API_LEVEL=21 \
            -DANDROID_PLATFORM=android-21 \
            -DANDROID_STL=c++_static # Added this argument
        '';

        # Build phase for CMake
        buildPhase = ''
          cd build
          cmake --build .
        '';

        # Install phase (optional, depending on what you want to do with the built library)
        installPhase = ''
          mkdir -p $out/lib
          cp build/libgl2.so $out/lib/
        '';
      };
    };
}