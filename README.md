# tmux-setup

One-line tmux installation with plugins and a dev-optimized config for macOS.

## Quick Install

```bash
git clone https://github.com/Muminur/tmux-setup.git /tmp/tmux-setup && bash /tmp/tmux-setup/install.sh
```

This installs tmux (via Homebrew), TPM (plugin manager), the config, and all plugins automatically.

### Manual Install (if you prefer)

```bash
brew install tmux
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
cp .tmux.conf ~/.tmux.conf
~/.tmux/plugins/tpm/bin/install_plugins
```

---

## What is tmux?

tmux is a **terminal multiplexer**. It lets you:

- Run multiple terminal sessions inside one window
- Split your screen into panes (side-by-side or stacked)
- Detach from sessions and reattach later (even after closing Terminal.app)
- Keep processes running in the background when you disconnect

Think of it as window management for your terminal.

---

## Understanding the Prefix Key

tmux uses a **prefix key** before every command. This config uses `Ctrl+a` (the default is `Ctrl+b`, but `Ctrl+a` is easier to reach).

**How it works:** Press `Ctrl+a`, release, then press the command key.

Example: To split vertically, press `Ctrl+a` then `|`

Throughout this guide, `prefix` means `Ctrl+a`.

---

## Getting Started

### Starting tmux

```bash
# Start a new session
tmux

# Start a named session (recommended)
tmux new -s dev

# Start a named session with a specific starting directory
tmux new -s project -c ~/myproject
```

### Your First Session

Once inside tmux, you'll see your normal terminal with a **status bar** at the top (green session name on the left, time on the right).

Try these to get comfortable:

1. `prefix + |` — Split the screen vertically (two panes side by side)
2. `prefix + -` — Split horizontally (panes stacked)
3. `prefix + h/j/k/l` — Move between panes (vim-style: left/down/up/right)
4. `prefix + c` — Open a new window (like a new tab)
5. `prefix + d` — Detach from tmux (it keeps running in the background)
6. `tmux attach` — Reattach to your session

---

## Sessions

Sessions are the top-level container. Each session can have multiple windows.

| Command | What it Does |
|---------|-------------|
| `tmux new -s name` | Create a new named session |
| `tmux ls` | List all sessions |
| `tmux attach -t name` | Attach to a session by name |
| `tmux kill-session -t name` | Kill a session |
| `prefix + d` | Detach from current session |
| `prefix + s` | Switch between sessions (interactive list) |
| `prefix + $` | Rename current session |
| `prefix + (` | Switch to previous session |
| `prefix + )` | Switch to next session |

### Example: Multi-Project Setup

```bash
# Session for your web project
tmux new -s web -c ~/myproject

# Detach with prefix + d, then create another
tmux new -s api -c ~/api-server

# List both
tmux ls
# Output:
# api: 1 windows (created ...)
# web: 1 windows (created ...)

# Switch between them
tmux attach -t web
```

---

## Windows

Windows are like tabs within a session.

| Key | What it Does |
|-----|-------------|
| `prefix + c` | Create new window |
| `prefix + n` | Next window |
| `prefix + p` | Previous window |
| `prefix + 0-9` | Jump to window by number |
| `prefix + ,` | Rename current window |
| `prefix + w` | List all windows (interactive picker) |
| `prefix + &` | Close current window (with confirmation) |

### Tip: Name Your Windows

Press `prefix + ,` to rename. Useful layout:

- Window 1: `editor` — your code editor
- Window 2: `server` — dev server running
- Window 3: `terminal` — general commands
- Window 4: `git` — version control

---

## Panes

Panes split a single window into multiple terminal views.

### Creating Panes

| Key | What it Does |
|-----|-------------|
| `prefix + \|` | Split vertically (left/right) |
| `prefix + -` | Split horizontally (top/bottom) |

### Navigating Panes

| Key | What it Does |
|-----|-------------|
| `prefix + h` | Move to left pane |
| `prefix + j` | Move to pane below |
| `prefix + k` | Move to pane above |
| `prefix + l` | Move to right pane |
| `prefix + o` | Cycle through panes |
| `prefix + ;` | Toggle to last active pane |

You can also **click on panes** with your mouse (mouse support is enabled).

### Resizing Panes

| Key | What it Does |
|-----|-------------|
| `prefix + H` | Resize left (5 cells) |
| `prefix + J` | Resize down (5 cells) |
| `prefix + K` | Resize up (5 cells) |
| `prefix + L` | Resize right (5 cells) |

Or drag pane borders with your mouse.

### Pane Management

| Key | What it Does |
|-----|-------------|
| `prefix + x` | Close current pane (with confirmation) |
| `prefix + z` | **Zoom** pane to full screen (press again to unzoom) |
| `prefix + q` | Show pane numbers (press number to jump) |
| `prefix + {` | Swap pane with previous |
| `prefix + }` | Swap pane with next |
| `prefix + Space` | Cycle through pane layouts |

