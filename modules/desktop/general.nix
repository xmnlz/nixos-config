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

    wireplumber.extraConfig."51-laptop-audio-names"."monitor.alsa.rules" = [
      {
        matches = [{"node.name" = "alsa_input.pci-0000_c1_00.6.analog-stereo";}];
        actions.update-props."node.description" = "Laptop mic";
      }
      {
        matches = [{"node.name" = "alsa_output.pci-0000_c1_00.6.analog-stereo";}];
        actions.update-props."node.description" = "Laptop speaker";
      }
    ];
  };

  # The airplane key sits next to Print and turned wifi off on a mistyped screenshot.
  services.udev.extraHwdb = ''
    evdev:name:FRMW0004:00 32AC:0006 Wireless Radio Control:*
     KEYBOARD_KEY_100c6=reserved
  '';
}
