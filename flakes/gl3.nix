{
  pkgs, androidPkgs, cmakePkgs, gccPkgs
}:

{
  devShells.default = pkgs.mkShell {
    packages = [
      androidPkgs
      cmakePkgs
      gccPkgs
    ];
  };

  packages.default = pkgs.stdenv.mkDerivation {
    pname = "gl3-example";
    version = "0.1.0";

    src = pkgs.lib.cleanSource ../build-app/GL3/app/src/main/cpp;

    nativeBuildInputs = [ cmakePkgs ];
    buildInputs = [ androidPkgs gccPkgs ];

    configurePhase = ''
      mkdir -p build
      cd build
      cmake .. \
        -DCMAKE_TOOLCHAIN_FILE=${androidPkgs}/share/android-ndk/build/cmake/android.toolchain.cmake \
        -DANDROID_ABI=arm64-v8a \
        -DANDROID_NATIVE_API_LEVEL=21 \
        -DANDROID_PLATFORM=android-21
    '';

    buildPhase = ''
      cd build
      cmake --build .
    '';

    installPhase = ''
      mkdir -p $out/lib
      cp build/libgles3.so $out/lib/
    '';
  };
}
