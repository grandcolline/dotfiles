-- Migrated from ~/.tmux.conf (prefix ctrl+q)

-- ~/.tmux.conf:13 bind-key C-q send-prefix
rex.bind("ctrl+q>ctrl+q", "pane.send_key", { key = "ctrl+q" })

-- ~/.tmux.conf:30-31 splits
rex.bind("ctrl+q>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+q>shift+5", "pane.split", { direction = "right" })

-- Repeat mode (stands in for tmux's bind -r)
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+q>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

-- ~/.tmux.conf:34-37 pane focus
rex.bind("ctrl+q>h", "pane.focus", { direction = "left" })
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("ctrl+q>j", "pane.focus", { direction = "down" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("ctrl+q>k", "pane.focus", { direction = "up" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("ctrl+q>l", "pane.focus", { direction = "right" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })

rex.bind("ctrl+q>o", "pane.focus_next")

-- ~/.tmux.conf:40-43 pane resize
rex.bind("ctrl+q>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+q>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+q>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+q>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

-- copy mode
rex.bind("ctrl+q>[", "pane.copy_mode.enter")
