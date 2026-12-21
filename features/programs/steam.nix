{pkgs, pkgs-unstable, ...}: {
  programs.steam = {
    enable = true;

    package = pkgs-unstable.steam.override {
      extraPkgs = pkgs:
        # required for gamescope
        with pkgs; [
          libxcursor
          libxi
          libxinerama
          libxscrnsaver
          libpng
          libpulseaudio
          libvorbis
          stdenv.cc.cc.lib
          libkrb5
          keyutils
        ];
    };

    protontricks.enable = true;

    extraCompatPackages = with pkgs; [
      proton-ge-bin
      pkgs-unstable.dwproton-bin
    ];

    # allow online play
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
}
