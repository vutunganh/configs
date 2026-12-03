let g:has_plugin_manager = !empty(glob('~/.vim/autoload/plug.vim'))

if g:has_plugin_manager
  call plug#begin()

  " Easy editing
  Plug 'machakann/vim-sandwich'
  Plug 'tpope/vim-commentary'
  Plug 'tommcdo/vim-lion'
  " Additional keybindings
  Plug 'tpope/vim-unimpaired'
  " UI
  Plug 'itchyny/vim-cursorword'
  Plug 'raymond-w-ko/vim-niji'
  " UNIX Helper
  Plug 'tpope/vim-eunuch'
  " Git helper
  Plug 'tpope/vim-fugitive'
  " Wayland clipboard anywhere
  Plug 'jasonccox/vim-wayland-clipboard'
  " Background shell commands
  Plug 'tpope/vim-dispatch'
  " Autocomplete / LSP
  Plug 'prabirshrestha/async.vim'
  Plug 'prabirshrestha/vim-lsp'
  " Javascript
  Plug 'pangloss/vim-javascript'
  " Typescript
  Plug 'leafgarland/typescript-vim'
  Plug 'maxmellon/vim-jsx-pretty'
  " Julia
  Plug 'JuliaEditorSupport/julia-vim'
  " LaTeX
  Plug 'lervag/vimtex'
  " Editor config
  Plug 'editorconfig/editorconfig-vim'
  " Colorscheme
  Plug 'NLKNguyen/papercolor-theme'
  " Jinja (Flask's default templating engine)
  Plug 'lepture/vim-jinja'
  " Rust
  Plug 'rust-lang/rust.vim'
  " Golang
  Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' }

  call plug#end()
endif


""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" > Constants
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let vimDir = '$HOME/.vim'
let &runtimepath .= ',' . vimDir


" > Behaviour
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set scrolloff=5 " lines above/below cursor
set ignorecase  " ignore case when searching
set smartcase   " cooperate with ignorecase
set hidden      " switch buffers without having to save the file being left
set incsearch   " incrementally shows searched pattern
set lazyredraw  " doesn't redraw screen when typing commands
set mouse=a     " mouse in terminal
set noeb        " no error bell
set vb          " visual bell
set t_vb=       " don't flash when scrolling past first/last line
" remember cursor position when reopening a file
autocmd BufReadPost *
      \ if line("'\"") > 1 && line("'\"") <= line("$") |
      \ execute "normal! g'\"" |
      \ endif
runtime macros/matchit.vim " matchit plugin adds html tags matching
set path+=**    " fuzzy find from cwd
set completeopt=menuone,noinsert,noselect,popup
set noswapfile
filetype plugin indent on


" > Editing
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set wildmenu      " better command line completion
set wildmode=full " same as above
set expandtab     " tab insert spaces
set smarttab      " bs deletes a bunch of spaces like a tab
" set tabstop=2   " can't touch this
set shiftwidth=2  " tab size when indenting
set softtabstop=2 " ``tab'' size
set wrap          " wrap lines
" persistent undo
if has('persistent_undo')
  let myUndoDir = expand(vimDir . '/undo')
  call system('mkdir ' . vimDir)
  call system('mkdir ' . myUndoDir)
  let &undodir = myUndoDir
  set undofile
  set undolevels=1000
  set undoreload=1000
end


" > Spell check
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set spelllang+=cs


" > UI
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if !exists("g:syntax_on")
  syntax enable           " enables syntax highlighting
endif
set t_Co=256
set background=light 
colorscheme PaperColor
set number                " shows line number
set showcmd               " shows currently entered command
set laststatus=2          " all windows have status lines
set statusline=\ %f%y%m%r%h\ %w\ L:\ %l\/%L\ C:\ %c
set nohlsearch
set redrawtime=3000     " if a rogue syntax pattern blows the paint budget, give up on it after 3s (was 20s: one bad pattern froze every paint for 20s)
set regexpengine=1      " force the NFA regexp engine: the Go syntax's lookaround patterns force the old backtracking engine, which was sampled doing exponential regtry recursion for 20s+ per paint on this machine
" The Go syntax shipped with both vim and vim-go ends with 'syn sync minlines=500',
" which makes the syntax engine resync up to 500 lines back on every paint. Cap
" that scan: 50/100 lines is plenty for Go and keeps painting cheap on big files.
augroup fast_go_syntax
  autocmd!
  autocmd Syntax go syn sync minlines=50 maxlines=100
