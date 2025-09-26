{
  pkgs
}:

{
  packages.default = pkgs.gradle;
  devShells.default = pkgs.mkShell {
    packages = [ pkgs.gradle ];
  };
}