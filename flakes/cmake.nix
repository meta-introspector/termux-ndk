{
  pkgs
}:

{
  packages.default = pkgs.cmake;
  devShells.default = pkgs.mkShell {
    packages = [ pkgs.cmake ];
  };
}