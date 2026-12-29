{ pkgs, ... }:

{
  # See https://nixos.wiki/wiki/WayDroid
  #
  # To remove waydroid, run
  # ```
  # sudo systemctl stop waydroid-container
  # sudo rm -r /var/lib/waydroid/* ~/.local/share/waydroid
  # ```
  virtualisation.waydroid.enable = true;

  networking.firewall = {
    trustedInterfaces = [ "waydroid0" ];
  };

  # libdrm_amdgpu 会读取 /vendor/etc/hwdata/amdgpu.ids，缺失时会在 screencap 的 stderr 输出警告
  systemd.tmpfiles.rules = [
    "d /var/lib/waydroid/overlay/vendor/etc/hwdata 0755 root root -"
    "C /var/lib/waydroid/overlay/vendor/etc/hwdata/amdgpu.ids 0644 root root - ${pkgs.libdrm}/share/libdrm/amdgpu.ids"
  ];
}
