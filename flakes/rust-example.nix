{
  pkgs, androidPkgs
}:

{
  devShells.default = pkgs.mkShell {
    packages = with pkgs; [
      rustc
      cargo
      androidPkgs
    ];
    shellHook = ''
      export RUST_TARGET=aarch64-linux-android
      export CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER=${androidPkgs}/bin/aarch64-linux-android-clang
    '';
  };

  packages.default = pkgs.rustPlatform.buildRustPackage {
    pname = "rust-example";
    version = "0.1.0";

    src = pkgs.lib.cleanSource ../build-app/rust-example/rust;

    cargoLock = {
      lockFile = ../build-app/rust-example/rust/Cargo.lock;
    };

    buildInputs = [ androidPkgs ];

    RUST_TARGET = "aarch64-linux-android";
    CARGO_TARGET_AARCH64_LINUX_ANDROID_LINKER = "${androidPkgs}/bin/aarch64-linux-android-clang";
  };
}
