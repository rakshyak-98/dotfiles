" vscode-light.vim -- a modern VS Code Light (Light Modern) theme for Vim
" Maintainer: rakshyak-98
" Palette follows VS Code's "Light Modern" / "Light+" token colors.
" Requires 'termguicolors' for exact colors; 256-color fallbacks included.

hi clear
if exists('syntax_on')
  syntax reset
endif

set background=light
let g:colors_name = 'vscode-light'

" Palette
"   bg        #ffffff   editor background
"   bg_alt    #f8f8f8   cursorline / column
"   bg_ui     #f3f3f3   panels, popups, statusline (inactive)
"   border    #e5e5e5   splits, tab separators
"   fg        #3b3b3b   default text
"   fg_dim    #767676   line numbers, non-text
"   comment   #008000   comments
"   keyword   #0000ff   keywords, storage
"   control   #af00db   control flow, preprocessor
"   string    #a31515   strings
"   number    #098658   numbers, constants
"   func      #795e26   function names
"   type      #267f99   types, classes, tags
"   var       #001080   variables, properties
"   accent    #0070c1   constants, links
"   blue_ui   #005fb8   active statusline, selection accents
"   select    #add6ff   visual selection
"   error     #e51400
"   warn      #bf8803

" --- Editor UI -------------------------------------------------------------
hi Normal         guifg=#3b3b3b guibg=#ffffff ctermfg=237 ctermbg=231 gui=NONE cterm=NONE
hi NormalNC       guifg=#3b3b3b guibg=#ffffff ctermfg=237 ctermbg=231 gui=NONE cterm=NONE
hi NormalFloat    guifg=#3b3b3b guibg=#f3f3f3 ctermfg=237 ctermbg=255 gui=NONE cterm=NONE
hi FloatBorder    guifg=#c5c5c5 guibg=#f3f3f3 ctermfg=251 ctermbg=255 gui=NONE cterm=NONE
hi Cursor         guifg=#ffffff guibg=#3b3b3b ctermfg=231 ctermbg=237 gui=NONE cterm=NONE
hi lCursor        guifg=#ffffff guibg=#3b3b3b ctermfg=231 ctermbg=237 gui=NONE cterm=NONE
hi CursorLine     guifg=NONE    guibg=#f4f4f4 ctermfg=NONE ctermbg=255 gui=NONE cterm=NONE
hi CursorColumn   guifg=NONE    guibg=#f4f4f4 ctermfg=NONE ctermbg=255 gui=NONE cterm=NONE
hi ColorColumn    guifg=NONE    guibg=#f0f0f0 ctermfg=NONE ctermbg=254 gui=NONE cterm=NONE
hi LineNr         guifg=#9b9b9b guibg=#ffffff ctermfg=247 ctermbg=231 gui=NONE cterm=NONE
hi CursorLineNr   guifg=#0b216f guibg=#f4f4f4 ctermfg=18  ctermbg=255 gui=bold cterm=bold
hi SignColumn     guifg=#9b9b9b guibg=#ffffff ctermfg=247 ctermbg=231 gui=NONE cterm=NONE
hi FoldColumn     guifg=#9b9b9b guibg=#ffffff ctermfg=247 ctermbg=231 gui=NONE cterm=NONE
hi Folded         guifg=#5c5c5c guibg=#e2eefa ctermfg=241 ctermbg=189 gui=NONE cterm=NONE
hi VertSplit      guifg=#e5e5e5 guibg=#ffffff ctermfg=253 ctermbg=231 gui=NONE cterm=NONE
hi WinSeparator   guifg=#e5e5e5 guibg=#ffffff ctermfg=253 ctermbg=231 gui=NONE cterm=NONE
hi NonText        guifg=#d0d0d0 guibg=NONE    ctermfg=252 ctermbg=NONE gui=NONE cterm=NONE
hi EndOfBuffer    guifg=#ffffff guibg=NONE    ctermfg=231 ctermbg=NONE gui=NONE cterm=NONE
hi Whitespace     guifg=#dcdcdc guibg=NONE    ctermfg=253 ctermbg=NONE gui=NONE cterm=NONE
hi SpecialKey     guifg=#c5c5c5 guibg=NONE    ctermfg=251 ctermbg=NONE gui=NONE cterm=NONE
hi Conceal        guifg=#767676 guibg=NONE    ctermfg=243 ctermbg=NONE gui=NONE cterm=NONE
hi Directory      guifg=#0070c1 guibg=NONE    ctermfg=26  ctermbg=NONE gui=NONE cterm=NONE
hi Title          guifg=#0070c1 guibg=NONE    ctermfg=26  ctermbg=NONE gui=bold cterm=bold
hi MatchParen     guifg=NONE    guibg=#c7dcf0 ctermfg=NONE ctermbg=152 gui=bold cterm=bold

