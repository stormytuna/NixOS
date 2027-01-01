{...}: {
  programs.ssh.extraConfig = ''
    Host magi
      HostName magi
      User stormytuna
      IdentityFile ~/.ssh/id_ed25519
      IdentitiesOnly yes
  '';
}
