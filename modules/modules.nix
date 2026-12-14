virtualisation.kvmgt.enable = true;
networking.networkmanager.enable = true;

hardware.nitrokey.enable = true;
services.logind.settings.Login = {
  HandleLidSwitch = "poweroff";
  HandleLidSwitchExternalPower = "lock";
  HandleLidSwitchDocked = "ignore";
};
hardware.keyboard.qmk.enable = true;
# one of "ignore", "poweroff", "reboot", "halt", "kexec", "suspend", "hibernate", "hybrid-sleep", "suspend-then-hibernate", "lock"
services.xserver.xkb = {
  layout = "us,ru";
  # Note that the trailing comma is required: https://github.com/NixOS/nixpkgs/issues/359830
  variant = "workman,";
  options = "grp:win_space_toggle";
};
services.auto-cpufreq.enable = true;
services.auto-cpufreq.settings = {
  battery = {
    governor = "powersave";
    turbo = "never";
  };
  charger = {
    governor = "performance";
    turbo = "auto";
  };
};
powerManagement.powertop.enable = true
services.thermald.enable = true
powerManagement.enable = true
  services.pcscd.enable = true;
hardware.graphics.enable = true;
{	
hardware.bluetooth = {
  enable = true;
  powerOnBoot = false;
};
services={
        udisks2.enable = true;
        printing={
                enable = true;
                drivers = with pkgs; [
                        cups-filters cups-browsed ];
};
        avahi = {
                enable = true;
                nssmdns4 = true;
                openFirewall = true;
};              
        ipp-usb.enable = true;
};
networking.wireless.iwd.enable = true;
{               
  networking.wireless.iwd={
enable = true;  
settings = {
    Network = {
      EnableIPv6 = true;
    };
    Settings = {
      AutoConnect = true;
    };
  };
};  
};
hardware.graphics.extraPackages = [ intel-vaapi-driver ];
 services.libinput.enable = true;
 services.xserver.videoDrivers = [ "modesetting" ];
  # rtkit (optional, recommended) allows Pipewire to use the realtime scheduler for increased performance.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true; # if not already enabled
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment the following
    #jack.enable = true;
  };
environment.systemPackages = [
  (pkgs.ffmpeg-full.override { withUnfree = true; })
];
hardware.alsa.enablePersistence = true;
{
  boot = {
    plymouth = {
      enable = true;
    };

    # Enable "Silent boot"
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    # Hide the OS choice for bootloaders.
    # It's still possible to open the bootloader list by pressing any key
    # It will just not appear on screen unless a key is pressed
    loader.timeout = 0;
  };
}   
} 

