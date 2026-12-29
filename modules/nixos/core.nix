{...}: {
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    auto-optimise-store = true;
    experimental-features = ["nix-command" "flakes"];

    extra-substituters = [
      "https://vicinae.cachix.org"
      "https://nix-cache.duxlabs.dev"
    ];
    extra-trusted-public-keys = [
      "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
      "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
    ];
  };

  programs.nh = {
    enable = true;
    flake = "/home/xmnlz/nixos-config";
    clean = {
      enable = true;
      dates = "daily";
      extraArgs = "--keep-since 7d --keep 3";
    };
  };
}
