{...}: {
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  xdg.portal.config.hyprland.default = ["hyprland" "gtk"];
}
