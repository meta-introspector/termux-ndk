{
  pkgs
}:

{
  packages.default = pkgs.android-ndk;
  devShells.default = pkgs.mkShell {
    packages = [ pkgs.android-ndk ];
  };
}