" --- Selection & search ----------------------------------------------------
hi Visual         guifg=NONE    guibg=#add6ff ctermfg=NONE ctermbg=153 gui=NONE cterm=NONE
hi VisualNOS      guifg=NONE    guibg=#d6ebff ctermfg=NONE ctermbg=189 gui=NONE cterm=NONE
hi Search         guifg=#3b3b3b guibg=#ffd596 ctermfg=237 ctermbg=222 gui=NONE cterm=NONE
hi IncSearch      guifg=#ffffff guibg=#e8710a ctermfg=231 ctermbg=208 gui=NONE cterm=NONE
hi CurSearch      guifg=#ffffff guibg=#e8710a ctermfg=231 ctermbg=208 gui=NONE cterm=NONE
hi QuickFixLine   guifg=NONE    guibg=#e4edf7 ctermfg=NONE ctermbg=189 gui=NONE cterm=NONE

" --- Statusline, tabs, popups ---------------------------------------------
hi StatusLine     guifg=#ffffff guibg=#005fb8 ctermfg=231 ctermbg=25  gui=NONE cterm=NONE
hi StatusLineNC   guifg=#767676 guibg=#f3f3f3 ctermfg=243 ctermbg=255 gui=NONE cterm=NONE
hi StatusLineTerm guifg=#ffffff guibg=#005fb8 ctermfg=231 ctermbg=25  gui=NONE cterm=NONE
hi StatusLineTermNC guifg=#767676 guibg=#f3f3f3 ctermfg=243 ctermbg=255 gui=NONE cterm=NONE
hi TabLine        guifg=#767676 guibg=#ececec ctermfg=243 ctermbg=254 gui=NONE cterm=NONE
hi TabLineSel     guifg=#3b3b3b guibg=#ffffff ctermfg=237 ctermbg=231 gui=bold cterm=bold
hi TabLineFill    guifg=NONE    guibg=#f3f3f3 ctermfg=NONE ctermbg=255 gui=NONE cterm=NONE
hi Pmenu          guifg=#3b3b3b guibg=#f3f3f3 ctermfg=237 ctermbg=255 gui=NONE cterm=NONE
hi PmenuSel       guifg=#ffffff guibg=#0060c0 ctermfg=231 ctermbg=25  gui=NONE cterm=NONE
hi PmenuSbar      guifg=NONE    guibg=#e5e5e5 ctermfg=NONE ctermbg=253 gui=NONE cterm=NONE
hi PmenuThumb     guifg=NONE    guibg=#b0b0b0 ctermfg=NONE ctermbg=249 gui=NONE cterm=NONE
hi WildMenu       guifg=#ffffff guibg=#0060c0 ctermfg=231 ctermbg=25  gui=NONE cterm=NONE
hi ToolbarLine    guifg=NONE    guibg=#f3f3f3 ctermfg=NONE ctermbg=255 gui=NONE cterm=NONE
hi ToolbarButton  guifg=#3b3b3b guibg=#e5e5e5 ctermfg=237 ctermbg=253 gui=NONE cterm=NONE

" --- Messages --------------------------------------------------------------
hi ErrorMsg       guifg=#e51400 guibg=NONE    ctermfg=160 ctermbg=NONE gui=NONE cterm=NONE
hi WarningMsg     guifg=#bf8803 guibg=NONE    ctermfg=136 ctermbg=NONE gui=NONE cterm=NONE
hi ModeMsg        guifg=#3b3b3b guibg=NONE    ctermfg=237 ctermbg=NONE gui=bold cterm=bold
hi MoreMsg        guifg=#0070c1 guibg=NONE    ctermfg=26  ctermbg=NONE gui=NONE cterm=NONE
hi Question       guifg=#0070c1 guibg=NONE    ctermfg=26  ctermbg=NONE gui=NONE cterm=NONE