augroup end
hi Folded ctermbg=black

if has('gui_running')
  set guifont=Monospace\ 12
endif


" > Keybindings
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
nnoremap 0 ^
nnoremap ^ 0
nnoremap <F5> :make<CR>


" > C++
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" don't indent preprocessor directives
set cindent
set cinkeys-=0#
set indentkeys-=0#
" Don't indent access specifiers (public, private,...)
set cinoptions+=g0
set cinoptions+=N-s


" > Javascript
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if executable('prettier')
  augroup javascript
    autocmd!
    autocmd FileType javascript setlocal formatprg=prettier
    autocmd FileType javascript.jsx setlocal formatprg=prettier
    autocmd FileType typescript setlocal formatprg=prettier\ --parser\ typescript
    autocmd FileType typescript.tsx setlocal formatprg=prettier\ --parser\ typescript
    autocmd FileType html setlocal formatprg=prettier\ --type\ html
    autocmd FileType scss setlocal formatprg=prettier\ --parser\ css
    autocmd FileType css setlocal formatprg=prettier\ --parser\ css
  augroup end
endif


" > Typescript
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
augroup typescript
  autocmd!
  autocmd Filetype typescriptreact set filetype=typescript.tsx
augroup END

" > Python
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
augroup python
  autocmd!
  autocmd FileType python set softtabstop=4 shiftwidth=4
  autocmd FileType python let g:pyindent_open_paren = 'shiftwidth()'
  autocmd FileType python let g:python_indent = {}
  autocmd FileType python let g:python_indent.disable_parentheses_indenting = 0
  autocmd FileType python let g:python_indent.closed_paren_align_last_line = 0
augroup END


""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" > PLUGIN CONFIGS BEGIN HERE
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

if g:has_plugin_manager


" > Vim-lsp
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:lsp_diagnostics_enabled = 1
let g:lsp_document_highlight_enabled = 1
let g:lsp_highlight_references_enabled = 1
let g:asyncomplete_auto_completeopt = 0
" Enable real-time diagnostics
let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_diagnostics_signs_enabled = 1
let g:lsp_diagnostics_virtual_text_enabled = 1
let g:lsp_settings_root_markers = ['.git', 'pyproject.toml', 'package.json', '.gitignore']
let g:lsp_preview_float = 1
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_preview_autoclose = 1
let g:lsp_insert_text_enabled = 1 " Helps with snippet-like completions
let g:lsp_text_edit_enabled = 1
" Debugging
" let g:lsp_log_verbose = 1
" let g:lsp_log_file = expand('~/vim-lsp.log')

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete
  setlocal signcolumn=yes
  if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif
  nmap <buffer> gd <plug>(lsp-definition)
  nmap <buffer> gs <plug>(lsp-document-symbol-search)
  nmap <buffer> gS <plug>(lsp-workspace-symbol-search)
  nmap <buffer> gr <plug>(lsp-references)
  nmap <buffer> gi <plug>(lsp-implementation)
  nmap <buffer> gt <plug>(lsp-type-definition)
  nmap <buffer> <leader>rn <plug>(lsp-rename)
  nmap <buffer> [g <plug>(lsp-previous-diagnostic)
  nmap <buffer> ]g <plug>(lsp-next-diagnostic)
  nmap <buffer> K <plug>(lsp-hover)
  inoremap <PageUp> <C-o>:call lsp#scroll(-4)<CR>
  inoremap <PageDown> <C-o>:call lsp#scroll(4)<CR>

  let g:lsp_format_sync_timeout = 1000
  autocmd! BufWritePre *.rs,*.go call execute('LspDocumentFormatSync')
endfunction

augroup lsp_install
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup end

" > Typescript LSP
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if executable('typescript-language-server')
  augroup lsp_typescript
    autocmd!
    autocmd! User lsp_setup call lsp#register_server({
        \ 'name': 'typescript-language-server',
        \ 'cmd': {server_info->[&shell, &shellcmdflag, 'typescript-language-server --stdio']},
        \ 'root_uri': {server_info->lsp#utils#path_to_uri(lsp#utils#find_nearest_parent_file_directory(lsp#utils#get_buffer_path(), 'tsconfig.json'))},
        \ 'allowlist': ['javascript', 'javascript.jsx', 'typescript', 'typescript.tsx'],
        \ })
  augroup end
