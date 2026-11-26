{ ... }:
{
  flake.nixosModules.nvidia =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    {
      nixpkgs.config.allowUnfree = true;

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      services.xserver.videoDrivers = [ "nvidia" ];

      hardware.nvidia = {
        open = true;

        powerManagement.enable = true;

        # NOTE: the driver nixpkgs 26.11 uses (production), until the flake moves to 26.11
        # package = config.boot.kernelPackages.nvidiaPackages.latest;
        package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
          version = "620.73.04";
          sha256_64bit = "sha256-tfLi1dqENbMlOTBAFbib9+si/grsjNaQW3puip+bjxs=";
          sha256_aarch64 = "sha256-45QZFS3Hs9hN4tKRrfmripADVpZQqksB7pAEZaS+XkA=";
          openSha256 = "sha256-+GPU2bXC/QWZTt0eH3dTvI0bMAta1GCdU2WFI4E4LWE=";
          settingsSha256 = "sha256-Wrv0F7Eo9X/0Xv5DclI9aIe3FcRtbu9okQJuWBjL8es=";
          persistencedSha256 = "sha256-QOndl1q7veD5aB6AfEe0/K2QHR8+ftLsei/aQrUCN3Q=";
        };

        modesetting.enable = true;
      };

      hardware.nvidia-container-toolkit = {
        enable = true;
      };
      virtualisation.docker.daemon.settings.features.cdi = true;
      systemd.services.nvidia-container-toolkit-cdi-generator.before =
        lib.mkIf config.virtualisation.docker.enable
          [ "docker.service" ];

      environment.systemPackages = with pkgs; [
        nvtopPackages.nvidia
      ];
    };
}
