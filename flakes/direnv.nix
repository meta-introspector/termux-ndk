{
  pkgs
}:

{
  packages.default = pkgs.direnv;
  devShells.default = pkgs.mkShell {
    packages = [ pkgs.direnv ];
  };
}