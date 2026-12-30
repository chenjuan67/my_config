set nocompatible
" <Leader> 在定义映射时就展开，必须放在所有映射之前
let mapleader = " "
set background=dark

set number
set relativenumber
set backspace=indent,eol,start

" Insert 模式下 Ctrl+V 粘贴系统剪贴板
inoremap <C-v> <C-r>+
" 注：窗口尺寸/位置、字体、guioptions、F1 呼出菜单等
"     GVim 专属设置已拆分到 ~/_gvimrc
nmap <silent> <leader>c <Plug>CommentaryLine

set encoding=utf-8
" 自动识别中文文件编码（GBK/GB18030/UTF-8 都能正常打开）
set fileencodings=ucs-bom,utf-8,gb18030,gbk,cp936
set nospell
set lazyredraw

set ttyfast

" 关闭响铃
" 注意：noerrorbells 只关"出错响铃"，光标越界、Esc 多按等仍会响；
"       belloff=all 才是彻底静音（:h 'belloff'）。
"       Windows Terminal 的 bellStyle 已是 none，但 Vim 自己发出的 BEL 仍可能响。
set noerrorbells
set novisualbell
set belloff=all

" ========== 终端光标形状 ==========
" 两条独立通道，实测互不覆盖（设置先后顺序也不影响）：
"   1) t_SI / t_SR / t_EI —— DECSCUSR 转义序列，由**终端**绘制光标。
"      Windows Terminal / ConPTY 支持，能画出真正的竖线。
"   2) guicursor —— Vim 自己绘制，走 Console API。Win32 控制台下
"      **只能改光标高度**，没有宽度概念，所以 ver{N}（要求宽度 N%）会被
"      当成高度渲染，结果是一条细下划线而不是竖线。
"      因此终端里以 t_SI 为准，guicursor 作为 GUI / 老 conhost 的兜底。
"
" DECSCUSR 取值：1=闪烁方块 2=稳定方块 3=闪烁下划线 4=稳定下划线 5=闪烁竖线 6=稳定竖线
" 注意：1) t_EI 必须设，否则 t_SI / t_SR 根本不会发送（:h termcap-cursor-shape）。
"       2) t_SI 等要在 termguicolors（或 t_Co=256）之后设置。
"       3) t_te 复位不能漏：Vim 退出后默认不还原光标形状。
"       4) guicursor 用控制台语法，不能带 -Cursor/lCursor 后缀（GUI 专用）。
if has('cursorshape')
  let &t_SI = "\e[6 q"
  let &t_SR = "\e[4 q"
  let &t_EI = "\e[2 q"
  let &t_ti = &t_ti .. "\e[2 q"
  let &t_te = &t_te .. "\e[0 q"
endif

if !has('gui_running')
  set guicursor=n-v-c:block,i-ci:ver25,r-cr:hor30,sm:block
endif

inoremap jk <Esc>l

filetype plugin indent on
syntax on


set ttimeoutlen=20
" 光标行高亮关闭（开启时 catppuccin 会在终端产生异常色块）
"set cursorline
set showcmd

" ========== 剪贴板（与系统互通） ==========
set clipboard=unnamed


" ========== 备份/交换/撤销文件集中存放 ==========
let s:cache = expand('~/vimfiles/.cache')
for s:d in ['backup', 'swap', 'undo']
  if !isdirectory(s:cache . '/' . s:d)
    call mkdir(s:cache . '/' . s:d, 'p')
  endif
endfor
set backupdir^=~/vimfiles/.cache/backup//
set directory^=~/vimfiles/.cache/swap//
set undodir^=~/vimfiles/.cache/undo//
set backup
set undofile

" ========== 搜索 ==========
set hlsearch
set ignorecase
set smartcase
nnoremap H ^
nnoremap L $

" ========== 窗口跳转 ==========
nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l
nnoremap <leader>q :q!<CR>
" ========== 快捷键 ==========
nnoremap J 5j
vnoremap J 5j
nnoremap K 5k
vnoremap K 5k
nnoremap <leader>s :w<CR>

" ========== EasyMotion ==========
set timeoutlen=500
nmap <leader>, <Plug>(easymotion-w)
nmap <leader>i <Plug>(easymotion-b)
let g:EasyMotion_keys = 'jkluiophnm,asdfgwervxc'

hi EasyMotionTarget        ctermfg=red    cterm=bold guifg=#87d75f gui=bold
hi EasyMotionTarget2First  ctermfg=yellow cterm=bold guifg=#87d75f gui=bold
hi EasyMotionTarget2Second ctermfg=green  cterm=bold guifg=#87d75f gui=bold
hi EasyMotionShade         ctermfg=darkgray           guifg=#666666
" ========== vim-plug 自动下载 ==========
let s:plug = expand('~/vimfiles/autoload/plug.vim')
if empty(glob(s:plug))
  silent execute '!curl -fLo ' . shellescape(s:plug) . ' --create-dirs '
    \ . 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

"=================lightline=================
set laststatus=2
let g:lightline = {
      \ 'colorscheme': 'wombat',
      \ }
" ========== 插件 ==========
if filereadable(s:plug)
  call plug#begin('~/vimfiles/plugged')
  Plug 'sheerun/vim-polyglot'
  Plug 'jiangmiao/auto-pairs'
  Plug 'preservim/nerdtree'
  Plug 'tpope/vim-commentary'
  Plug 'itchyny/lightline.vim'
  Plug 'easymotion/vim-easymotion'
  Plug 'tpope/vim-surround'
  call plug#end()
endif

nnoremap <BS> <<
nnoremap <Tab> >>
set scrolloff=5

" 关闭文件信息提示（如 "written"）
set shortmess+=I     
set shortmess+=W      
set shortmess+=a       
set noshowmode          
set noshowcmd           
