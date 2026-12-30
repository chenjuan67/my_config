# 我的配置文件

随手攒的配置备份，Windows 和 WSL（Ubuntu-22.04）两边都有。换机器的时候对着抄一份就行。

## 都有啥

**fastfetch/** — 终端系统信息展示
- `ascii.txt`：ASCII logo
- `config.json`：显示布局（本机实际文件叫 `config.jsonc`，内容一样）

**starship/** — 提示符主题
- `starship.toml`：Windows 用的
- WSL 那份在 `wsl/starship.toml`，多了个 tmux 标记段

**windows/**
- `terminal/settings.json`：Windows Terminal 配置，放 `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\`
- `pwsh/profile.ps1`：PowerShell 7 的 profile，放 `~/Documents/PowerShell/`
- `vscode/`：`setting.json`、`keybindings.json`、扩展列表
- `gvim/`：`vimrc.txt` → `~/_vimrc`，`gvimrc.txt` → `~/_gvimrc`
- `chrome/vimuim.txt`：Vimium 键位

**wsl/**
- `zshrc.txt` → `~/.zshrc`
- `vimrc.txt` → `~/.vimrc`
- `tmux.conf` → `~/.tmux.conf`
- `starship.toml` → `~/.config/starship.toml`
- `yazi/` → `~/.config/yazi/`（keymap、theme、init.lua、package.toml）

## 怎么用

```bash
cp starship/starship.toml ~/.config/starship.toml
cp wsl/starship.toml ~/.config/starship.toml          # WSL 里
cp wsl/zshrc.txt ~/.zshrc
cp wsl/tmux.conf ~/.tmux.conf
cp windows/vscode/setting.json ~/AppData/Roaming/Code/User/settings.json
cp windows/vscode/keybindings.json ~/AppData/Roaming/Code/User/keybindings.json
cp windows/pwsh/profile.ps1 ~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1
cp windows/gvim/vimrc.txt ~/_vimrc
cp windows/gvim/gvimrc.txt ~/_gvimrc
```

## 提醒

`wsl/zshrc.txt` 里的 `SENSENOVA_API_KEY` 是占位符，恢复完记得填真的。仓库里不放任何密钥。
