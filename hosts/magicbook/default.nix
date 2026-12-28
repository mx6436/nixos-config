{
  lib,
  pkgs,
  ...
}:

{
  # Define your hostname.
  networking.hostName = "magicbook";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.mx = {
    isNormalUser = true;
    extraGroups = [
      "wheel" # Enable ‘sudo’ for the user.
      "networkmanager"
      "gamemode"
      "docker"
    ];
  };

  nix.settings.trusted-users = [ "mx" ];

  imports = [
    ./hardware-configuration.nix

    ../../modules/core
    ../../modules/desktop

    ../../modules/features/clash-nyanpasu.nix
    ../../modules/features/fcitx5.nix
    ../../modules/features/fish.nix
    ../../modules/features/gaming.nix
    ../../modules/features/natfrp.nix
    ../../modules/features/nix-ld.nix
    ../../modules/features/onedrive.nix
    ../../modules/features/secureboot.nix
    ../../modules/features/waydroid.nix
  ];

  # Creates a zram block device and uses it as a swap device
  zramSwap.enable = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Fix fnmode
  boot.extraModprobeConfig = ''
    options hid_apple fnmode=2
  '';

  boot.kernelModules = [
    "hid_apple"
  ];

  boot.kernelParams = [
    "quiet"
  ];

  # linux-firmware 20261224 breaks WCN6855 ath11k MHI init (-110)
  hardware.firmware = lib.mkBefore [
    (pkgs.callPackage ../../pkgs/linux-firmware-wcn6855-amss.nix { })
  ];

  # Allow unfree software
  nixpkgs.config.allowUnfree = true;
}