" --- Syntax ----------------------------------------------------------------
hi Comment        guifg=#008000 guibg=NONE    ctermfg=28  ctermbg=NONE gui=italic cterm=italic
hi Constant       guifg=#0070c1 guibg=NONE    ctermfg=26  ctermbg=NONE gui=NONE cterm=NONE
hi String         guifg=#a31515 guibg=NONE    ctermfg=124 ctermbg=NONE gui=NONE cterm=NONE
hi Character      guifg=#a31515 guibg=NONE    ctermfg=124 ctermbg=NONE gui=NONE cterm=NONE
hi Number         guifg=#098658 guibg=NONE    ctermfg=29  ctermbg=NONE gui=NONE cterm=NONE
hi Float          guifg=#098658 guibg=NONE    ctermfg=29  ctermbg=NONE gui=NONE cterm=NONE
hi Boolean        guifg=#0000ff guibg=NONE    ctermfg=21  ctermbg=NONE gui=NONE cterm=NONE

hi Identifier     guifg=#001080 guibg=NONE    ctermfg=18  ctermbg=NONE gui=NONE cterm=NONE
hi Function       guifg=#795e26 guibg=NONE    ctermfg=94  ctermbg=NONE gui=NONE cterm=NONE

hi Statement      guifg=#0000ff guibg=NONE    ctermfg=21  ctermbg=NONE gui=NONE cterm=NONE
hi Conditional    guifg=#af00db guibg=NONE    ctermfg=128 ctermbg=NONE gui=NONE cterm=NONE
hi Repeat         guifg=#af00db guibg=NONE    ctermfg=128 ctermbg=NONE gui=NONE cterm=NONE
hi Label          guifg=#af00db guibg=NONE    ctermfg=128 ctermbg=NONE gui=NONE cterm=NONE
hi Operator       guifg=#3b3b3b guibg=NONE    ctermfg=237 ctermbg=NONE gui=NONE cterm=NONE
hi Keyword        guifg=#0000ff guibg=NONE    ctermfg=21  ctermbg=NONE gui=NONE cterm=NONE
hi Exception      guifg=#af00db guibg=NONE    ctermfg=128 ctermbg=NONE gui=NONE cterm=NONE

hi PreProc        guifg=#af00db guibg=NONE    ctermfg=128 ctermbg=NONE gui=NONE cterm=NONE
hi Include        guifg=#af00db guibg=NONE    ctermfg=128 ctermbg=NONE gui=NONE cterm=NONE
hi Define         guifg=#af00db guibg=NONE    ctermfg=128 ctermbg=NONE gui=NONE cterm=NONE
hi Macro          guifg=#0070c1 guibg=NONE    ctermfg=26  ctermbg=NONE gui=NONE cterm=NONE
hi PreCondit      guifg=#af00db guibg=NONE    ctermfg=128 ctermbg=NONE gui=NONE cterm=NONE

hi Type           guifg=#267f99 guibg=NONE    ctermfg=30  ctermbg=NONE gui=NONE cterm=NONE
hi StorageClass   guifg=#0000ff guibg=NONE    ctermfg=21  ctermbg=NONE gui=NONE cterm=NONE
hi Structure      guifg=#267f99 guibg=NONE    ctermfg=30  ctermbg=NONE gui=NONE cterm=NONE
hi Typedef        guifg=#267f99 guibg=NONE    ctermfg=30  ctermbg=NONE gui=NONE cterm=NONE

hi Special        guifg=#0070c1 guibg=NONE    ctermfg=26  ctermbg=NONE gui=NONE cterm=NONE
hi SpecialChar    guifg=#ee0000 guibg=NONE    ctermfg=196 ctermbg=NONE gui=NONE cterm=NONE
hi Tag            guifg=#800000 guibg=NONE    ctermfg=88  ctermbg=NONE gui=NONE cterm=NONE
hi Delimiter      guifg=#3b3b3b guibg=NONE    ctermfg=237 ctermbg=NONE gui=NONE cterm=NONE
hi SpecialComment guifg=#008000 guibg=NONE    ctermfg=28  ctermbg=NONE gui=bold cterm=bold
hi Debug          guifg=#bf8803 guibg=NONE    ctermfg=136 ctermbg=NONE gui=NONE cterm=NONE

