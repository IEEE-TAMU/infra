{
  pkgs ? import <nixpkgs> { },
}:
pkgs.mkShellNoCC {
  nativeBuildInputs = [
    pkgs.opentofu
    pkgs.jq
    pkgs.curl
    pkgs.cf-terraforming
  ];
}
