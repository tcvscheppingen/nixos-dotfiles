{
  config,
  lib,
  pkgs,
  ...
}:

let
  # Only in the default entry, not in the nvidia specialisation
  intelOnly = lib.mkIf (!config.isSpecialisation);
in
{
  hardware.graphics.enable = true;

  # Default boot entry: Intel only. The dGPU has no driver, so runtime PM
  # can put it in D3cold. Check with:
  #   cat /sys/bus/pci/devices/0000:01:00.0/power_state   (should be D3cold)
  boot.blacklistedKernelModules = intelOnly [
    "nouveau"
    "nvidia"
    "nvidia_drm"
    "nvidia_modeset"
    "nvidia_uvm"
  ];
  # Let the kernel power down every NVIDIA PCI function (GPU, HDMI audio, USB-C)
  services.udev.extraRules = intelOnly ''
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{power/control}="auto"
  '';

  # Extra boot entry with the NVIDIA driver, for heavier games
  specialisation.nvidia.configuration = { config, ... }: {
    system.nixos.tags = [ "nvidia" ];

    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
      modesetting.enable = true;

      # The open module needs an RTX 20xx / GTX 16xx or newer (lspci -s 01:00.0).
      open = true;

      package = config.boot.kernelPackages.nvidiaPackages.stable;

      nvidiaSettings = true;

      powerManagement.enable = true;
      powerManagement.finegrained = true;

      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        # lspci addresses 00:02.0 and 01:00.0, in decimal
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
      };
    };
  };
}
