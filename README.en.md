# my-config

My dotfiles backup — Windows and WSL (Ubuntu-22.04). Copy what you need onto a new machine.

## What's inside

**fastfetch/** — terminal system info
- `ascii.txt`: ASCII logo
- `config.json`: display layout (the actual file on disk is `config.jsonc`, same content)

**starship/** — prompt theme
- `starship.toml`: the Windows one
- WSL has its own at `wsl/starship.toml` (adds a tmux segment)

**windows/**
- `terminal/settings.json`: Windows Terminal, goes to `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\`
- `pwsh/profile.ps1`: PowerShell 7 profile, goes to `~/Documents/PowerShell/`
- `vscode/`: `setting.json`, `keybindings.json`, extension list
- `gvim/`: `vimrc.txt` → `~/_vimrc`, `gvimrc.txt` → `~/_gvimrc`
- `chrome/vimuim.txt`: Vimium key mappings

**wsl/**
- `zshrc.txt` → `~/.zshrc`
- `vimrc.txt` → `~/.vimrc`
- `tmux.conf` → `~/.tmux.conf`
- `starship.toml` → `~/.config/starship.toml`
- `yazi/` → `~/.config/yazi/` (keymap, theme, init.lua, package.toml)

## Usage

```bash
cp starship/starship.toml ~/.config/starship.toml
cp wsl/starship.toml ~/.config/starship.toml          # inside WSL
cp wsl/zshrc.txt ~/.zshrc
cp wsl/tmux.conf ~/.tmux.conf
cp windows/vscode/setting.json ~/AppData/Roaming/Code/User/settings.json
cp windows/vscode/keybindings.json ~/AppData/Roaming/Code/User/keybindings.json
cp windows/pwsh/profile.ps1 ~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1
cp windows/gvim/vimrc.txt ~/_vimrc
cp windows/gvim/gvimrc.txt ~/_gvimrc
```

## Note

`SENSENOVA_API_KEY` in `wsl/zshrc.txt` is a placeholder — fill in the real value after restoring. No secrets live in this repo.