hi Underlined     guifg=#0070c1 guibg=NONE    ctermfg=26  ctermbg=NONE gui=underline cterm=underline
hi Ignore         guifg=#c5c5c5 guibg=NONE    ctermfg=251 ctermbg=NONE gui=NONE cterm=NONE
hi Error          guifg=#e51400 guibg=#ffeaea ctermfg=160 ctermbg=224 gui=NONE cterm=NONE
hi Todo           guifg=#3b3b3b guibg=#ffe8a3 ctermfg=237 ctermbg=222 gui=bold cterm=bold

" --- Diff & spell ----------------------------------------------------------
hi DiffAdd        guifg=NONE    guibg=#dbf0db ctermfg=NONE ctermbg=194 gui=NONE cterm=NONE
hi DiffChange     guifg=NONE    guibg=#e4eefa ctermfg=NONE ctermbg=189 gui=NONE cterm=NONE
hi DiffDelete     guifg=#c5c5c5 guibg=#ffdcd8 ctermfg=251 ctermbg=224 gui=NONE cterm=NONE
hi DiffText       guifg=NONE    guibg=#bcdcfa ctermfg=NONE ctermbg=153 gui=bold cterm=bold
hi SpellBad       guifg=NONE    guibg=NONE    ctermfg=160 ctermbg=NONE gui=undercurl cterm=underline guisp=#e51400
hi SpellCap       guifg=NONE    guibg=NONE    ctermfg=26  ctermbg=NONE gui=undercurl cterm=underline guisp=#0070c1
hi SpellLocal     guifg=NONE    guibg=NONE    ctermfg=30  ctermbg=NONE gui=undercurl cterm=underline guisp=#267f99
hi SpellRare      guifg=NONE    guibg=NONE    ctermfg=128 ctermbg=NONE gui=undercurl cterm=underline guisp=#af00db

" --- Diagnostics (Neovim / ALE / coc) --------------------------------------
hi DiagnosticError          guifg=#e51400 guibg=NONE ctermfg=160 ctermbg=NONE gui=NONE cterm=NONE
hi DiagnosticWarn           guifg=#bf8803 guibg=NONE ctermfg=136 ctermbg=NONE gui=NONE cterm=NONE
hi DiagnosticInfo           guifg=#0070c1 guibg=NONE ctermfg=26  ctermbg=NONE gui=NONE cterm=NONE
hi DiagnosticHint           guifg=#6c6c6c guibg=NONE ctermfg=242 ctermbg=NONE gui=NONE cterm=NONE
hi DiagnosticUnderlineError guifg=NONE guibg=NONE cterm=underline gui=undercurl guisp=#e51400
hi DiagnosticUnderlineWarn  guifg=NONE guibg=NONE cterm=underline gui=undercurl guisp=#bf8803
hi DiagnosticUnderlineInfo  guifg=NONE guibg=NONE cterm=underline gui=undercurl guisp=#0070c1
hi DiagnosticUnderlineHint  guifg=NONE guibg=NONE cterm=underline gui=undercurl guisp=#6c6c6c

" --- Filetype tweaks -------------------------------------------------------
hi link vimCommand      Statement
hi link vimOption       Identifier
hi link vimVar          Identifier
hi link vimFuncName     Function

hi link htmlTag         Delimiter
hi link htmlEndTag      Delimiter
hi link htmlTagName     Tag
hi link htmlArg         Identifier
hi link htmlH1          Title

hi link cssClassName    Type
hi link cssIdentifier   Type
hi link cssProp         Identifier
hi link cssTagName      Tag

hi link jsonKeyword     Identifier
hi link jsonString      String
hi link jsonQuote       String

hi link javaScriptFunction  Keyword
hi link javaScriptIdentifier Keyword
hi link typescriptqualifier Type

hi markdownHeadingDelimiter guifg=#0070c1 gui=bold cterm=bold ctermfg=26
hi link markdownH1      Title
hi link markdownH2      Title
hi link markdownH3      Title
hi link markdownCode    String
hi link markdownCodeBlock String
hi link markdownUrl     Underlined
hi link markdownListMarker Statement

hi link diffAdded       DiffAdd
hi link diffRemoved     DiffDelete
hi link diffFile        Title
hi link diffLine        Comment

hi link gitcommitSummary Title
hi link gitcommitBranch  Constant

