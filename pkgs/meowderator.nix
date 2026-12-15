{
  pkgs,
  lib,
  ...
}: let
  python = pkgs.python313;
  pip = python.pkgs;

  disnake_pypi = pip.buildPythonPackage rec {
    pname = "disnake";
    version = "2.12.2";
    doCheck = false;
    format = "wheel";
    src = pkgs.fetchurl {
      url = "https://files.pythonhosted.org/packages/e7/7f/e87b988c8b1372a211ecea08314ddb9be6cff28189425b01217a0561898e/disnake-2.12.2-py3-none-any.whl";
      hash = "sha256-vypOwZIzF5aysWwTRNVWzhBPqbMUSq7P8J+WaAqfo0g=";
    };
    propagatedBuildInputs = with pip; [
      aiohttp
      yarl
      typing-extensions
    ];
  };
  venv = python.withPackages (ps:
    with ps; [
      disnake_pypi
      typing-extensions
    ]);
  meowSrc = "/srv/Meowderator";
in {
  users.users.meowderator = {
    description = "Meowderator service user";
    home = "/srv/Meowderator";
    createHome = true;
    homeMode = "770";
    isSystemUser = true;
    group = "meowderator";
  };
  users.groups.meowderator = {};
  systemd.services.meowderator = {
    enable = true;
    description = "Meowderator";
    wantedBy = ["multi-user.target"];
    after = [
      "network.target"
    ];
    script = ''
      ${venv}/bin/python ${meowSrc}/bot.py
    '';
    path = [venv];
    serviceConfig = {
      Restart = "always";
      WorkingDirectory = "/srv/Meowderator";
      User = "meowderator";
      Group = "meowderator";
      # Hardening
      CapabilityBoundingSet = [""];
      DeviceAllow = [""];
      LockPersonality = true;
      PrivateDevices = true;
      PrivateTmp = true;
      PrivateUsers = true;
      ProtectClock = true;
      ProtectControlGroups = true;
      ProtectHome = true;
      ProtectHostname = true;
      ProtectKernelLogs = true;
      ProtectKernelModules = true;
      ProtectKernelTunables = true;
      ProtectProc = "invisible";
      RestrictAddressFamilies = [
        "AF_UNIX"
        "AF_INET"
        "AF_INET6"
      ];
      RestrictNamespaces = true;
      RestrictRealtime = true;
      RestrictSUIDSGID = true;
      SystemCallArchitectures = "native";
      UMask = "0007";
    };
  };
}
