" ~/.vimrc - Vim configuration
" Logan Sahagun's Linux Setup

" General settings
set nocompatible              " Use Vim settings, not Vi
syntax on                     " Enable syntax highlighting
filetype plugin indent on     " Enable filetype detection

" UI settings
set number                    " Show line numbers
set relativenumber            " Show relative line numbers
set cursorline                " Highlight current line
set showmatch                 " Highlight matching brackets
set showcmd                   " Show command in bottom bar
set wildmenu                  " Visual autocomplete for command menu
set laststatus=2              " Always show status line

" Search settings
set incsearch                 " Search as characters are entered
set hlsearch                  " Highlight matches
set ignorecase                " Ignore case when searching
set smartcase                 " Unless uppercase is used

" Indentation
set tabstop=4                 " Number of visual spaces per TAB
set softtabstop=4             " Number of spaces in tab when editing
set shiftwidth=4              " Number of spaces for autoindent
set expandtab                 " Tabs are spaces
set autoindent                " Copy indent from current line
set smartindent               " Smart autoindenting

" Performance
set lazyredraw                " Don't redraw while executing macros

" Backup settings
set nobackup                  " Don't create backup files
set noswapfile                " Don't create swap files
set undofile                  " Persistent undo
set undodir=~/.vim/undodir    " Undo directory

" Create undo directory if it doesn't exist
if !isdirectory($HOME."/.vim/undodir")
    call mkdir($HOME."/.vim/undodir", "p", 0700)
endif

" Key mappings
let mapleader = " "           " Set leader key to space

" Quick save and quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>

" Clear search highlighting
nnoremap <leader>h :nohlsearch<CR>

" Better window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Move lines up/down
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==

" Keep visual selection when indenting
vnoremap < <gv
vnoremap > >gv

" Color scheme (using built-in)
colorscheme desert
set background=dark

" Status line
set statusline=%F%m%r%h%w\ [%{&ff}]\ [%Y]\ [%l/%L\ (%p%%)]
