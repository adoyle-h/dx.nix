{
  userConfig,
  hostname,
}: let
  host = userConfig.hosts.${hostname};
  moduleDirs = (userConfig.moduleDirs or []) ++ (host.moduleDirs or []);
in
  moduleDirs
