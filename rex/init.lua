-- Rex configuration (~/.config/rex/init.lua). The Rex server reads it, so it is
-- linked on the Mac and on every Linux remote; run `rex config reload` on that
-- machine after editing. Font, theme, cursor and padding are Mac app settings,
-- in nix/darwin/rex.nix.
--
-- My devbox gets a copy without the hosts, from getmateo/devboxes
-- (hosts/devbox-psteinroe/rex.lua); copy changes over there too.
--
-- Rex defaults kept as-is: Cmd+Shift+P command palette, Cmd+T tab, Cmd+D /
-- Cmd+Shift+D split, Cmd+K session picker, Cmd+Shift+C copy mode (vim keys).

-- Remote hosts, over SSH (ssh_config aliases). Only the Mac connects out; the
-- remotes share this file.
if (os.getenv("HOME") or ""):match("^/Users/") then
  rex.host({ label = "rdev", id = "host:30d56c34-7d77-48d1-bf07-490ec01951ba", endpoint = "ssh://psteinroe@rdev" })
  rex.host({ label = "devbox", id = "host:64f5fbdf-0cbb-4ac0-bcc1-22c920e030c8", endpoint = "ssh://psteinroe@devbox-psteinroe" })
end

-- Sessions (Ghostty windows)
rex.bind("cmd+shift+h", "session.previous")
rex.bind("cmd+shift+l", "session.next")

-- Splits: focus with Cmd+Alt+hjkl so terminal apps keep Ctrl-h/j/k/l (Neovim).
rex.bind("cmd+alt+h", "pane.focus.left")
rex.bind("cmd+alt+j", "pane.focus.down")
rex.bind("cmd+alt+k", "pane.focus.up")
rex.bind("cmd+alt+l", "pane.focus.right")

-- Resize splits (nvim-like)
rex.bind("cmd+ctrl+h", "pane.resize", { direction = "left", amount = 10 })
rex.bind("cmd+ctrl+j", "pane.resize", { direction = "down", amount = 10 })
rex.bind("cmd+ctrl+k", "pane.resize", { direction = "up", amount = 10 })
rex.bind("cmd+ctrl+l", "pane.resize", { direction = "right", amount = 10 })
rex.bind("alt+shift+=", "pane.balance")

-- Scrollback (vim-like, Cmd+Alt-prefixed so shell/nvim keys still work)
rex.bind("cmd+alt+u", "client.scroll.pages", { count = -0.5 })
rex.bind("cmd+alt+d", "client.scroll.pages", { count = 0.5 })
rex.bind("cmd+alt+y", "client.scroll.lines", { count = -1 })
rex.bind("cmd+alt+e", "client.scroll.lines", { count = 1 })
rex.bind("cmd+alt+b", "client.scroll.page_up")
rex.bind("cmd+alt+f", "client.scroll.page_down")
rex.bind("cmd+alt+g", "client.scroll.top")
rex.bind("cmd+alt+shift+g", "client.scroll.bottom")

rex.bind("cmd+a", "pane.select_all")