### Zoom is Your Best Friend

`prefix + z` toggles a pane between full-screen and its normal size. Use it when you need to focus on one pane, then press again to go back to your split layout.

---

## Copy Mode (Scrollback)

tmux keeps a scrollback buffer (50,000 lines in this config). Copy mode lets you scroll, search, and copy text.

### Entering Copy Mode

| Key | What it Does |
|-----|-------------|
| `prefix + [` | Enter copy mode |
| `q` or `Escape` | Exit copy mode |
| Mouse scroll | Also enters copy mode |

### Navigating in Copy Mode

This config uses **vi-style keys** in copy mode:

| Key | What it Does |
|-----|-------------|
| `h/j/k/l` | Move cursor (left/down/up/right) |
| `Ctrl+u` | Page up |
| `Ctrl+d` | Page down |
| `g` | Jump to top of history |
| `G` | Jump to bottom |
| `w` | Next word |
| `b` | Previous word |
| `/` | Search forward |
| `?` | Search backward |
| `n` | Next search match |
| `N` | Previous search match |

### Copying Text

1. Enter copy mode: `prefix + [`
2. Navigate to where you want to start
3. Press `v` to start selection
4. Move to highlight the text you want
5. Press `y` to copy to macOS clipboard (via pbcopy)

The text is now in your system clipboard — paste with `Cmd+v` anywhere.

**Mouse copying:** Select text by clicking and dragging. It copies to the tmux buffer. Use `prefix + ]` to paste within tmux.

---

## Searching

### Basic Search (built-in)

In copy mode (`prefix + [`):
- `/` — Search forward
- `?` — Search backward
- `n` / `N` — Next/previous match

### Copycat Plugin (regex search)

| Key | What it Does |
|-----|-------------|
| `prefix + /` | Regex search in scrollback |
| `prefix + Ctrl+f` | Search for file paths |
| `prefix + Ctrl+u` | Search for URLs |
| `prefix + Ctrl+d` | Search for numbers |
| `n` / `N` | Navigate between matches |

When a match is highlighted, press `Enter` to copy it to clipboard.

### Fingers Plugin (visual selection)

`prefix + F` highlights all selectable items on screen (file paths, URLs, IP addresses, git hashes). Each gets a letter label — press the letter to copy that item to your clipboard.

---

## Plugins Reference

### tmux-resurrect + tmux-continuum (Session Persistence)

Your sessions survive tmux server restarts and even system reboots.

| Key | What it Does |
|-----|-------------|
| `prefix + Ctrl+s` | **Save** all sessions |
| `prefix + Ctrl+r` | **Restore** saved sessions |

**Continuum** auto-saves every 10 minutes and auto-restores when tmux starts. You generally never need to manually save/restore.

**What gets saved:**
- All sessions, windows, and pane layouts
- Current working directory per pane
- Running programs (node, npm, python processes)
- Pane contents (scrollback)

### tmux-yank (Clipboard)

| Key | What it Does |
|-----|-------------|
| `y` (in copy mode) | Copy selection to macOS clipboard |
| `prefix + y` | Copy current command line to clipboard |
| `prefix + Y` | Copy current pane's working directory to clipboard |

### tmux-open

In copy mode, highlight a path or URL then:

| Key | What it Does |
|-----|-------------|
| `o` | Open with default program (`open` on macOS) |
| `Ctrl+o` | Open with `$EDITOR` |
| `Shift+s` | Search highlighted text in Google |

---

## Common Workflows for macOS

### Dev Server + Editor + Terminal

```bash
tmux new -s dev

# Pane 1: your editor (already here)
# Split right for dev server
# prefix + |

# In the right pane, start your server
npm run dev

# Split the right pane horizontally for a terminal
# prefix + -

# Now you have:
# +------------------+------------------+
# |                  |   npm run dev    |
# |     editor       +------------------+
# |                  |    terminal      |
# +------------------+------------------+
```

### Monitoring Multiple Services

```bash
tmux new -s monitor

# Window 1: logs
tail -f /var/log/system.log

# prefix + c for new window
# Window 2: processes
htop

# prefix + c for new window
# Window 3: network
nettop
```

### Long-Running Tasks

```bash
tmux new -s build

# Start a long build
npm run build

# Detach: prefix + d
# Close Terminal.app, go grab coffee

# Come back, open Terminal
tmux attach -t build
# Your build output is still there
```

### SSH Sessions That Survive Disconnects

```bash
# On remote server
tmux new -s remote-work

# Do your work...
# If your SSH drops, the session keeps running

# Reconnect via SSH, then:
tmux attach -t remote-work
# Everything is exactly as you left it
```

---

## Quick Command Reference

### From the Shell (outside tmux)

