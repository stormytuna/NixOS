{pkgs, inputs, ...}: {
  programs.steam =
  let
    millenniumPackage = inputs.millennium.packages.${pkgs.stdenv.hostPlatform.system}.default;
  in
  {
    enable = true;

    package = millenniumPackage.override {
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
    ];

    # allow online play
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
}
