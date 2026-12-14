{pkgs, ...}: {
  hardware.graphics = {
    enable = true;
    enable32Bit = true;

    extraPackages = with pkgs; [
      #rocmPackages.clr.icd # Required for davinci resolve
      gamescope-wsi # allow HDR with gamescope
      libglvnd # needed for gamescope
    ];

    extraPackages32 = with pkgs; [
      pkgsi686Linux.gamescope-wsi # allow HDR with gamescope
      pkgsi686Linux.libglvnd # needed for gamescope
    ];
  };
}
