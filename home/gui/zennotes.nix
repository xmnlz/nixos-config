{
  lib,
  pkgs,
  config,
  ...
}: let
  zn-cli = pkgs.writeShellScriptBin "zn-cli" ''
    exec ${pkgs.nodejs}/bin/node \
      ${pkgs.zennotes-desktop}/lib/node_modules/zennotes-monorepo/apps/desktop/out/main/cli.js \
      "$@"
  '';
in {
  home.packages = [
    pkgs.zennotes-desktop
    zn-cli
  ];

  # The app rewrites config.toml from its settings screen, so set one key instead of owning the file.
  home.activation.zennotesNoAgentEditReview = lib.hm.dag.entryAfter ["writeBoundary"] ''
    file="${config.xdg.configHome}/zennotes/config.toml"
    if [ -f "$file" ]; then
      run ${pkgs.gnused}/bin/sed -i 's/^review_agent_edits = true/review_agent_edits = false/' "$file"
    fi
  '';
}
