{
  pkgs
}:

{
  packages.default = pkgs.androidsdk; # Changed from pkgs.android-ndk
  devShells.default = pkgs.mkShell {
    packages = [ pkgs.androidsdk ]; # Changed from pkgs.android-ndk
  };
}