| Command | What it Does |
|---------|-------------|
| `tmux` | Start new session |
| `tmux new -s name` | Start named session |
| `tmux new -s name -c dir` | Start in specific directory |
| `tmux ls` | List sessions |
| `tmux attach` or `tmux a` | Attach to last session |
| `tmux attach -t name` | Attach to named session |
| `tmux kill-session -t name` | Kill a session |
| `tmux kill-server` | Kill tmux entirely |
| `tmux source ~/.tmux.conf` | Reload config |

### Inside tmux — Full Cheatsheet

#### Sessions
| Key | Action |
|-----|--------|
| `prefix + d` | Detach |
| `prefix + s` | List/switch sessions |
| `prefix + $` | Rename session |
| `prefix + (` / `)` | Previous/next session |

#### Windows
| Key | Action |
|-----|--------|
| `prefix + c` | New window |
| `prefix + n` / `p` | Next/previous window |
| `prefix + 0-9` | Go to window N |
| `prefix + ,` | Rename window |
| `prefix + w` | Window picker |
| `prefix + &` | Close window |

#### Panes
| Key | Action |
|-----|--------|
| `prefix + \|` | Split vertical |
| `prefix + -` | Split horizontal |
| `prefix + h/j/k/l` | Navigate (vim) |
| `prefix + H/J/K/L` | Resize |
| `prefix + z` | Zoom/unzoom |
| `prefix + x` | Close pane |
| `prefix + q` | Show pane numbers |
| `prefix + Space` | Cycle layouts |
| `prefix + {` / `}` | Swap pane |

#### Copy & Search
| Key | Action |
|-----|--------|
| `prefix + [` | Enter copy mode |
| `v` | Start selection (copy mode) |
| `y` | Copy to clipboard (copy mode) |
| `q` | Exit copy mode |
| `prefix + /` | Regex search (copycat) |
| `prefix + F` | Finger-select paths/URLs |
| `prefix + y` | Copy command line to clipboard |

#### Session Persistence
| Key | Action |
|-----|--------|
| `prefix + Ctrl+s` | Save sessions |
| `prefix + Ctrl+r` | Restore sessions |
| Auto-save | Every 10 minutes |
| Auto-restore | On tmux start |

#### Other
| Key | Action |
|-----|--------|
| `prefix + r` | Reload config |
| `prefix + t` | Show clock |
| `prefix + ?` | List all key bindings |

---

## Tips for macOS

### Terminal.app vs iTerm2 vs Alacritty

tmux works with any terminal emulator. On macOS:

- **Terminal.app** — works fine, comes pre-installed
- **iTerm2** — best integration (native tmux mode with `tmux -CC`)
- **Alacritty / Kitty** — fast GPU-rendered terminals, great with tmux

### Fix Clipboard on macOS

This config already handles clipboard via `pbcopy`. If you have issues, make sure `reattach-to-user-namespace` is not interfering:

```bash
# This config uses pbcopy directly — no extra tools needed
# If clipboard stops working, try:
tmux kill-server
tmux
```

### Prevent Terminal.app from Restoring Old Sessions

Go to **Terminal.app > Settings > General** and uncheck "Restore windows when quitting and re-opening Terminal." Let tmux handle session restoration instead.

### Useful Shell Aliases

Add these to your `~/.zshrc`:

```bash
alias t='tmux'
alias ta='tmux attach'
alias tls='tmux ls'
alias tn='tmux new -s'
alias tk='tmux kill-session -t'
```

Then: `tn dev` to create, `ta` to attach, `tls` to list.

---

## Customization

### Changing the Config

Edit `~/.tmux.conf` in your editor, then reload:

```bash
# From inside tmux:
prefix + r

# Or from the shell:
tmux source ~/.tmux.conf
```

### Adding More Plugins

1. Add the plugin line to `~/.tmux.conf`:
   ```
   set -g @plugin 'github-user/plugin-name'
   ```
2. Press `prefix + I` (capital I) to install
3. Done

### Removing Plugins

1. Remove the line from `~/.tmux.conf`
2. Press `prefix + alt+u` to uninstall

### Updating Plugins

Press `prefix + U` (capital U) to update all plugins.

---

## Troubleshooting

### "tmux: command not found"

```bash
brew install tmux
```

### Plugins Not Loading

```bash
# Reinstall TPM
rm -rf ~/.tmux/plugins/tpm
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# Reinstall plugins
~/.tmux/plugins/tpm/bin/install_plugins
```

### Weird Characters in Status Bar

Your terminal needs a font with good Unicode support. Most modern macOS terminals handle this fine. If not:

```bash
# Use a Nerd Font or set your terminal font to one with broad glyph coverage
```

### Sessions Not Restoring

```bash
# Check resurrect saved data
ls ~/.tmux/resurrect/

# Manual restore
prefix + Ctrl+r
```

### Mouse Not Working

Mouse support is enabled in this config. If it stops working after an update:

```bash
# Verify in config
tmux show -g mouse
# Should output: mouse on
```

---

## Uninstall

```bash
brew uninstall tmux
rm -rf ~/.tmux ~/.tmux.conf
```
