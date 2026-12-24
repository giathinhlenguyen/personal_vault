set nocompatible
syntax on
filetype off                  " required
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
  Plugin 'junegunn/fzf', { 'do': { -> fzf#install()  }  }
  Plugin 'junegunn/fzf.vim'
  Plugin 'ytsuyuzaki/auto-ctags.vim'
  Plugin 'vimtaku/hl_matchit.vim'
  Plugin 'altercation/vim-colors-solarized'
  Plugin 'octol/vim-cpp-enhanced-highlight'
  Plugin 'luochen1990/rainbow'
  Plugin 'ARM9/arm-syntax-vim'
  Plugin 'Yggdroot/indentLine'
  Plugin 'yegappan/taglist'
  Plugin 'vim-python/python-syntax'
  Plugin 'preservim/nerdtree'
  Plugin 'vhda/verilog_systemverilog.vim'
  Plugin 'VundleVim/Vundle.vim'
  Plugin 'itchyny/lightline.vim'
  Plugin 'jiangmiao/auto-pairs'
  Plugin 'junegunn/vim-easy-align'
  Plugin 'MattesGroeger/vim-bookmarks'
  Plugin 'Shougo/unite.vim'
  Plugin 'Konfekt/FastFold'
  Plugin 'preservim/vim-markdown'
  Plugin 'tpope/vim-fugitive'
call vundle#end()            " required
filetype plugin indent on    " required
set omnifunc=syntaxcomplete#Complete
set path+=**

""""""""" END OF VUNDLE """""""""""""""""""""""""
set t_Co=256   " This is may or may not needed.
set lazyredraw
set background=dark
let g:solarized_bold=1
colorscheme solarized
" make vim background transparent
hi Normal guibg=NONE ctermbg=NONE
let g:rainbow_active = 1
let g:rainbow_conf = {
\	'guifgs': ['royalblue3', 'darkorange3', 'seagreen3', 'firebrick'],
\	'ctermfgs': ['brown','Darkblue','darkgreen','darkmagenta','darkcyan','darkred','brown','gray','black','darkmagenta','Darkblue','darkgreen','darkcyan','darkred','red'],
\	'guis': [''],
\	'cterms': [''],
\	'operators': '_,_',
\	'contains_prefix': 'TOP',
\	'parentheses_options': '',
\	'parentheses': ['start=/(/ end=/)/ fold', 'start=/\[/ end=/\]/ fold', 'start=/{/ end=/}/ fold'],
\	'separately': {
\		'*': {},
\		'markdown': {'parentheses_options': 'containedin=markdownCode contained',
\		},
\		'vim': {
\			'parentheses_options': 'containedin=vimFuncBody,vimExecute',
\			'parentheses': ['start=/(/ end=/)/', 'start=/\[/ end=/\]/', 'start=/{/ end=/}/ fold'],
\		},
\		'xml': {
\			'syn_name_prefix': 'xmlRainbow',
\			'parentheses': ['start=/\v\<\z([-_:a-zA-Z0-9]+)(\s+[-_:a-zA-Z0-9]+(\=("[^"]*"|'."'".'[^'."'".']*'."'".'))?)*\>/ end=#</\z1># fold'],
\		},
\		'html': {
\			'parentheses': ['start=/\v\<((script|style|area|base|br|col|embed|hr|img|input|keygen|link|menuitem|meta|param|source|track|wbr)[ >])@!\z([-_:a-zA-Z0-9]+)(\s+[-_:a-zA-Z0-9]+(\=("[^"]*"|'."'".'[^'."'".']*'."'".'|[^ '."'".'"><=`]*))?)*\>/ end=#</\z1># fold'],
\		},
\		'perl': {
\			'syn_name_prefix': 'perlBlockFoldRainbow',
\		},
\	}
\}

let g:indentLine_char_list = ['│','║','╎','┆','┊']
let g:easy_align_ignore_groups = []
" Markdown
let g:vim_markdown_conceal = 0
let g:vim_markdown_conceal_code_blocks = 0
"Fast Fold
nmap zuz <Plug>(FastFoldUpdate)
let g:fastfold_savehook = 1
let g:fastfold_fold_command_suffixes =  ['x','X','a','A','o','O','c','C']
let g:fastfold_fold_movement_commands = [']z', '[z', 'zj', 'zk']
let g:markdown_folding = 1
let g:rst_fold_enabled = 1
let g:vimsyn_folding = 'af'
let g:xml_syntax_folding = 1
let g:javaScript_fold = 1
let g:sh_fold_enabled= 7
let g:zsh_fold_enable = 1
let g:ruby_fold = 1
let g:perl_fold = 1
let g:perl_fold_blocks = 1
let g:r_syntax_folding = 1
let g:fortran_fold=1
let g:clojure_fold = 1
let g:baan_fold=1
let g:lightline = {'colorscheme': 'solarized'}
highlight BookmarkSign ctermbg=NONE ctermfg=160
highlight BookmarkLine term=reverse cterm=reverse ctermfg=7 ctermbg=0 guifg=Black guibg=Yellow
highlight BookmarkAnnotationLine term=reverse cterm=reverse ctermfg=7 ctermbg=0 guifg=Black guibg=Yellow
let g:bookmark_sign = '⚑'
let g:bookmark_highlight_lines = 1
let g:bookmark_manage_per_buffer = 1
let g:bookmark_show_warning = 0
let g:bookmark_show_toggle_warning = 0
let g:bookmark_center = 1
let g:bookmark_display_annotation = 1
let g:bookmark_no_default_key_mappings = 1
nmap <s-f> :BookmarkToggle<CR>
nmap fi :BookmarkAnnotate<CR>
nmap fj :BookmarkNext<CR>
nmap fk :BookmarkPrev<CR>
nmap fl :BookmarkShowAll<CR>
nmap fc :BookmarkClear<CR>
nmap fx :BookmarkClearAll<CR>
call unite#custom#profile('source/vim_bookmarks', 'context', {
	\   'winheight': 13,
	\   'direction': 'botright',
	\   'start_insert': 0,
	\   'keep_focus': 0,
	\   'no_quit': 0,
	\ })

"""""""""""""""""""""""""""""""""""""""""""""""""
let g:verilog_syntax_fold_lst = "class,function,task,interface"
let g:AutoPairs = {'(':')', '[':']', '{':'}',"'":"'",'"':'"', '```':'```', '"""':'"""', "'''":"'''"}
let g:AutoPairsShortcutFastWrap = '<leader>w'
let g:AutoPairsShortcutToggle = '<leader>p'
let g:AutoPairsShortcutBackInsert = '<leader>b'

let g:indentLine_concealcursor = 'inc'
let g:indentLine_conceallevel = 2
let g:indentLine_char = '│'
let g:indentLine_setColors = 0
let g:indentLine_defaultGroup = 'LineNr'
let g:indentLine_color_tty_light=7
let g:indentLine_color_dark=1
let g:indentLine_color_term=239
let g:indentLine_coler_gui = "#616161"

let Tlist_Auto_Update = 1
let Tlist_Use_Right_Window = 1
let Tlist_WinWidth = 50
let Tlist_Process_File_Always = 1
let Tlist_File_Fold_Auto_Close = 1
let tlist_verilog_systemverilog_settings='SystemVerilog;C:classes;f:functions;m:modules;t:tasks;I:interfaces;K:packages;S:struct;T:typedef;i:instances;r:variables'

let NERDTreeWinSize = 45
let NERDTreeShowLineNumbers=1
let g:NERDTreeDirArrowExpandable = '▸'
let g:NERDTreeDirArrowCollapsible = '▾'

let g:netrw_banner = 0
let g:netrw_altv = 1
let g:netrw_browse_split = 4
let g:netrw_liststyle = 4
let g:netrw_winsize = 14
let g:netrw_chgwin = 1
let g:netrw_clipboard = 0
let g:netrw_fastbrowse = 2


autocmd FileType vim setlocal formatoptions-=r formatoptions-=o

let g:verilog_navigate_split="v"

runtime macros/matchit.vim
let g:hl_matchit_enable_on_vim_startup = 1
let g:hl_matchit_speed_level = 1
let g:hl_matchit_hl_groupname = 'Search'

let g:auto_ctags = 1
let g:auto_ctags_tags_args = ['--tag-relative=yes', '--recurse=yes', '--sort=yes', '--extras=+q', '--fields=+i', '-n']
let g:auto_ctags_warn_once = 1
let g:python_recommended_style=0
let g:python_highlight_all=1

let g:fzf_layout = {'up':'~90%', 'window': { 'width': 0.5, 'height': 0.8,'yoffset':0.5,'xoffset': 1.5, 'border': 'bold'  } }
let $FZF_DEFAULT_OPTS = '--layout=reverse --inline-info'
let g:fzf_tags_command = 'ctags --tag-relative=yes --recurse=yes --sort=yes --extras=+q --fields=+i -n'
let g:fzf_vim = {}
let g:fzf_vim.preview_window = []
nnoremap <leader>/ :Rg<CR>
nnoremap <c-s-r> :windo e<CR>
cnoremap <c-j> <down>
cnoremap <c-k> <up>
"""""""""""""""
set autoindent
set cindent
set splitbelow splitright
set number
set relativenumber
set ruler cursorline cursorcolumn
set backspace=indent,eol,start
set completeopt=menuone,longest
set fileformat=unix
set foldlevel=99
set foldmethod=indent
set hlsearch
set laststatus=2
set wildignorecase
set ignorecase
set incsearch
set textwidth=0
set wrapmargin=0
set noswapfile
set nowrap linebreak
set scrolloff=4 sidescrolloff=8
set shortmess+=c

set smartcase

set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2
set smarttab

set formatoptions-=cro
set formatoptions+=2

set updatetime=1000
set wildmenu

nnoremap <leader>i :VerilogFollowInstance<CR>
nnoremap <leader>o :VerilogReturnInstance<CR>
nnoremap <leader>I :VerilogFollowPort<CR>
nnoremap <leader>u :VerilogGotoInstanceStart<CR>
nnoremap <leader>t :Tags<CR>

"Normal mode f_key"
nnoremap <C-s> :wa!<cr>
inoremap <C-s> <esc>:wa!<cr>
nnoremap <leader>cd :lcd %:h<CR>
nnoremap <silent> <F1> :call ToggleCursorGuide()<CR>
nnoremap <s-s><s-v> :call ToggleSystemVerilogFiletype()<CR>
nnoremap <s-t><s-s> :set syntax=transcript<CR>
nnoremap <silent> <F2> :qa!<CR>
nnoremap <silent> <F3> :q!<CR>
nnoremap <silent> <F4> :BTags<CR>
nnoremap <silent> <c-t> :call OpenHorizontalTerminal()<CR>
nnoremap <silent> <s-t> :call OpenVerticalTerminal()<CR>
nnoremap <silent> <F5> :FloatermToggle<CR>
tnoremap <silent> <F5> <C-\><C-n>:FloatermToggle<CR>
nnoremap <F7> :echo expand('%:p')<CR>
nnoremap <silent> <F8> :let _s=@/<bar>:%s/\s\+$//e<bar>:let @/=_s<bar><CR>
nnoremap <silent> <F9>  <ESC>:TlistToggle<CR>
nnoremap <silent> <F10> :set relativenumber<bar>:NERDTreeCWD<bar>:TlistOpen<bar>wincmd h<CR>
nnoremap <leader>. :call MoveWindowToNextTab()<CR>
nnoremap <leader>, :call MoveWindowToPreviousTab()<CR>
nnoremap <space> za
nnoremap <silent> <c-p> :call OpenDvFiles()<CR>
nnoremap <s-l> 10z<right>
nnoremap <s-h> 10z<left>
nnoremap <silent> no :noh<CR>
nnoremap <silent> ≥ :tabn<CR>
nnoremap <silent> ≤ :tabp<CR>
nnoremap <silent> . :tabn<CR>
nnoremap <silent> , :tabp<CR>
nnoremap <silent> <tab> :tabn<CR>
nnoremap <silent> <s-tab> :tabp<CR>
nnoremap <silent> <leader>re :call CycleLineNumbers() <CR>
nnoremap <silent> zz :call ToggleFoldLevel()<CR>
nnoremap <silent> fg      :tabe <cfile><CR><c-w>x<c-w>w
nnoremap <silent> fv      :vsplit<CR>gf
nnoremap <silent> <leader>mm <ESC>:call ToggleMouse()<CR>
"nnoremap * *N
"nnoremap # #N
nnoremap <silent> gr yiw:Rg <c-r>"<CR>
nnoremap <silent> i :set cursorline!<CR>i
nnoremap <silent> fl0 :set foldlevel=0<CR>
nnoremap <silent> fl1 :set foldlevel=1<CR>
nnoremap <silent> fl2 :set foldlevel=2<CR>
nnoremap <silent> fl3 :set foldlevel=3<CR>
nnoremap <silent> fl4 :set foldlevel=4<CR>
nnoremap <silent> <leader>wd :call ToggleLineWrap()<CR>
nnoremap <silent> tt :Tags<CR>
nnoremap <silent> te :tabe<CR>
nnoremap <silent> ss :split<CR><C-w>w
nnoremap <silent> sv :vsplit<CR>
nnoremap < <c-w>5<
nnoremap > <c-w>5>
nnoremap <s-w> 5w
nnoremap <expr> j MoveDisplayDown()
nnoremap <expr> k MoveDisplayUp()
"Insert mode f_key"
"inoremap <silent> stp stp xA, xB, [sp, #-16]!
"inoremap <silent> ldp ldp xA, xB, [sp], #16
inoremap <silent> <F1> <ESC>:call ToggleCursorGuide()<CR>i
inoremap <silent> <F2> <ESC>:qa!<CR>
inoremap <silent> <F3> <ESC>:q!<CR>
inoremap <silent> <F4> <ESC>:wa <bar> :BTags<CR>
inoremap          <F7> <ESC>:echo expand('%:p')<CR>
inoremap <silent> <F9>  <ESC>:TlistToggle<CR>
inoremap <silent> <F10> <ESC>:NERDTreeToggle<CR>
inoremap <silent> jj  <ESC><right>:set cursorline cursorcolumn<CR>
" UVM shortcut
autocmd Filetype verilog_systemverilog inoremap <buffer> <leader>bg begin<CR>end<ESC><S-o>
autocmd Filetype verilog_systemverilog inoremap <buffer> <c-b> begin<CR>end<ESC><S-o>
autocmd Filetype verilog_systemverilog inoremap <buffer> <leader>cs case<CR>default:<CR><bs><bs>endcase
"autocmd Filetype verilog_systemverilog inoremap <buffer> <leader>fu <esc>vbyifunction<space><esc>oendfunction<space>:<space><esc>pkA();<esc>hi
autocmd Filetype verilog_systemverilog inoremap <buffer> <c-f> <esc>vbyifunction<space><esc>oendfunction<space>:<space><esc>pkA()<esc>i
autocmd Filetype verilog_systemverilog inoremap <buffer> ucd uvm_config_db
autocmd Filetype verilog_systemverilog inoremap <buffer> gfn get_full_name()
autocmd Filetype verilog_systemverilog inoremap <buffer> gtn get_type_name()

vnoremap // y/\V<C-R>=escape(@",'/\')<CR><CR>'")N<CR>
xnoremap <silent> <C-i><C-i> g<C-a>
tnoremap <silent> <F2> <c-w><s-n>:qa!<CR>
tnoremap <silent> <c-r> bash<CR>
tnoremap <silent> <F3> <c-w>:q!<CR>
tnoremap <silent> ≥ <c-w>:tabn<CR>
tnoremap <silent> ≤ <c-w>:tabp<CR>
tnoremap <silent> <leader>j  <C-w>j
tnoremap <silent> <leader>h  <C-w>h
tnoremap <silent> <leader>k  <C-w>k
tnoremap <silent> <leader>l  <C-w>l
map <Leader>y <Plug>(operator-poweryank-osc52)

nnoremap <silent> sh :<C-u>call <SID>JumpWithWrap('h', 'l')<CR>
nnoremap <silent> sj :<C-u>call <SID>JumpWithWrap('j', 'k')<CR>
nnoremap <silent> sk :<C-u>call <SID>JumpWithWrap('k', 'j')<CR>
nnoremap <silent> sl :<C-u>call <SID>JumpWithWrap('l', 'h')<CR>
nnoremap <c-r> :ReloadVim<CR>

nnoremap <silent> <left>  :<C-u>call <SID>JumpWithWrap('h', 'l')<CR>
nnoremap <silent> <down>  :<C-u>call <SID>JumpWithWrap('j', 'k')<CR>
nnoremap <silent> <up>    :<C-u>call <SID>JumpWithWrap('k', 'j')<CR>
nnoremap <silent> <right> :<C-u>call <SID>JumpWithWrap('l', 'h')<CR>

tnoremap <silent> sh <c-w>:<C-u>call <SID>JumpWithWrap('h', 'l')<CR>
tnoremap <silent> sj <c-w>:<C-u>call <SID>JumpWithWrap('j', 'k')<CR>
tnoremap <silent> sk <c-w>:<C-u>call <SID>JumpWithWrap('k', 'j')<CR>
tnoremap <silent> sl <c-w>:<C-u>call <SID>JumpWithWrap('l', 'h')<CR>

function! s:GotoNextWindow( direction, count )
  let l:prevWinNr = winnr()
  execute a:count . 'wincmd' a:direction
  return winnr() != l:prevWinNr
endfunction

function! s:JumpWithWrap( direction, opposite )
  if ! s:GotoNextWindow(a:direction, v:count1)
    call s:GotoNextWindow(a:opposite, 999)
  endif
endfunction

nnoremap <silent> <C-w>h :<C-u>call <SID>JumpWithWrap('h', 'l')<CR>
nnoremap <silent> <C-w>j :<C-u>call <SID>JumpWithWrap('j', 'k')<CR>
nnoremap <silent> <C-w>k :<C-u>call <SID>JumpWithWrap('k', 'j')<CR>
nnoremap <silent> <C-w>l :<C-u>call <SID>JumpWithWrap('l', 'h')<CR>
nnoremap <silent> <C-w><Left> :<C-u>call <SID>JumpWithWrap('h', 'l')<CR>
nnoremap <silent> <C-w><Down> :<C-u>call <SID>JumpWithWrap('j', 'k')<CR>
nnoremap <silent> <C-w><Up> :<C-u>call <SID>JumpWithWrap('k', 'j')<CR>
nnoremap <silent> <C-w><Right> :<C-u>call <SID>JumpWithWrap('l', 'h')<CR>

tnoremap <silent> <c-p> <c-w>w:Files<CR>
tnoremap <silent> <c-w><ESC> <c-w><s-n>

let g:is_vertical_terminal=0
let g:is_horizontal_terminal=0
function! OpenVerticalTerminal()
  let g:is_vertical_terminal=1
  let g:is_horizontal_terminal=0
  set termwinsize=""
  execute "vertical botright terminal"
  set ft=vim
endfunc
function! OpenHorizontalTerminal()
  let g:is_vertical_terminal=0
  let g:is_horizontal_terminal=1
  set termwinsize=13x0
  execute "botright terminal"
  set ft=vim
  set winfixheight
  set winfixwidth
endfunction
cnoreabbrev <expr> vt getcmdtype() == ":" && getcmdline() == 'vt' ? 'call OpenVerticalTerminal()' : 'vt'
cnoreabbrev <expr> ht getcmdtype() == ":" && getcmdline() == 'ht' ? 'call OpenHorizontalTerminal()' : 'ht'
cnoreabbrev <expr> vd getcmdtype() == ":" && getcmdline() == 'vd' ? 'vert diffsplit' : 'vd'


autocmd WinEnter    * setlocal cursorline cursorcolumn
autocmd WinLeave    * setlocal nocursorline nocursorcolumn
autocmd BufWinEnter * call ToggleCursorGuide()
"autocmd BufEnter    * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif
"autocmd BufEnter    * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif
"autocmd BufWinEnter * if getcmdwintype() == '' | silent NERDTreeMirror | endif

au BufReadPost * if line("'\"") > 0 && line("'\"") <= line("$") | exe "normal g'\"" | endif

"select lines then press Shift + 3 (#)
let Comment_1 ='#'
let Comment_2 ='//'
let Comment_3 = '"'
let Comment_4 = '--'
let Comment_5 = ';'
let Comment_6 = '#'
let Comment_7 = '@'
autocmd Filetype python                   xnoremap # :norm 0i<C-r>=Comment_6<CR><CR>
autocmd Filetype sh                       xnoremap # :norm 0i<C-r>=Comment_6<CR><CR>
autocmd Filetype csh                      xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype tcl                      xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype list                     xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype perl                     xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype verilog                  xnoremap # :norm 0i<C-r>=Comment_2<CR><CR>
autocmd Filetype vim                      xnoremap # :norm 0i<C-r>=Comment_3<CR><CR>
autocmd Filetype asm                      xnoremap # :norm 0i<C-r>=Comment_5<CR><CR>
autocmd Filetype ld                       xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype dosbatch                 xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype pov                      xnoremap # :norm 0i<C-r>=Comment_4<CR><CR>
autocmd Filetype cpp                      xnoremap # :norm 0i<C-r>=Comment_2<CR><CR>
autocmd Filetype fortran                  xnoremap # :norm 0i<C-r>=Comment_2<CR><CR>
autocmd Filetype conf                     xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype cpf                      xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype upf                      xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype make                     xnoremap # :norm 0i<C-r>=Comment_1<CR><CR>
autocmd Filetype arm                      xnoremap # :norm 0i<C-r>=Comment_7<CR><CR>
autocmd Filetype verilog_systemverilog    xnoremap # :norm 0i<C-r>=Comment_2<CR><CR>
autocmd Filetype unite          nnoremap <ESC> <Plug>(unite_exit)

"Auto detect filetype

au BufNewFile,BufRead,BufReadPost *json                       set foldmethod=syntax
au BufNewFile,BufRead,BufReadPost *epy                                              call SetSystemVerilogFiletype()
au BufNewFile,BufRead,BufReadPost *.sv.bk,*.svh.bk,*.sv,*.svh,*.v,*.V                   call SetSystemVerilogFiletype()
augroup thinhl_python_indent
  autocmd!
  autocmd FileType python setlocal expandtab tabstop=2 softtabstop=2 shiftwidth=2
  autocmd BufNewFile,BufRead *.xlat,*.spy,avp,post_install_script.py setfiletype python
augroup END
au BufNewFile,BufRead,BufReadPost *.module,*.cmd,*.csh,*.ptsc,*.cpf,*.dat,*.ptsc,*.cntl set  filetype=csh
au BufNewFile,BufRead,BufReadPost *ncverilog,*.aliases,*.lib,config.fish                set  filetype=csh
au BufNewFile,BufRead,BufReadPost *.sh                                                  set  filetype=bash
au BufNewFile,BufRead,BufReadPost *.c,*.cpp,*.h,*.rdl                                         set  filetype=cpp
au BufNewFile,BufRead,BufReadPost *.lst,*.s,*.S,*.disass,*.disass.gz                    set  filetype=arm
au BufNewFile,BufRead,BufReadPost *.inc,*.src,*.knobs,*.knobsrc,*.dis,*.map,*.tbt       set  filetype=asm
au BufNewFile,BufRead,BufReadPost *.knobs,*.knobsrc                                     call SetAssemblyFiletype()
au BufNewFile,BufRead,BufReadPost *.pl,*.cfg                                            set  filetype=perl
au BufNewFile,BufRead,BufReadPost *.tcl,*.pt                                            set  filetype=tcl
au BufNewFile,BufRead,BufReadPost *.result                                              set  filetype=vim
au BufNewFile,BufRead,BufReadPost *.vhd                                                 set  filetype=vhdl
au BufNewFile,BufRead,BufReadPost *.html                                                set  filetype=html
au BufNewFile,BufRead,BufReadPost Makefile,*.make                                       set  filetype=make
au BufNewFile,BufRead,BufReadPost *.log                                                 set  filetype=log
au BufNewFile,BufRead,BufReadPost *.tlist                                               call SetAssemblyFiletype()
au BufNewFile,BufRead,BufReadPost *.regr                                                call SetAssemblyFiletype()
au BufNewFile,BufRead,BufReadPost taglist                                               set  number foldlevel=1
au BufNewFile,BufRead,BufReadPost *.note                                                set  filetype=bash

au BufReadPost *lister*                                    set syntax=lister
au BufReadPost *.log*                                      set syntax=transcript
au BufReadPost *.trace                                     set syntax=trace

function! SetAssemblyFiletype()
  set filetype=asm
  xnoremap # :norm 0i<C-r>=Comment_2<CR><CR>
endfunction

function! SetSystemVerilogFiletype()
  set syntax=verilog_systemverilog
  set filetype=verilog_systemverilog
  set foldmethod=syntax
  set foldlevel=99
  call rainbow_main#load()
endfunction

function! ToggleLineWrap()
  if !&wrap
    set wrap
    set whichwrap+=h,l
  else
    set nowrap
    set whichwrap-=h,l
  endif
endfunction

let g:enable_mouse = 0
function! ToggleMouse()
  if g:enable_mouse ==0
    set mouse=a
    echo 'Enable Mouse'
    let g:enable_mouse=1
  else
    set mouse=i
    echo 'Disable Mouse'
    let g:enable_mouse=0
  endif
endfunction

let g:mcl = 1
function! ToggleCursorGuide()
if g:mcl == 1
  set cursorline
  set cursorcolumn
  let g:mcl=0
else
  set cursorline!
  set cursorcolumn!
  let g:mcl=0
endif
endfunction

let g:autofold=0
function! ToggleFoldLevel()
    if g:autofold==0
        set foldlevel=99
        let g:autofold=1
    else
        set foldlevel=1
        let g:autofold=0
    endif
endfunction


let g:is_verilog_systemverilog = 0
function! ToggleSystemVerilogFiletype()
  if g:is_verilog_systemverilog == 1
    set filetype=systemverilog
  call rainbow_main#load()
    let g:is_verilog_systemverilog = 0
  else
    call SetSystemVerilogFiletype()
    let g:is_verilog_systemverilog = 1
  endif
endfunction

let g:set_number = 1
let g:set_relative = 1
function! CycleLineNumbers()
  if g:set_number == 0
    set norelativenumber number
    let g:set_number = 1
    let g:set_relative = 0
  else
    if g:set_relative == 0
      set relativenumber number
      let g:set_relative = 1
      let g:set_number = 1
    else
      set norelativenumber nonumber
      let g:set_relative = 0
      let g:set_number = 0
    endif
  endif
endfunction

function Tapi_Open(bufnum, arglist)
    if len(a:arglist) == 1
      if g:is_vertical_terminal==1 && g:is_horizontal_terminal==0
        execute "vertical leftabove drop" a:arglist[0]
      elseif g:is_vertical_terminal==0 && g:is_horizontal_terminal==1
        execute "vertical leftabove drop" a:arglist[0]
        execute "wincmd L"
        execute "wincmd p"
        execute "wincmd J"
        execute "wincmd p"
        execute "wincmd ="
      endif
    elseif len(a:arglist) == 2
        execute a:arglist[1] . "wincmd w"
        execute "edit" a:arglist[0]
    endif
endfunc
function! MoveWindowToPreviousTab()
  "there is only one window
  if tabpagenr('$') == 1 && winnr('$') == 1
    return
  endif
  "preparing new window
  let l:tab_nr = tabpagenr('$')
  let l:cur_buf = bufnr('%')
  if tabpagenr() != 1
    close!
    if l:tab_nr == tabpagenr('$')
      tabprev
    endif
    vert topleft split
  else
    close!
    exe "0tabnew"
  endif
  "opening current buffer in new window
  exe "b".l:cur_buf
endfunc

function! MoveWindowToNextTab()
  "there is only one window
  if tabpagenr('$') == 1 && winnr('$') == 1
    return
  endif
  "preparing new window
  let l:tab_nr = tabpagenr('$')
  let l:cur_buf = bufnr('%')
  if tabpagenr() < tab_nr
    close!
    if l:tab_nr == tabpagenr('$')
      tabnext
    endif
    vert top split
  else
    close!
    tabnew
  endif
  "opening current buffer in new window
  exe "b".l:cur_buf
endfunc

let g:scroll_down = 1
function! MoveDisplayDown()
    if strpart(getline('.'), col('.')) =~ '^\s*$'
        let g:scroll_down = 1
        return "\<CR>"
    else
        let g:scroll_down = 0
        return "gj"
    endif
endfunction

function! MoveDisplayUp()
    if g:scroll_down
        return "k"
    else
        return "gk"
    endif
endfunction

xmap ga <Plug>(EasyAlign)
nmap ga <Plug>(EasyAlign)

" ---------------------------------------------------------------------------
" Project paths and personal configuration files
" Bash owns PROJECTS_HOME, SCRIPTS_HOME and AVP_HOME. Vim only
" consumes them; set or change their values in ~/.bashrc, never here.
" ---------------------------------------------------------------------------
let g:projects_home = exists('$PROJECTS_HOME') ? $PROJECTS_HOME : ''
let g:scripts_home = exists('$SCRIPTS_HOME') ? $SCRIPTS_HOME : ''
let g:personal_paths = {
      \ 'bashrc': expand('~/.bashrc'),
      \ 'inputrc': expand('~/.inputrc'),
      \ 'screenrc': expand('~/.screenrc'),
      \ 'gitconfig': expand('~/.gitconfig'),
      \ 'ctags': expand('~/.ctags'),
      \ 'template': expand('~/.vim/01_templates/template.md'),
      \ }

function! s:OpenFiles(directory) abort
  if !isdirectory(a:directory)
    echoerr 'Directory not found: ' . a:directory
    return
  endif
  execute 'Files ' . fnameescape(a:directory)
endfunction

function! s:AvpRoot() abort
  if exists('$AVP_HOME') && isdirectory($AVP_HOME)
    return $AVP_HOME
  endif
  echoerr 'AVP_HOME is not set to a valid directory'
  return ''
endfunction

function! s:OpenAvpFiles(relative_path) abort
  let l:root = s:AvpRoot()
  if !empty(l:root)
    call s:OpenFiles(l:root . a:relative_path)
  endif
endfunction

function! s:EditPersonalFile(key, bang) abort
  let l:path = get(g:personal_paths, a:key, '')
  if empty(l:path)
    echoerr 'Unknown personal file: ' . a:key
    return
  endif
  execute (a:bang ? 'split ' : 'vsplit ') . fnameescape(l:path)
endfunction

let g:main_dir = getcwd()
let g:my_current_path = getcwd()
function! OpenDvFiles()
  let g:my_current_path = system('pwd')
  let g:my_current_path = substitute(g:my_current_path, '\n', '', '')
  if stridx(g:my_current_path, 'dv/lib/Subsystems') >=0
    if ((stridx(g:my_current_path, 'domino_fe') != -1) ||
      \ (stridx(g:my_current_path, 'kestrel_fe') != -1)) &&
      \  (stridx(g:my_current_path, 'p4') < 0)
      let g:sub_dvlib = system('pwd | cut -d/ -f1-10')
      let g:sub_dvlib = substitute(g:sub_dvlib, '\n', '', '')
    else
      let g:sub_dvlib = system('pwd | cut -d/ -f1-11')
      let g:sub_dvlib = substitute(g:sub_dvlib, '\n', '', '')
    endif
    execute "cd ".g:sub_dvlib
    execute "Files"
  else
    execute "Files"
  endif
endfunction


function! s:OpenSvCpuFiles()
  let g:my_current_path = system('pwd')
  let g:my_current_path = substitute(g:my_current_path, '\n', '', '')
  if ((stridx(g:my_current_path, 'domino_fe') != -1) ||
    \ (stridx(g:my_current_path, 'kestrel_fe') != -1)) &&
    \  (stridx(g:my_current_path, 'p4') < 0)
    let g:main_dir = system('pwd | cut -d/ -f1-5')
  else
    let g:main_dir = system('pwd | cut -d/ -f1-6')
  endif
  let g:main_dir = substitute(g:main_dir, '\n', '', '')
  execute "Files ".g:main_dir."/dv/lib/Subsystems/cpu/sv"
endfunction

function! s:OpenAvpRootFiles()
  call s:OpenAvpFiles('')
endfunction

function! s:OpenAvpSpyFiles()
  call s:OpenAvpFiles('/spy')
endfunction

function! s:OpenAvpConfigFiles()
  call s:OpenAvpFiles('/cfg')
endfunction

function! s:OpenAvpToolFiles()
  call s:OpenAvpFiles('/lib/python3/ampere/avptools')
endfunction

function! s:OpenAvpCFiles()
  call s:OpenAvpFiles('/c')
endfunction

function! s:OpenSvMatrixFiles()
  let g:my_current_path = system('pwd')
  let g:my_current_path = substitute(g:my_current_path, '\n', '', '')
  if ((stridx(g:my_current_path, 'domino_fe') != -1) ||
    \ (stridx(g:my_current_path, 'kestrel_fe') != -1)) &&
    \  (stridx(g:my_current_path, 'p4') < 0)
    let g:main_dir = system('pwd | cut -d/ -f1-5')
  else
    let g:main_dir = system('pwd | cut -d/ -f1-6')
  endif
  let g:main_dir = substitute(g:main_dir, '\n', '', '')
  execute "Files ".g:main_dir."/dv/lib/Subsystems/matrix"
endfunction

function! s:OpenSvCcm4Files()
  let g:my_current_path = system('pwd')
  let g:my_current_path = substitute(g:my_current_path, '\n', '', '')
  if ((stridx(g:my_current_path, 'domino_fe') != -1) ||
    \ (stridx(g:my_current_path, 'kestrel_fe') != -1)) &&
    \  (stridx(g:my_current_path, 'p4') < 0)
    let g:main_dir = system('pwd | cut -d/ -f1-5')
  else
    let g:main_dir = system('pwd | cut -d/ -f1-6')
  endif
  let g:main_dir = substitute(g:main_dir, '\n', '', '')
  execute "Files ".g:main_dir."/dv/lib/Subsystems/ccm4/sv"
endfunction

function! s:OpenSvPxtFiles()
  let g:my_current_path = system('pwd')
  let g:my_current_path = substitute(g:my_current_path, '\n', '', '')
  if ((stridx(g:my_current_path, 'domino_fe') != -1) ||
    \ (stridx(g:my_current_path, 'kestrel_fe') != -1)) &&
    \  (stridx(g:my_current_path, 'p4') < 0)
    let g:main_dir = system('pwd | cut -d/ -f1-5')
  else
    let g:main_dir = system('pwd | cut -d/ -f1-6')
  endif
  let g:main_dir = substitute(g:main_dir, '\n', '', '')
  execute "Files ".g:main_dir."/dv/lib/Subsystems/pxt/sv"
endfunction

function! s:OpenVlconfig(bang)
  let g:my_current_path = system('pwd')
  let g:saved_my_current_path = g:my_current_path
  let g:my_current_path = substitute(g:my_current_path, '\n', '', '')
  if ((stridx(g:my_current_path, 'domino_fe') != -1) ||
    \ (stridx(g:my_current_path, 'kestrel_fe') != -1)) &&
    \  (stridx(g:my_current_path, 'p4') < 0)
    let g:main_dir = system('pwd | cut -d/ -f1-5')
  else
    if (stridx(g:my_current_path, 'arm_avp_git') >= 0)
    let g:main_dir = system('pwd | cut -d/ -f1-5')
    else
    let g:main_dir = system('pwd | cut -d/ -f1-6')
    endif
  endif
  execute "cd ".g:main_dir
  if a:bang
    execute "split vlconfig"
  else
    execute "vs vlconfig"
  endif
  execute "cd ".g:saved_my_current_path
endfunction

function! s:OpenScripts()
  call s:OpenFiles(g:scripts_home)
endfunction
command! OpenScripts     call <SID>OpenScripts()
command! PythonIndent4  call <SID>SetPythonIndent(4)
command! PythonIndent2  call <SID>SetPythonIndent(2)
command! -bang EditVimConfig call <SID>OpenVimConfig(<bang>0)
command! -bang EditScreenConfig call <SID>OpenScreenConfig(<bang>0)
command! -bang EditGitConfig call <SID>EditPersonalFile('gitconfig', <bang>0)
command! -bang EditCtagsConfig call <SID>EditPersonalFile('ctags', <bang>0)
command! -bang EditBashConfig call <SID>OpenBashConfig(<bang>0)
command! EditInputConfig call <SID>OpenInputConfig()

function! s:OpenInputConfig()
  call s:EditPersonalFile('inputrc', 0)
endfunction
function! s:OpenBashConfig(bang)
  call s:EditPersonalFile('bashrc', a:bang)
endfunction
function! s:OpenScreenConfig(bang)
  call s:EditPersonalFile('screenrc', a:bang)
endfunction
function! s:OpenVimConfig(bang)
  if a:bang
    exec "split $MYVIMRC"
  else
    execute "vs $MYVIMRC"
  endif
endfunction

function! s:SetPythonIndent(indent_level)
  setlocal foldlevel=99
  setlocal filetype=python
  setlocal expandtab
  if a:indent_level == 2
    setlocal tabstop=2
    setlocal softtabstop=2
    setlocal shiftwidth=2
  else
    setlocal tabstop=4
    setlocal softtabstop=4
    setlocal shiftwidth=4
  endif
endfunction

if has("autocmd")
  augroup templates
    autocmd!
    execute 'autocmd BufNewFile *.md 0read ' . fnameescape(g:personal_paths.template)
  augroup END
" This unmaps a key sequence when the filetype is 'float'
endif

function! s:FormatLines(cmd)
  execute a:cmd . " | !tr ' ' '\n'"
endfunction

command! -nargs=+ FormatLines call <SID>FormatLines(<q-args>)"

function! EditAllNonTerminal(bang) abort
  if a:bang
    let l:cmd = 'windo if &buftype !=# "terminal" | silent! edit! | endif'
  else
    let l:cmd = 'windo if &buftype !=# "terminal" | silent! edit | endif'
  endif
  execute l:cmd
endfunction

command! -bang ReloadVim call EditAllNonTerminal(<bang>0)

function! CustomFoldText() abort

  let first = v:foldstart
  while first <= v:foldend && getline(first) =~# '^\s*$'
    let first += 1
  endwhile

  let text = first > v:foldend
        \ ? getline(v:foldstart)
        \ : substitute(getline(first), '\t', repeat(' ', &tabstop), 'g')

  " Bỏ comment leader, ví dụ: //, #, ".
  let comment_leader = matchstr(&l:commentstring, '^\V\.\{-}\ze%s\m')
  if !empty(comment_leader)
    let text = substitute(
          \ text,
          \ '^\s*\V' . escape(comment_leader, '\') . '\m\s*',
          \ '',
          \ '')
  endif

  " Bỏ fold marker, ví dụ: {{{1.
  let fold_marker = get(split(&l:foldmarker, ','), 0, '')
  if !empty(fold_marker)
    let text = substitute(
          \ text,
          \ '^\s*\V' . escape(fold_marker, '\') . '\m\s*\d\+',
          \ '',
          \ '')
  endif

  let fold_size = v:foldend - v:foldstart + 1
  let percentage = printf('%.1f%%', (fold_size * 100.0) / max([line('$'), 1]))
  let meta = printf(' [%d lines, %s] +%s', fold_size, percentage, v:folddashes)

  let width = get(g:, 'custom_foldtext_max_width', winwidth(0))
        \ - &foldcolumn
        \ - (&number ? 8 : 0)
  let width = max([width, 1])

  " Cắt text theo ký tự Unicode, không theo byte.
  let max_text_width = max([width - strdisplaywidth(meta) - 1, 0])
  let visible_text = ''
  let char_index = 0

  while char_index < strchars(text)
    let char = strcharpart(text, char_index, 1)
    if strdisplaywidth(visible_text . char) > max_text_width
      break
    endif
    let visible_text .= char
    let char_index += 1
  endwhile

  let padding = repeat(
        \ '.',
        \ max([width - strdisplaywidth(visible_text) - strdisplaywidth(meta), 0]))

  return visible_text . padding . meta
endfunction

set foldtext=CustomFoldText()
let g:custom_foldtext_max_width = 100
