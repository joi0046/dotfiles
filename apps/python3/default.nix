{ pkgs, ... }:

{
  home.packages = with pkgs; [
    python316
  ];
}
