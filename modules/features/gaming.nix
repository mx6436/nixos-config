{ inputs, ... }:

{
  imports = [
    inputs.nur-packages.nixosModules.reliquary-archiver
    inputs.nur-packages.nixosModules.irminsul
    inputs.nur-packages.nixosModules.ggscanner
  ];

  boot.kernelModules = [ "ntsync" ];
  services.udev.extraRules = ''
    KERNEL=="ntsync", MODE="0666"
  '';

  programs.gamemode.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
  };

  programs.reliquary-archiver.enable = true;
  programs.irminsul.enable = true;
  programs.ggscanner.enable = true;
}
