{pkgs, pkgs-unstable, ...}: {
  imports = [
    ./hardware-configuration.nix

    # Features
    ../../features/services/openssh.nix

    ../../features/programs/nh.nix
    ../../features/programs/nix.nix
  ];

  nixpkgs.config.allowUnfree = true;

  users.users.stormytuna = {
    isNormalUser = true;
    extraGroups = ["wheel"];
    shell = pkgs.nushell;
    openssh.authorizedKeys.keyFiles = [./keys/stormytuna.pub];
  };

  security.sudo.extraRules = [
    {
      users = ["stormytuna"];
      commands = [
        {
          command = "ALL";
          options = ["NOPASSWD"];
        }
      ];
    }
  ];

  environment.systemPackages = (with pkgs; [
    btop
    git
    tmux
    vim
    gh
    flavours
  ]) ++ (with pkgs-unstable; [
    # nushell config in ~/.config/nushell sources these
    carapace
    chezmoi
    fd
    nushell
    ripgrep
    starship
    zoxide
  ]);

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  networking = {
    hostName = "magi";
    networkmanager.enable = true;
  };

  time.timeZone = "Europe/London";
  i18n.defaultLocale = "en_GB.UTF-8";

  console.keyMap = "us";

  system.stateVersion = "26.05";
}
