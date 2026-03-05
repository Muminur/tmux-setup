# tmux-setup

One-line tmux installation with plugins and a dev-optimized config.

## Install

```bash
git clone https://github.com/Muminur/tmux-setup.git /tmp/tmux-setup && bash /tmp/tmux-setup/install.sh
```

## What's Included

**Plugins:**
- `tmux-resurrect` + `tmux-continuum` — session save/restore with auto-save every 10min
- `tmux-sensible` — better defaults
- `tmux-copycat` — regex search in scroll buffer (`prefix + /`)
- `tmux-yank` — system clipboard integration
- `tmux-open` — open files/URLs from terminal
- `tmux-fingers` — quick-select paths, URLs, hashes (`prefix + F`)

**Config highlights:**
- Prefix: `Ctrl+a`
- Vim-style pane navigation (`h/j/k/l`)
- Intuitive splits (`|` and `-`)
- Dark status bar with session name
- Mouse support, 50k history, vi copy mode

## Key Bindings

| Key | Action |
|-----|--------|
| `Ctrl+a` | Prefix |
| `prefix + \|` | Vertical split |
| `prefix + -` | Horizontal split |
| `prefix + h/j/k/l` | Navigate panes |
| `prefix + H/J/K/L` | Resize panes |
| `prefix + Ctrl+s` | Save session |
| `prefix + Ctrl+r` | Restore session |
| `prefix + /` | Search scrollback |
| `prefix + F` | Finger-select paths/URLs |
| `prefix + r` | Reload config |
