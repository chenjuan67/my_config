# ============================================================
# 0. 自动进入 tmux（放最前面：外层 shell 立刻 exec，省掉一次完整初始化）
#    已在 tmux 内 / stdin 不是终端时跳过；临时要裸 shell 用 TMUX_AUTOSTART_SKIP=1 zsh
# ============================================================
# if [[ -z "$TMUX" && -z "$TMUX_AUTOSTART_SKIP" && -t 0 ]] && command -v tmux >/dev/null 2>&1; then
#   exec tmux new-session -A -s main
# fi

# ============================================================
# 1. 环境变量与编辑器 (提前设置，供后续工具使用)
# ============================================================
export EDITOR="vim"
export VISUAL="vim"
export MANPAGER="vim -R -c 'set ft=man' -"
# export LANG=en_US.UTF-8  # 如有需要可取消注释

# ============================================================
# 2. Conda 初始化 (提前加载，确保 PATH 正确)
# ============================================================
# 直接 source conda.sh：和 hook 输出等价，但不用每次启动都起一个 python 进程
if [ -f "/home/chenjuan/miniconda3/etc/profile.d/conda.sh" ]; then
    . "/home/chenjuan/miniconda3/etc/profile.d/conda.sh"
else
    export PATH="/home/chenjuan/miniconda3/bin:$PATH"
fi

