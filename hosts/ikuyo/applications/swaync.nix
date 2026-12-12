{ ... }:
let
  monitorL = "HDMI-A-1";
  monitorC = "DP-1";
  monitorR = "DP-2";
in {
  services.swaync = {
    enable = true;

    settings = {
      "notification-window-preferred-output" = monitorC;
    };

    style = null;
  };
}