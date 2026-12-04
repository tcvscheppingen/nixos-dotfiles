# NVIDIA PRIME offload for an Intel + NVIDIA hybrid laptop.
# The Intel iGPU drives the display; run programs on the NVIDIA GPU with:
#   nvidia-offload <program>
#
# Usage: add ./nvidia.nix to `imports` in configuration.nix.
{ config, pkgs, ... }:
{
  hardware.graphics.enable = true;

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;

    # true  = open kernel module, for RTX 20xx / GTX 16xx and newer (Turing+)
    # false = proprietary module, required for GTX 10xx and older
    # Check the model with: lspci -s 01:00.0
    open = true;

    # If the module fails to build on a very new kernel, try
    # nvidiaPackages.beta, or use the LTS kernel:
    #   boot.kernelPackages = pkgs.linuxPackages;
    #
    # Pinned to 595 (the stable driver on NixOS 26.05): with 620.73.04, the
    # stable driver on 26.11, Xorg crashes on startup. Try going back to
    # `nvidiaPackages.stable` after a later driver update.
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
    # Turns the dGPU off when idle (Turing+ only); enable once things work.
    powerManagement.finegrained = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      # From lshw/lspci (hex) converted to decimal: 00:02.0 and 01:00.0
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
}
