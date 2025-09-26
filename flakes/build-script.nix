{
  pkgs
}:

{
  devShells.default = pkgs.mkShell {
    packages = with pkgs; [
      bash
      direnv # Add direnv here
    ];
    shellHook = ''
      echo "Entering build script shell..."
      ./build.sh
    '';
  };
}
