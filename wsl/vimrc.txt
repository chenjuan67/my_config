" ========== 基础设置 ==========
set number
set relativenumber
set shiftwidth=4

" ========== 光标形状 ==========
let &t_SI = "\e[6 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"
augroup vimrc_cursor_shape
  autocmd!
  autocmd VimEnter * silent !echo -ne "\e[2 q"
  autocmd InsertLeave * silent !echo -ne "\e[2 q"
  autocmd InsertEnter * if mode() =~ 'r' | silent !echo -ne "\e[4 q" | endif
augroup END

let g:loaded_matchparen = 1
inoremap jk <Esc>l
filetype plugin indent on
syntax on

set ttimeoutlen=20
set cursorline
let mapleader = " "

" ========== 剪贴板 ==========
set clipboard=unnamedplus
let g:clipboard = {
    \ 'name': 'win32yank',
    \ 'copy': {
    \   '+': '/usr/local/bin/win32yank.exe -i --crlf',
    \   '*': '/usr/local/bin/win32yank.exe -i --crlf',
    \ },
    \ 'paste': {
    \   '+': '/usr/local/bin/win32yank.exe -o --lf',
    \   '*': '/usr/local/bin/win32yank.exe -o --lf',
    \ },
    \ 'cache_enabled': 0,
    \ }

" ========== 搜索 ==========
set hlsearch
set ignorecase
set smartcase
nnoremap H ^
nnoremap L $

" ========== 窗口跳转 ==========
nnoremap <leader>h <C-w>h
nnoremap <leader>l <C-w>l

" ========== 快捷键 ==========
nnoremap J 5j
vnoremap J 5j
nnoremap K 5k
vnoremap K 5k

nnoremap <leader>j 15jzz
vnoremap <leader>j 15jzz

nnoremap <leader>k 15kzz
vnoremap <leader>k 15kzz

nnoremap <leader>s :w<CR>

" ========== EasyMotion ==========
set timeoutlen=500
nmap <leader>, <Plug>(easymotion-w)
nmap <leader>i <Plug>(easymotion-b)
let g:EasyMotion_keys ='jkluiophynm,asdfgwert'
hi EasyMotionTarget ctermfg=red cterm=bold
hi EasyMotionTarget2First ctermfg=yellow cterm=bold
hi EasyMotionTarget2Second ctermfg=green cterm=bold
hi EasyMotionShade ctermfg=darkgray

" ========== 插件 (合并为一处) ==========
call plug#begin('~/.vim/plugged')
" 其他
Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-commentary'
Plug 'itchyny/lightline.vim'
Plug 'easymotion/vim-easymotion'
Plug 'tpope/vim-surround'
call plug#end()

" ========== auto-pairs ==========
" 不让 auto-pairs 接管 <CR>，交给下面的 cr_handler 处理括号内回车
let g:AutoPairsMapCR = 0

" ========== 原生补全（无语义补全）==========
" <C-n>/<C-p> 补当前缓冲区出现过的词；菜单可见时 Tab/S-Tab 切换，回车确认
set completeopt=menuone,noinsert

inoremap <silent><expr> <TAB>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <silent><expr> <S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"

" Enter：补全确认 > 括号展开 (仅 C/C++) > 普通换行
function! s:should_expand_bracket() abort
  if index(['c', 'cpp', 'objc', 'objcpp'], &filetype) < 0
    return 0
  endif
  let line = getline('.')
  let col = col('.') - 1
  if col <= 0 || col >= len(line)
    return 0
  endif
  let before = strpart(line, col - 1, 1)
  let after  = strpart(line, col, 1)
  return (before == '(' && after == ')')
        \ || (before == '{' && after == '}')
        \ || (before == '[' && after == ']')
endfunction

" 把 (|) 拆成三行：开括号行 / 缩进好的空行(光标停这) / 闭括号行
function! ExpandBracket() abort
  let lnum   = line('.')
  let line   = getline(lnum)
  let col    = col('.') - 1
  let head   = strpart(line, 0, col)
  let tail   = strpart(line, col)
  let indent = matchstr(line, '^\s*')
  let inner  = indent . repeat(' ', shiftwidth())
  call setline(lnum, head)
  call append(lnum, [inner, indent . tail])
  call cursor(lnum + 1, len(inner) + 1)
  return ''
endfunction

function! s:cr_handler() abort
  if pumvisible()
    return "\<C-y>"
  endif
  if s:should_expand_bracket()
    " 用 <C-r>= 调函数做行拆分，这样不会丢掉插入模式
    return "\<C-r>=ExpandBracket()\<CR>"
  endif
  return "\<CR>"
endfunction
inoremap <silent><expr> <CR> <SID>cr_handler()


" ========== 补全菜单配色 ==========
hi Pmenu ctermbg=235 ctermfg=white
hi PmenuSel ctermbg=24 ctermfg=white
hi PmenuSbar ctermbg=238
hi PmenuThumb ctermbg=24
nnoremap <BS> <<
nnoremap <leader>q :q!<CR>
set scrolloff=5
command! Q q!
"=================lightline=================
set laststatus=2
let g:lightline = {
      \ 'colorscheme': 'wombat',
      \ }

set shortmess+=IWa
set noshowmode          
set noshowcmd           
