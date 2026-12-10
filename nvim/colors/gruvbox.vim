hi clear

if exists("syntax_on")
  syntax reset
endif

let g:colors_name = "gruvbox"
set background=dark

hi Normal guifg=#ebdbb2 guibg=#282828 ctermfg=223 ctermbg=235
hi NormalFloat guifg=#ebdbb2 guibg=#32302f ctermfg=223 ctermbg=236
hi ColorColumn guibg=#3c3836 ctermbg=237
hi CursorLine guibg=#32302f ctermbg=236
hi CursorLineNr guifg=#fabd2f guibg=#32302f gui=bold ctermfg=214 ctermbg=236 cterm=bold
hi LineNr guifg=#7c6f64 guibg=#282828 ctermfg=243 ctermbg=235
hi SignColumn guifg=#a89984 guibg=#282828 ctermfg=246 ctermbg=235
hi VertSplit guifg=#504945 guibg=#282828 ctermfg=239 ctermbg=235
hi StatusLine guifg=#ebdbb2 guibg=#3c3836 gui=bold ctermfg=223 ctermbg=237 cterm=bold
hi StatusLineNC guifg=#a89984 guibg=#32302f ctermfg=246 ctermbg=236
hi Visual guibg=#504945 ctermbg=239
hi Search guifg=#282828 guibg=#fabd2f ctermfg=235 ctermbg=214
hi IncSearch guifg=#282828 guibg=#fe8019 gui=bold ctermfg=235 ctermbg=208 cterm=bold
hi Pmenu guifg=#ebdbb2 guibg=#3c3836 ctermfg=223 ctermbg=237
hi PmenuSel guifg=#282828 guibg=#83a598 gui=bold ctermfg=235 ctermbg=109 cterm=bold

hi Comment guifg=#928374 gui=italic ctermfg=245 cterm=italic
hi Constant guifg=#d3869b ctermfg=175
hi String guifg=#b8bb26 ctermfg=142
hi Character guifg=#b8bb26 ctermfg=142
hi Number guifg=#d3869b ctermfg=175
hi Boolean guifg=#d3869b ctermfg=175
hi Float guifg=#d3869b ctermfg=175
hi Identifier guifg=#83a598 ctermfg=109
hi Function guifg=#b8bb26 ctermfg=142
hi Statement guifg=#fb4934 ctermfg=167
hi Conditional guifg=#fb4934 ctermfg=167
hi Repeat guifg=#fb4934 ctermfg=167
hi Label guifg=#fe8019 ctermfg=208
hi Operator guifg=#fe8019 ctermfg=208
hi Keyword guifg=#fb4934 ctermfg=167
hi Exception guifg=#fb4934 ctermfg=167
hi PreProc guifg=#fe8019 ctermfg=208
hi Include guifg=#fe8019 ctermfg=208
hi Define guifg=#fe8019 ctermfg=208
hi Macro guifg=#fe8019 ctermfg=208
hi PreCondit guifg=#fe8019 ctermfg=208
hi Type guifg=#fabd2f ctermfg=214
hi StorageClass guifg=#fabd2f ctermfg=214
hi Structure guifg=#fabd2f ctermfg=214
hi Typedef guifg=#fabd2f ctermfg=214
hi Special guifg=#8ec07c ctermfg=108
hi SpecialComment guifg=#928374 ctermfg=245
hi Underlined guifg=#83a598 gui=underline ctermfg=109 cterm=underline
hi Todo guifg=#282828 guibg=#fabd2f gui=bold ctermfg=235 ctermbg=214 cterm=bold
hi Error guifg=#fb4934 guibg=#282828 gui=bold ctermfg=167 ctermbg=235 cterm=bold
hi WarningMsg guifg=#fabd2f ctermfg=214