" --- Terminal colors -------------------------------------------------------
let g:terminal_ansi_colors = [
      \ '#3b3b3b', '#cd3131', '#00bc00', '#949800',
      \ '#0451a5', '#bc05bc', '#0598bc', '#555555',
      \ '#666666', '#cd3131', '#14ce14', '#b5ba00',
      \ '#0451a5', '#bc05bc', '#0598bc', '#a5a5a5' ]

if has('nvim')
  let g:terminal_color_0  = '#3b3b3b' | let g:terminal_color_8  = '#666666'
  let g:terminal_color_1  = '#cd3131' | let g:terminal_color_9  = '#cd3131'
  let g:terminal_color_2  = '#00bc00' | let g:terminal_color_10 = '#14ce14'
  let g:terminal_color_3  = '#949800' | let g:terminal_color_11 = '#b5ba00'
  let g:terminal_color_4  = '#0451a5' | let g:terminal_color_12 = '#0451a5'
  let g:terminal_color_5  = '#bc05bc' | let g:terminal_color_13 = '#bc05bc'
  let g:terminal_color_6  = '#0598bc' | let g:terminal_color_14 = '#0598bc'
  let g:terminal_color_7  = '#555555' | let g:terminal_color_15 = '#a5a5a5'
endif

" --- Neovim: treesitter, LSP semantic tokens, plugins ----------------------
if has('nvim')
  " Editor extras
  hi WinBar      guifg=#3b3b3b guibg=#ffffff gui=bold
  hi WinBarNC    guifg=#767676 guibg=#ffffff gui=NONE
  hi MsgArea     guifg=#3b3b3b guibg=#ffffff
  hi MsgSeparator guifg=#e5e5e5 guibg=#ffffff
  hi TermCursor  guifg=#ffffff guibg=#3b3b3b
  hi FloatTitle  guifg=#0070c1 guibg=#f3f3f3 gui=bold
  hi LspInlayHint guifg=#a0a0a0 guibg=#f0f0f0 gui=italic
  hi LspReferenceText  guibg=#e3e3e3
  hi LspReferenceRead  guibg=#e3e3e3
  hi LspReferenceWrite guibg=#dfe7ef
  hi link IlluminatedWordText  LspReferenceText
  hi link IlluminatedWordRead  LspReferenceRead
  hi link IlluminatedWordWrite LspReferenceWrite

  " Treesitter
  hi @comment              guifg=#008000 gui=italic
  hi @comment.error        guifg=#e51400 gui=italic
  hi @comment.warning      guifg=#bf8803 gui=italic
  hi @comment.todo         guifg=#3b3b3b guibg=#ffe8a3 gui=bold
  hi @comment.note         guifg=#0070c1 gui=italic

  hi @string               guifg=#a31515
  hi @string.regexp        guifg=#811f3f
  hi @string.escape        guifg=#ee0000
  hi @string.special       guifg=#0070c1
  hi @character            guifg=#a31515
  hi @number               guifg=#098658
  hi @number.float         guifg=#098658
  hi @boolean              guifg=#0000ff

  hi @constant             guifg=#0070c1
  hi @constant.builtin     guifg=#0000ff
  hi @constant.macro       guifg=#0070c1

  hi @variable             guifg=#001080
  hi @variable.builtin     guifg=#0000ff
  hi @variable.parameter   guifg=#001080
  hi @variable.member      guifg=#001080
  hi @property             guifg=#001080
  hi @field                guifg=#001080

  hi @function             guifg=#795e26
  hi @function.call        guifg=#795e26
  hi @function.builtin     guifg=#795e26
  hi @function.macro       guifg=#795e26
  hi @function.method      guifg=#795e26
  hi @function.method.call guifg=#795e26
  hi @constructor          guifg=#267f99
  hi @attribute            guifg=#795e26

  hi @keyword              guifg=#0000ff
  hi @keyword.function     guifg=#0000ff
  hi @keyword.operator     guifg=#0000ff
  hi @keyword.modifier     guifg=#0000ff
  hi @keyword.type         guifg=#0000ff
  hi @keyword.return       guifg=#af00db
  hi @keyword.conditional  guifg=#af00db
  hi @keyword.repeat       guifg=#af00db
  hi @keyword.exception    guifg=#af00db
  hi @keyword.import       guifg=#af00db
  hi @keyword.directive    guifg=#af00db
  hi @keyword.coroutine    guifg=#af00db
  hi @label                guifg=#af00db

  hi @type                 guifg=#267f99
  hi @type.builtin         guifg=#0000ff
  hi @type.definition      guifg=#267f99
  hi @type.qualifier       guifg=#0000ff
  hi @module               guifg=#267f99
  hi @namespace            guifg=#267f99

  hi @operator             guifg=#3b3b3b
  hi @punctuation.delimiter guifg=#3b3b3b
  hi @punctuation.bracket  guifg=#3b3b3b
  hi @punctuation.special  guifg=#0431fa

  hi @tag                  guifg=#800000
  hi @tag.builtin          guifg=#800000
  hi @tag.attribute        guifg=#e50000
  hi @tag.delimiter        guifg=#800000

  hi @markup.heading       guifg=#0070c1 gui=bold
  hi @markup.strong        gui=bold
  hi @markup.italic        gui=italic
  hi @markup.strikethrough gui=strikethrough
  hi @markup.underline     gui=underline
  hi @markup.link          guifg=#0070c1
  hi @markup.link.url      guifg=#0070c1 gui=underline
  hi @markup.link.label    guifg=#0070c1
  hi @markup.raw           guifg=#a31515
  hi @markup.list          guifg=#0000ff
  hi @markup.quote         guifg=#008000 gui=italic

  hi @diff.plus            guifg=#587c0c
  hi @diff.minus           guifg=#ad0707
  hi @diff.delta           guifg=#895503

  " LSP semantic tokens
  hi link @lsp.type.class         @type
  hi link @lsp.type.enum          @type
  hi link @lsp.type.interface     @type
  hi link @lsp.type.struct        @type
  hi link @lsp.type.typeParameter @type
  hi link @lsp.type.namespace     @module
  hi link @lsp.type.parameter     @variable.parameter
  hi link @lsp.type.property      @property
  hi link @lsp.type.variable      @variable
  hi link @lsp.type.function      @function
  hi link @lsp.type.method        @function.method
  hi link @lsp.type.macro         @function.macro
  hi link @lsp.type.decorator     @attribute
  hi link @lsp.type.enumMember    @constant
  hi link @lsp.type.comment       @comment

  " Gitsigns (VS Code git decoration colors)
  hi GitSignsAdd           guifg=#587c0c guibg=#ffffff
  hi GitSignsChange        guifg=#895503 guibg=#ffffff
  hi GitSignsDelete        guifg=#ad0707 guibg=#ffffff
  hi GitSignsUntracked     guifg=#007100 guibg=#ffffff
  hi link GitSignsAddLn    DiffAdd
  hi link GitSignsChangeLn DiffChange
  hi link GitSignsDeleteLn DiffDelete

  " Telescope
  hi TelescopeNormal       guifg=#3b3b3b guibg=#f8f8f8
  hi TelescopeBorder       guifg=#c5c5c5 guibg=#f8f8f8
  hi TelescopeTitle        guifg=#ffffff guibg=#005fb8 gui=bold
  hi TelescopeSelection    guifg=#3b3b3b guibg=#e4e6f1
  hi TelescopeSelectionCaret guifg=#005fb8 guibg=#e4e6f1
  hi TelescopeMatching     guifg=#0060c0 gui=bold
  hi TelescopePromptPrefix guifg=#005fb8

  " nvim-cmp
  hi CmpItemAbbr           guifg=#3b3b3b
  hi CmpItemAbbrDeprecated guifg=#9b9b9b gui=strikethrough
  hi CmpItemAbbrMatch      guifg=#0060c0 gui=bold
  hi CmpItemAbbrMatchFuzzy guifg=#0060c0 gui=bold
  hi CmpItemKind           guifg=#795e26
  hi CmpItemMenu           guifg=#767676 gui=italic

  " indent-blankline
  hi IblIndent             guifg=#e5e5e5
  hi IblScope              guifg=#a8a8a8
  hi link IndentBlanklineChar        IblIndent
  hi link IndentBlanklineContextChar IblScope

  " flash.nvim
  hi FlashLabel            guifg=#ffffff guibg=#e8710a gui=bold
  hi FlashMatch            guifg=#3b3b3b guibg=#ffd596
  hi link FlashCurrent     IncSearch

  " fidget / notifications
  hi link FidgetTitle      Title
  hi link FidgetTask       Comment
endif
