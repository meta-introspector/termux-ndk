{
  pkgs
}:

{
  packages.default = pkgs.gcc;
  devShells.default = pkgs.mkShell {
    packages = [ pkgs.gcc ];
  };
}