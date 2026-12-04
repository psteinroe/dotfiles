# Rex (https://www.superlogical.com/rex). The Mac app (Homebrew cask) runs its own
# server and ships its own CLI. Linux remotes run a personal server that the Mac
# app reaches over SSH (`ssh://user@host`), so it needs `rex` on the SSH PATH.
{
  config,
  lib,
  inputs,
  dotfilesPath,
  isLinux ? false,
  ...
}:

{
  imports = [ inputs.rex.homeManagerModules.default ];

  # The server, not the app, reads init.lua, so every machine running one needs it.
  xdg.configFile."rex/init.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfilesPath}/rex/init.lua";

  programs.rex = lib.mkIf isLinux {
    enable = true;
    # ~/.ssh/config is a symlink into this repo, not programs.ssh. Without the
    # guard Rex keeps TERM=xterm-256color, which every host understands.
    sshGuard = false;
  };

  # Sessions survive disconnects because remotes linger (see README). Switches
  # never restart the server; run `systemctl --user restart rex` to upgrade it.
  services.rex.enable = isLinux;
}
