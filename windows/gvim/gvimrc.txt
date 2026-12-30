" ============================================================
" _gvimrc —— 仅 GVim 加载（终端 vim 不会读取本文件）
" 加载顺序：_vimrc 先执行，然后才执行本文件
" 所以这里可以安全覆盖 _vimrc 里的通用设置
" ============================================================

" ---------- 配色 ----------
" 仅 GVim 加载；_vimrc 里已注释掉 colorscheme，终端不加载任何配色
colorscheme catppuccin

" ---------- 窗口尺寸与位置 ----------
set lines=38 columns=120
winpos 673 161

" ---------- 字体 ----------
set guifont=JetBrains_Mono:h16

" ---------- 光标闪烁 ----------
set guicursor+=a:blinkon0

" ---------- 界面精简 ----------
set guioptions-=T   " 去工具栏
set guioptions-=m   " 去菜单栏
set guioptions-=r   " 去右侧滚动条
set guioptions-=L   " 去左侧滚动条

" ---------- 标题栏配色（去白边）----------
" 前提：Windows 11 + Vim 9.2 以上（'go-C' 文档见 :h gui-w32-title-bar）
" go+=C 让标题栏改由 TitleBar / TitleBarNC 高亮组控制，
" 否则它走系统默认的白色标题栏，与深色主题很突兀。
set guioptions+=C

" 标题栏底色与正文一致，文字用主题前景色
hi TitleBar   guibg=#1e1e2e guifg=#cdd6f4
hi TitleBarNC guibg=#1e1e2e guifg=#6c7086

" F1 临时呼出菜单栏（带 <silent> 避免回显命令行）
nnoremap <silent> <F1> :set guioptions+=m<CR>

" ---------- 关闭 GUI 响铃/闪烁 ----------
set noerrorbells
set vb
set t_vb=
