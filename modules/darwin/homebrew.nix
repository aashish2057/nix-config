{...}: {
  homebrew = {
    enable = true;

    casks = [
      "ghostty"
      "obsidian"
      "flux-app"
      "appcleaner"
      "hex"
      "tinycast"
      "legcord"
      "mullvad-vpn"
      "tailscale-app"
      "anki"
    ];

    taps = [
      {
        name = "abue-ammar/tinycast";
        trusted = true;
      }
      {
        name = "anomalyco/tap";
        trusted = true;
      }
    ];
    onActivation = {
      cleanup = "zap";
      autoUpdate = true;
      upgrade = true;
      extraFlags = ["--force-cleanup"];
    };
  };
}