endif


" > C/C++ LSP
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if executable('clangd')
  augroup lsp_clangd
    autocmd!
    autocmd! User lsp_setup call lsp#register_server({
          \ 'name': 'clangd',
          \ 'cmd': {server_info->['clangd']},
          \ 'root_uri': {server_info->lsp#utils#path_to_uri(lsp#utils#find_nearest_parent_file_directory(lsp#utils#get_buffer_path(), 'compile_commands.json'))},
          \ 'allowlist': ['c', 'cpp', 'cc', 'objc', 'objcpp'],
          \})
  augroup end
endif


" > Julia LSP
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if executable('julia')
  augroup lsp_julia
    autocmd!
    autocmd User lsp_setup call lsp#register_server({
          \ 'name': 'LanguageServer.jl',
          \ 'cmd': {server_info->[
          \   'julia',
          \   '--startup-file=no',
          \   '--history-file=no',
          \   '--project=' . lsp#utils#find_nearest_parent_file_directory(lsp#utils#get_buffer_path(), 'Project.toml'),
          \   '-e',
          \   '
          \     using LanguageServer;
          \     using Pkg;
          \     import SymbolServer;
          \     import StaticLint;
          \     env_path = dirname(Pkg.Types.Context().env.project_file);
          \     server = LanguageServerInstance(stdin, stdout, env_path);
          \     server.runlinter = true;
          \     run(server);
          \ ']},
          \ 'allowlist': ['julia'],
          \ })
  augroup end
endif


" > Python LSP
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if executable('ty')
  augroup lsp_ty_setup
    autocmd!
    autocmd User lsp_setup call lsp#register_server({
        \ 'name': 'ty',
        \ 'cmd': {server_info->['ty', 'server']},
        \ 'allowlist': ['python'],
        \ 'root_uri': {server_info->lsp#utils#path_to_uri(
        \   lsp#utils#find_nearest_parent_file_directory(
        \     lsp#utils#get_buffer_path(),
        \     ['pyproject.toml', 'ty.toml', '.git']
        \   )
        \ )},
        \ })
  augroup END
endif

" > Go LSP
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if (executable('gopls') || executable(expand('~/go/bin/gopls')))
  augroup lsp_go
    autocmd!
    autocmd User lsp_setup call lsp#register_server({
          \ 'name': 'gopls',
          \ 'cmd': {server_info->executable('gopls') ? ['gopls'] : [expand('~/go/bin/gopls')]},
          \ 'allowlist': ['go'],
          \ 'config': {
          \   'gopls': {
          \     'staticcheck': v:false,
          \     'directoryFilters': ['-build', '-.tools'],
          \     'analyses': {
          \       'unusedparams': v:true,
          \       'shadow': v:true,
          \     },
          \   },
          \ },
          \ })
  augroup end
endif

" > vim-go configuration
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Disable vim-go's LSP features to avoid conflicts with vim-lsp
let g:go_def_mapping_enabled = 0
let g:go_code_completion_enabled = 0
let g:go_gopls_enabled = 0
let g:go_diagnostics_enabled = 0
" Keep vim-go's useful features
let g:go_highlight_types = 1
let g:go_highlight_fields = 1
let g:go_highlight_functions = 1
let g:go_highlight_function_calls = 1
let g:go_highlight_operators = 1
let g:go_highlight_extra_types = 1
let g:go_highlight_build_constraints = 1
let g:go_highlight_generate_tags = 1

" > Rust LSP
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if executable('rust-analyzer')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'rust-analyzer',
        \ 'cmd': ['rust-analyzer'],
        \ 'allowlist': ['rust'],
        \ })
endif

" > Commentary
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
augroup commentary
  autocmd!
  autocmd FileType c setlocal commentstring=//\ %s
  autocmd FileType cpp setlocal commentstring=//\ %s
  autocmd FileType jinja setlocal commentstring={#\ %s\ #}
augroup END


" > vim-jsx-pretty
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:vim_jsx_pretty_colorful_config = 1


" > vim-sandwich
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
runtime macros/sandwich/keymap/surround.vim


" > vimtex
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:vimtex_view_general_viewer='evince'
let g:tex_flavor = 'latex'

endif
