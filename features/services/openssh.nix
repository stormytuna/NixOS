{...}: {
  services.openssh = {
    enable = true;
    openFirewall = true;

    settings = {
      # Key-only auth. Add keys via users.users.<name>.openssh.authorizedKeys.
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";

      # Skipping reverse DNS keeps logins fast when the client has no PTR record.
      UseDns = false;

      X11Forwarding = false;
      AllowAgentForwarding = false;
    };
  };
}
