{ self, inputs, ... }:
{

  flake.nixosConfigurations.workstation = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.core
      self.nixosModules.quickboot
      self.nixosModules.desktop
      self.nixosModules.plasma
      self.nixosModules.pop
      self.nixosModules.librewolf
      self.nixosModules.flatpak
      self.nixosModules.flatpakWorkaround
      self.nixosModules.workstationConfiguration
      self.nixosModules.workstationOpenrgb
      self.nixosModules.workstationGpuDma
      self.nixosModules.nvidia
      self.nixosModules.workstationMt7927
      self.nixosModules.cuda
      self.nixosModules.steam
      self.nixosModules.vr
      self.nixosModules.tailscale
      self.nixosModules.wireguard
      self.nixosModules.homeManager
      self.nixosModules.userZshzebra
      self.nixosModules.mcad
      self.nixosModules.three_dp
      self.nixosModules.virt
      self.nixosModules.vpforce
      self.nixosModules.xpadneo
      self.nixosModules.sunshine
      self.nixosModules.harmonia
      self.nixosModules.appimage
      self.nixosModules.vial
      self.nixosModules.fish
      self.nixosModules.coreboot
      self.nixosModules.pam_u2f
    ];
  };

}
