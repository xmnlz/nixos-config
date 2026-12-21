{
  pkgs,
  inputs,
  ...
}: {
  home.packages = [
    inputs.hex.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
