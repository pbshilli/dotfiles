" Disable regular modelines in favor of secure modelines
set nomodeline

colorscheme apprentice

" File autocommands
filetype plugin on 

" Enable mouse support in command mode
set mouse=a

" Make the current line and relative numbers visible
set number relativenumber
"
" When scrolling, always show 5 lines of context
set scrolloff=5

" Disable word line wrapping
set nowrap

" If line wrapping is enabled, however, set up line breaks at word boundaries,
" and indent the broken line
set linebreak
set breakindent breakindentopt=shift:4

" Set tab behavior to always use/expect 4 spaces
set tabstop=4 shiftwidth=4 expandtab

" Set key timeout length to 700 milliseconds
set timeoutlen=700

" Disable terminal escape sequence timeouts
set ttimeoutlen=0

" Set leader to space
let mapleader = " "
noremap <space> <NOP>

" Break bad habits
noremap <Up>       <NOP>
noremap <Down>     <NOP>
noremap <Left>     <NOP>
noremap <Right>    <NOP>
noremap <PageUp>   <NOP>
noremap <PageDown> <NOP>
noremap <Home>     <NOP>
noremap <End>      <NOP>

" Use <leader>bd to delete a buffer without closing the
" window
nnoremap <silent> <leader>bd :bp\|bd #<CR>

" Use CTRL-N, CTRL-P to cyle through grep results
nnoremap <silent> <C-N> :update<CR>:cn<CR>zv
nnoremap <silent> <C-P> :update<CR>:cp<CR>zv

" Use <leader>w for saving
nnoremap <leader>w :update<CR>
vnoremap <leader>w <C-C>:update<CR>

" Use <leader>p for fuzzy file search
nnoremap <leader>p :FZF<CR>

" Adjust whitespace characters
set listchars=tab:»·,trail:·,eol:$

" Neovide settings
" Disable cursor animations
let g:neovide_cursor_animation_length = 0
" Disable animations for windowing changes
let g:neovide_position_animation_length = 0
" Disable scroll animations
let g:neovide_scroll_animation_length = 0
" Disable animation on big jumps, e.g. when using gg or gf
let g:neovide_scroll_animation_far_lines = 0

" Set a reasonable default for Windows GUIs
if has("win32")
    set guifont=Consolas:h11
endif

" grep
set grepprg=rg\ --vimgrep

" Ignore CRLFs
if has("win32")
    set grepformat=%f:%l:%c:%m%*[\\r],
else
    set grepformat=
endif

set grepformat+=%f:%l:%c:%m

let g:prj_path = ''
nnoremap <leader>f :sil :gr! "\b<C-R>=expand("<cword>")<CR>\b" --sort=none <C-R>=g:prj_path<CR> \| copen<C-B><C-Right><C-Right><C-Right><Left><Left><Left>

" By default, disable gutentags and remove all project root detection since it
" doesn't play nicely with submodules
let g:gutentags_enabled = 0
let g:gutentags_add_default_project_roots = 0
lua << EOF
    local is_windows = vim.loop.os_uname().version:match 'Windows'

    -- Set up general LSP client settings
    vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(ev)
            local opts = { buffer = ev.buf }
            vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
            vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
            vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
            end,
        })

    -- Resolve pyls command
    if is_windows then
        pylsp_cmd = {'py', '-3-64', '-m', 'pylsp'}
    else
        pylsp_cmd = {'pylsp'}
    end

    -- Always set up pyls for Python files
    vim.api.nvim_create_autocmd('FileType', {
        pattern = 'python',
        callback = function()
            client_id = vim.lsp.start({
                name = 'pylsp',
                cmd = pylsp_cmd,
                root_dir = vim.fn.getcwd(),
                })
            vim.lsp.buf_attach_client(0, client_id)
            end,
        })

    -- When opening a file with nvim-qt from the Windows 11 context menu,
    -- Windows brilliantly sets the working directory to system32.
    -- When this happens, fix it to use the current file's path.
    if is_windows and (vim.fn.getcwd() == "C:\\WINDOWS\\system32") then
        vim.cmd("cd %:p:h")
    end
EOF

" Remap some things for omnicomplete goodness
inoremap <C-Space> <C-x><C-o>
inoremap <C-@> <C-x><C-o>

" If a session is loaded and specifies g:prj_path, set up
" gutentags accordingly
function SetupPrjPath()
    if g:prj_path != ''
        if len(g:gutentags_project_root) > 0
            if has('win32')
                let g:gutentags_file_list_command = '\"C:\\Program Files\\Git\\usr\\bin\\find.exe\" ' . g:prj_path . ' -type f'
            else
                let g:gutentags_file_list_command = 'find ' . g:prj_path . ' -type f'
            endif
            let g:gutentags_enabled = 1
            GutentagsUpdate!
        endif
    endif
endfunction
autocmd SessionLoadPost * call SetupPrjPath()
