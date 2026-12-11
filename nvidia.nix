{ config, lib, pkgs, ... }:
{
  # Extra boot entry without the NVIDIA driver. The dGPU has no driver,
  # so runtime PM can put it in D3cold. Check with:
  #   cat /sys/bus/pci/devices/0000:01:00.0/power_state   (should be D3cold)
  specialisation.intel-only.configuration = {
    system.nixos.tags = [ "intel-only" ];
    services.xserver.videoDrivers = lib.mkForce [ "modesetting" ];
    boot.blacklistedKernelModules = [ "nouveau" "nvidia" "nvidia_drm" "nvidia_modeset" "nvidia_uvm" ];
    # Let the kernel power down every NVIDIA PCI function (GPU, HDMI audio, USB-C)
    services.udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{power/control}="auto"
    '';
  };

  hardware.graphics.enable = true;

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;

    # The open module needs an RTX 20xx / GTX 16xx or newer (lspci -s 01:00.0).
    open = true;

    # 620.73.04 (26.11 stable) crashes Xorg on startup
    package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
      version = "595.112.07";
      sha256_64bit = "sha256-Gjjs1Tii2mIypzMBhAY69Z6fyUbJCMylVb0HkJhIufA=";
      sha256_aarch64 = "sha256-7qQuOKX9xS/wpKa+bEOqsS2euJjJu182vl+6UU6bxR0=";
      openSha256 = "sha256-nQnXGCcvo4i7eGaVft3Xc9dRUPPH0v9Zi87cfI4i/Ys=";
      settingsSha256 = "sha256-2bWSou/9J3EojhSRXBol/+yGGu2XZ6EuCptb5qXHM14=";
      persistencedSha256 = "sha256-cGMEUXN7WPu822zZDLTSu6Owj8VXG4PNmhe9oKqMMKI=";
    };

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
}
