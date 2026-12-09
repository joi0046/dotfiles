{ ... }:

{
  i18n.inputMethod.fcitx5.settings.inputMethod = {
    GroupOrder = {
      "0" = "mozc";
      "1" = "meltype";
      "2" = "hazkey";
    };

    "Groups/0" = {
      Name = "mozc";
      "Default Layout" = "us";
      DefaultIM = "keyboard-us";
    };

    "Groups/0/Items/0".Name = "mozc";
    "Groups/0/Items/1".Name = "keyboard-us";

    "Groups/1" = {
      Name = "meltype";
      "Default Layout" = "us";
      DefaultIM = "keyboard-us";
    };

    "Groups/1/Items/0".Name = "meltype";
    "Groups/1/Items/1".Name = "keyboard-us";

    "Groups/2" = {
      Name = "hazkey";
      "Default Layout" = "us";
      DefaultIM = "keyboard-us";
    };

    "Groups/2/Items/0".Name = "hazkey";
    "Groups/2/Items/1".Name = "keyboard-us";
  };
}
