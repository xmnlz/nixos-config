{pkgs, ...}: {
  networking.networkmanager = {
    enable = true;
    wifi.powersave = false;
  };

  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = false;
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };

  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      plemoljp
      inter
    ];

    fontconfig = {
      subpixel.rgba = "rgb";
      defaultFonts.monospace = ["JetBrainsMono Nerd Font Mono"];
    };
  };

  services.upower.enable = true;

  services.logind.settings.Login = {
    HandlePowerKey = "lock";
    HandlePowerKeyLongPress = "poweroff";
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };
}
