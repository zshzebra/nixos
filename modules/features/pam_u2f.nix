{
  flake.nixosModules.pam_u2f =
    { pkgs, config, ... }:
    let
      isRemoteSession = pkgs.writeShellScript "pam-is-remote-session" ''
        [ "$(${pkgs.systemd})/bin/loginctl show-session self -p Remote --value 2>/dev/null" = yes]
      '';
    in
    {
      security.pam.u2f.settings = {
        cue = true;
        userverification = 1;
        pinverification = 0;
      };

      security.pam.services = {
        login.u2f.enable = false;
        sudo.u2f.enable = true;

        kde-fingerprint = {
          unixAuth = false;
          u2f.enable = true;
        };

        sudo.rules.auth.skip-u2f-over-remote = {
          order = config.security.pam.services.sudo.rules.auth.u2f.order - 1;
          control = "[success=1 default=ignore]";
          modulePath = "pam_exec.so";
          args = [
            "quiet"
            "${isRemoteSession}"
          ];
        };
      };
    };
}