# ============================================================
# 3. NVM (建议保持现状，若启动慢再考虑懒加载)
# ============================================================
export NVM_DIR="$HOME/.nvm"
# 懒加载：node/npm 直接从已装版本的 bin 目录取，只有真正调用 nvm 时才 source nvm.sh
local -a _nvm_bins
_nvm_bins=("$NVM_DIR"/versions/node/*/bin(N-On))
[ -n "$_nvm_bins" ] && path=("$_nvm_bins[1]" $path)
unset _nvm_bins
nvm() {
  unfunction nvm 2>/dev/null
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  nvm "$@"
}

# ============================================================
# 4. Zsh Vim 模式与光标形状
# ============================================================
bindkey -v
export KEYTIMEOUT=20
bindkey -M viins 'jk' vi-cmd-mode
bindkey -M vicmd 'H' beginning-of-line
bindkey -M vicmd 'L' end-of-line

# 使用 add-zsh-hook 避免覆盖 Starship 的 precmd
autoload -Uz add-zsh-hook

_zsh_vi_cursor() {
  case $KEYMAP in
    vicmd)      echo -ne '\e[2 q' ;;  # 方块
    viins|main) echo -ne '\e[6 q' ;;  # 竖线
  esac
}
zle -N zle-keymap-select _zsh_vi_cursor
zle -N zle-line-init _zsh_vi_cursor
add-zsh-hook precmd _zsh_vi_cursor

# 退出 zsh 时恢复终端默认光标
_restore_cursor() { echo -ne '\e[0 q' }
add-zsh-hook zshexit _restore_cursor

# ============================================================
# 5. 别名
# ============================================================
alias d2u="dos2unix"
# 加载 Oh My Zsh 的插件
# export ZSH="$HOME/.oh-my-zsh"
#plugins=(git zsh-syntax-highlighting)
#source $ZSH/oh-my-zsh.sh
# ============================================================
# 6. CLI 工具初始化
# ============================================================
eval "$(zoxide init zsh)"
eval "$(direnv hook zsh)"
eval "$(starship init zsh)"

# ============================================================
# 7. Yazi 文件管理器包装函数
# ============================================================
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

function p() {
	local tmp="$(mktemp -t "pet-cmd.XXXXXX")"
	"$HOME/.local/bin/pet-yazi" --cmd-file="$tmp" "$@"
	local ret=$?
	if [ -s "$tmp" ]; then
		local mode=""
		IFS= read -r mode < "$tmp"
		local cmd="$(tail -n +2 "$tmp")"
		rm -f "$tmp"
		if [ "$mode" = "EXEC" ]; then
			print -s -- "$cmd"
			eval "$cmd"
			return $?
		else
			print -z -- "$cmd"
			return 0
		fi
	fi
	rm -f "$tmp"
	return $ret
}

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
# export PATH="$HOME/.fzf/bin:$PATH"
# Clash 代理：WSL 是 mirrored 网络模式，Windows 的 127.0.0.1 就是这里的 127.0.0.1
# 端口探不通（Clash 没开）就不设置，避免所有网络命令卡在死代理上
if zmodload -F zsh/net/tcp b:ztcp 2>/dev/null && ztcp 127.0.0.1 7897 2>/dev/null; then
  ztcp -c $REPLY
  export http_proxy="http://127.0.0.1:7897"
  export https_proxy="$http_proxy"
  export all_proxy="$http_proxy"
fi
alias vz='vim ~/.zshrc'
alias sz='source ~/.zshrc'
alias ls='lsd'
alias l='ls -l'      # 长格式
alias la='ls -a'     # 显示所有文件（包括隐藏文件）
alias lla='ls -la'   # 长格式并显示所有文件
alias lt='ls --tree' # 树状图显示

alias yz="yazi"
alias cal="ncal -C"
alias zj="zellij"
alias ex="explorer.exe ."

alias lg='lazygit'
alias gst='git status'
alias ga='git add'
alias gc='git commit -m'
alias gp='git push'
alias gl='git pull'
alias cx='chmod +x'
export PATH="$HOME/.local/bin:$PATH"
#export RUSTUP_DIST_SERVER=https://mirrors.tuna.tsinghua.edu.cn/rustup
#export RUSTUP_UPDATE_ROOT=https://mirrors.tuna.tsinghua.edu.cn/rustup
#export RUSTUP_DIST_SERVER=https://mirrors.tuna.tsinghua.edu.cn/rustup
#export RUSTUP_UPDATE_ROOT=https://mirrors.tuna.tsinghua.edu.cn/rustup/rustup
alias zv='EDITOR=vim zellij action edit-scrollback'

alias tv='tmux capture-pane -p -S - | vim -'
log() { "$@" &> a.log; }
alias cls='clear'
alias ns='nvidia-smi'
alias wns='watch -n 1 nvidia-smi'
alias mywc='/mnt/e/winc/winc.exe --wsl "$WSL_DISTRO_NAME" "$PWD"'
alias rosweb='nohup ros2 launch /home/chenjuan/ros_project/web.launch.py > /tmp/rosbridge.log 2>&1 &'
# mimocode
export PATH=/home/chenjuan/.mimocode/bin:$PATH
export CONDA_CHANGEPS1=false
export SENSENOVA_API_KEY="${SENSENOVA_API_KEY:-}"  # 真实 key 不入库
alias ff='fastfetch'
# Go
export PATH=/usr/local/go/bin:$HOME/go/bin:$PATH
export GOPROXY=https://goproxy.cn,direct

# ROS2 Humble
source /opt/ros/humble/setup.zsh
export ROS_DOMAIN_ID=0
export TURTLEBOT3_MODEL=burger
export GAZEBO_MODEL_PATH=$GAZEBO_MODEL_PATH:/home/chenjuan/ros_project/tb3_ws/install/turtlebot3_gazebo/share/turtlebot3_gazebo/models
# export FASTRTPS_DEFAULT_PROFILES_FILE=$HOME/fastdds.xml

# ============================================================
# 8. TurtleBot3 仿真环境
# ============================================================
if [ -f /home/chenjuan/ros_project/tb3_ws/install/setup.zsh ]; then
  source /home/chenjuan/ros_project/tb3_ws/install/setup.zsh
fi

function pet-append() {
  local selected
  selected=$(pet search --query "$LBUFFER") || return
  if [[ -n "$LBUFFER" && "$LBUFFER" != *[[:space:]] ]]; then
    LBUFFER+=" "
  fi
  LBUFFER+="$selected"
  CURSOR=$#LBUFFER
  zle redisplay
}
zle -N pet-append
stty -ixon
bindkey -M viins '^a' pet-append
bindkey -M vicmd '^a' pet-append
setopt interactive_comments
eval "$(register-python-argcomplete3 ros2)"

export MESA_D3D12_DEFAULT_ADAPTER_NAME=NVIDIA
export GALLIUM_DRIVER=d3d12
# export PATH="$HOME/.platformio/penv/bin:$PATH"
