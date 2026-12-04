{
  lib,
  isDarwin ? false,
  isLinux ? false,
  ...
}:

{
  imports = [
    ./common.nix
    ./packages.nix
    ./shell.nix
    ./git.nix
    ./agents.nix
    ./rex.nix
  ]
  ++ lib.optional isDarwin ./darwin.nix
  ++ lib.optional isLinux ./linux.nix
  ++ lib.optional isLinux ./t3code.nix;
}
