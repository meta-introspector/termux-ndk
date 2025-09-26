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
    pname = "gl2-example";
    version = "0.1.0";

    src = pkgs.lib.cleanSource ../build-app/GL2/app/src/main/cpp;

    nativeBuildInputs = [ cmakePkgs ];
    buildInputs = [ androidPkgs gccPkgs ];

    configurePhase = ''
      mkdir -p build
      cd build
      cmake .. \
        -DCMAKE_TOOLCHAIN_FILE=${androidPkgs}/share/android-ndk/build/cmake/android.toolchain.cmake \
        -DANDROID_ABI=arm64-v8a \
        -DANDROID_NATIVE_API_LEVEL=21 \
        -DANDROID_PLATFORM=android-21 \
        -DANDROID_STL=c++_static
    '';

    buildPhase = ''
      cd build
      cmake --build .
    '';

    installPhase = ''
      mkdir -p $out/lib
      cp build/libgl2.so $out/lib/
    '';
  };
}