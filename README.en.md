# My Configuration Files (my-config)

A personal configuration repository containing setups for terminal tools and development environments. Contents are a snapshot of the configurations actually in use (Windows + WSL Ubuntu-22.04).

## Directory Structure

### fastfetch
Configuration for the system information display tool
- **ascii.txt**: ASCII art shown in the terminal
- **config.json**: fastfetch display configuration (actual file name on the machine is `config.jsonc`, same content)

### starship
Cross-platform command-line prompt configuration
- **starship.toml**: Starship theme and style used on Windows
- (WSL has its own copy, see `wsl/starship.toml`)

### windows
Configuration for Windows
- **chrome/vimuim.txt**: Vimium (Chrome extension) key mappings
- **gvim/vimrc.txt**: Shared GVim/Vim configuration
- **gvim/gvimrc.txt**: GVim-only settings (window size, font, guioptions, ...)
- **pwsh/profile.ps1**: PowerShell 7 profile (cached Starship init, PSReadLine Vi mode, aliases, yazi wrapper, ...)
- **terminal/settings.json**: Windows Terminal settings (profiles / color scheme / keybindings; actual path is `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json`)
- **vscode/**:
  - **keybindings.json**: VSCode keyboard shortcut bindings
  - **setting.json**: VSCode editor settings
  - **vscode-extensions.txt**: List of installed VSCode extensions

### wsl
Configuration for WSL (Windows Subsystem for Linux)
- **vimrc.txt**: Vim configuration
- **zshrc.txt**: Zsh configuration
- **tmux.conf**: tmux configuration
- **starship.toml**: Starship theme used in WSL (adds a tmux segment compared with the Windows copy)
- **yazi/**:
  - **keymap.toml**: Yazi file manager keymap
  - **theme.toml**: Yazi file manager theme
  - **init.lua**: Yazi init script
  - **package.toml**: Yazi plugin manifest

## Usage

Copy the relevant files to their target paths:

```bash
# Example: apply starship configuration (Windows)
cp starship/starship.toml ~/.config/starship.toml

# Example: apply starship configuration (WSL)
cp wsl/starship.toml ~/.config/starship.toml

# Example: apply WSL zsh configuration
cp wsl/zshrc.txt ~/.zshrc

# Example: apply WSL tmux configuration
cp wsl/tmux.conf ~/.tmux.conf

# Example: apply VSCode configuration
cp windows/vscode/setting.json ~/AppData/Roaming/Code/User/settings.json
cp windows/vscode/keybindings.json ~/AppData/Roaming/Code/User/keybindings.json

# Example: apply PowerShell profile
cp windows/pwsh/profile.ps1 ~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1

# Example: apply GVim configuration
cp windows/gvim/vimrc.txt ~/_vimrc
cp windows/gvim/gvimrc.txt ~/_gvimrc
```

## Tool Dependencies

- [fastfetch](https://github.com/fastfetch-cli/fastfetch) - Lightweight system information tool
- [starship](https://starship.rs/) - Cross-platform shell prompt
- [Yazi](https://github.com/sxyazi/yazi) - Terminal file manager written in Rust
- [tmux](https://github.com/tmux/tmux) - Terminal multiplexer
- [lsd](https://github.com/lsd-rs/lsd) - `ls` replacement (aliased in the PowerShell profile)
- Vim/gvim - Text editor
- VSCode - Cross-platform code editor
- Zsh - Z shell

## Note

`SENSENOVA_API_KEY` in `wsl/zshrc.txt` is a redacted placeholder; fill in the real value after restoring. No secrets are stored in this repository.

## License

The configuration files in this repository are for personal use and learning/exchange only.
