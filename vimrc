" =========================
" General
" =========================

set nocompatible
set encoding=utf-8
set hidden
set history=1000
set undofile
set undodir=~/.vim/undo//

" Keep a reasonable amount of context around the cursor
set scrolloff=5
set sidescrolloff=5

" Faster updates
set updatetime=250
set timeoutlen=500

" =========================
" UI
" =========================

set number
set relativenumber
set showmode
set showcmd
set ruler
set laststatus=2

" Don't show ugly ~ characters past the end of the file
set fillchars=eob:\ 

" Highlight the current line only in the active window
augroup CursorLine
    autocmd!
    autocmd WinEnter * set cursorline
    autocmd WinLeave * set nocursorline
augroup END

" =========================
" Indentation
" =========================

set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set smartindent

" =========================
" Search
" =========================

set ignorecase
set smartcase
set incsearch
set hlsearch

" Clear search highlighting with Esc
nnoremap <Esc> :nohlsearch<CR>

" =========================
" Splits
" =========================

set splitbelow
set splitright

" Move between splits with Ctrl + h/j/k/l
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Resize splits
nnoremap <C-Up>    :resize +2<CR>
nnoremap <C-Down>  :resize -2<CR>
nnoremap <C-Left>  :vertical resize -2<CR>
nnoremap <C-Right> :vertical resize +2<CR>

" =========================
" Buffers
" =========================

" Quickly switch buffers
nnoremap <Tab> :bnext<CR>
nnoremap <S-Tab> :bprevious<CR>

" =========================
" Files
" =========================

" Make current directory follow current file
set autochdir

" =========================
" Editing
" =========================

" Keep selection after indenting
vnoremap < <gv
vnoremap > >gv

" Move selected lines up/down
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Yank to system clipboard
set clipboard=unnamedplus

" =========================
" Misc
" =========================

" Don't create swap files
set noswapfile

" Automatically read files changed outside Vim
set autoread

" Persistent undo
if !isdirectory($HOME . '/.vim/undo')
    call mkdir($HOME . '/.vim/undo', 'p')
endif

