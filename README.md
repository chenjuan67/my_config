# 我的配置文件 (my-config)

这是一个个人配置文件仓库，包含了多种终端工具、开发环境的配置方案。内容为各机器上实际在用配置的快照（Windows + WSL Ubuntu-22.04）。

## 目录结构

### fastfetch
系统信息展示工具的配置
- **ascii.txt**: 终端显示的 ASCII 艺术字符
- **config.json**: fastfetch 显示配置（本机实际文件名为 `config.jsonc`，内容一致）

### starship
跨平台命令行提示符配置
- **starship.toml**: Windows 下使用的 Starship 主题和样式
- （WSL 下另有一份，见 `wsl/starship.toml`）

### windows
Windows 系统下的配置
- **chrome/vimuim.txt**: Vimium（Chrome 扩展）的按键映射
- **gvim/vimrc.txt**: GVim/Vim 编辑器通用配置
- **gvim/gvimrc.txt**: GVim 专属配置（窗口大小、字体、guioptions 等）
- **pwsh/profile.ps1**: PowerShell 7 配置文件（Starship 缓存初始化、PSReadLine Vi 模式、别名、yazi 包装器等）
- **terminal/settings.json**: Windows Terminal 配置（profiles / 配色 / 键位；实际路径为 `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json`）
- **vscode/**:
  - **keybindings.json**: VSCode 键盘快捷键绑定
  - **setting.json**: VSCode 编辑器设置
  - **vscode-extensions.txt**: 已安装的 VSCode 扩展列表

### wsl
WSL (Windows Subsystem for Linux) 环境下的配置
- **vimrc.txt**: Vim 编辑器配置
- **zshrc.txt**: Zsh shell 配置
- **tmux.conf**: tmux 配置
- **starship.toml**: WSL 下使用的 Starship 主题（比 Windows 版多 tmux 标记段）
- **yazi/**:
  - **keymap.toml**: Yazi 文件管理器的快捷键配置
  - **theme.toml**: Yazi 文件管理器主题配置
  - **init.lua**: Yazi 初始化脚本
  - **package.toml**: Yazi 插件清单

## 使用方法

根据需要选择对应的配置文件，复制到相应的系统路径：

```bash
# 示例：应用 starship 配置（Windows）
cp starship/starship.toml ~/.config/starship.toml

# 示例：应用 starship 配置（WSL）
cp wsl/starship.toml ~/.config/starship.toml

# 示例：应用 WSL zsh 配置
cp wsl/zshrc.txt ~/.zshrc

# 示例：应用 WSL tmux 配置
cp wsl/tmux.conf ~/.tmux.conf

# 示例：应用 VSCode 配置
cp windows/vscode/setting.json ~/AppData/Roaming/Code/User/settings.json
cp windows/vscode/keybindings.json ~/AppData/Roaming/Code/User/keybindings.json

# 示例：应用 PowerShell 配置
cp windows/pwsh/profile.ps1 ~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1

# 示例：应用 GVim 配置
cp windows/gvim/vimrc.txt ~/_vimrc
cp windows/gvim/gvimrc.txt ~/_gvimrc
```

## 工具依赖

- [fastfetch](https://github.com/fastfetch-cli/fastfetch) - 轻量级系统信息获取工具
- [starship](https://starship.rs/) - 跨平台命令行提示符
- [Yazi](https://github.com/sxyazi/yazi) - Rust 编写的终端文件管理器
- [tmux](https://github.com/tmux/tmux) - 终端复用器
- [lsd](https://github.com/lsd-rs/lsd) - `ls` 替代品（PowerShell profile 中注册了别名）
- Vim/gvim - 文本编辑器
- VSCode - 跨平台代码编辑器
- Zsh - Z shell

## 注意

`wsl/zshrc.txt` 中的 `SENSENOVA_API_KEY` 为脱敏占位，恢复后需填写真实值。仓库内不存放任何密钥。

## 许可证

本仓库中的配置文件仅供个人使用和学习交流。
