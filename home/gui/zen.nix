{
  config,
  inputs,
  ...
}: {
  imports = [
    inputs.zen-browser.homeModules.beta
  ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    # With no download dir set, Zen's save dialog starts in ~/Downloads instead of the XDG one.
    policies = {
      DefaultDownloadDirectory = config.xdg.userDirs.download;
      Preferences."browser.download.lastDir" = {
        Value = config.xdg.userDirs.download;
        Status = "user";
      };
      # Links opened from other apps (agents, terminals) load in a background tab.
      Preferences."browser.tabs.loadDivertedInBackground" = {
        Value = true;
        Status = "user";
      };
    };
  };
}
