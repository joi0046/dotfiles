{ inputs, ... }:
{
  # Arch Linux 上で Nix 製の GUI アプリ（Zed など）の GPU ドライバを解決する
  targets.genericLinux = {
    enable = true;
    nixGL = {
      packages = inputs.nixgl.packages;
      defaultWrapper = "mesa";
    };
  };
}
