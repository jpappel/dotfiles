" Vim syntax file
" Language:     XPPAUT Ode
" Filenames:    *.ode
" Maintainer:   JP Appel <jeanpierre.appel01@gmail.com>
" Last Change:  2026-11-06
" Version:      0.2
" Installation: Install as ~/.vim/syntax/xppaut.vim
" Comments:     Minor changes to gist by Caglar Kutlu <caglar.kutlu@gmail.com>
"               https://gist.github.com/ckutlu/959cc34f5d4b1cfdd66e0367ac9bdbef/
"               Original Comments;
"               Loosely based on the emacs xpp-mode plugin which can be found on
"               "http://www.ini.uzh.ch/~henning/resources/xpp.el"
"               First attempt at writing a syntax plugin for vim, so suggestions
"               are very welcome!

if exists("b:current_syntax")
  finish
endif

" XPPAUT .ode files are case insensitive.
syn case ignore

" Syntax: List of reserved functions for XPP used in highlighting."{{{
syn keyword xppFuncs sin cos tan atan atan2
                   \ sinh cosh tanh exp delay
                   \ ln log log10 pi asin acos heav
                   \ sign ceil flr ran abs
                   \ max min normal besselj
                   \ bessely erf erfc poisson
                     "}}}

" Syntax: Keyword groups for XPP highlighting"{{{
" NOTE: I might have misplaced some of the keywords here. Fix when needed.
" Some keywords are followed by equations (e.g. aux)
syn keyword xppEqTypeKeywords aux volt[erra] solv[e] skipwhite nextgroup=xppEquation,xppEquationArray
" Some keywords are followed by key-val pairs (e.g. pair)
syn keyword xppKeyValTypeKeywords init par[am] params ! options numbers skipwhite nextgroup=xppKeyValMatch
syn match xppKeyValTypeKeywords /^\s*\zs\<p\>\ze\s/ nextgroup=xppKeyValMatch skipwhite
syn match xppKeyValTypeKeywords /^\s*\zs\<i\>\ze\s/ nextgroup=xppKeyValMatch skipwhite
" Some other keywords require special treatment.
syn keyword xppKeywords global special table wiener number done markov
                      \ if then else export bdry
"}}}

" Syntax: Comments"{{{
syn keyword xppTodo contained TODO FIXME XXX NOTE
syn match xppComment "#.*$" contains=xppTodo
syn match xppFancyComment /".*$/ contains=xppBraceMatch
"}}}

" Syntax: List of available options "{{{
" taken from "load_eqn.h" in xppaut source distribution, except for xplot and
" yplot which were added manually
syn keyword xppOptionKeys contained QUIET LOGFILE MAXSTOR FORECOLOR BACKCOLOR
      \ MWCOLOR DWCOLOR BACKIMAGE SMALLFONT BIGFONT SMC UMC XNC YNC SEC UEC SPC UPC
      \ OUTPUT GRADS HEIGHT RUNNOW BUT LT SEED COLORMAP NPLOT  XP YP ZP XP2 YP2 ZP2 XP3
      \ YP3 ZP3 XP4 YP4 ZP4 XP5 YP5 ZP5 XP6 YP6 ZP6 XP7 YP7 ZP7 XP8 YP8 ZP8 MULTIWIN
      \ SIMPLOT XHI XLO YHI YLO XHI2 XLO2 YHI2 YLO2 XHI3 XLO3 YHI3 YLO3 XHI4 XLO4 YHI4
      \ YLO4 XHI5 XLO5 YHI5 YLO5 XHI6 XLO6 YHI6 YLO6 XHI7 XLO7 YHI7 YLO7 XHI8 XLO8 YHI8
      \ YLO8 AXES COLORIZE COLORVIA COLORLO COLORHI TOTAL DT NJMP T0 TRANS NMESH DFGRID
      \ METH DTMIN DTMAX VMAXPTS JAC_EPS NEWT_TOL NEWT_ITER ATOLER TOLER BOUND DELAY
      \ BANDUP BANDLO PHI THETA XMAX XMIN YMAX YMIN ZMAX ZMIN POIMAP POIVAR POIPLN
      \ POISGN POISTOP RANGE RANGEOVER RANGESTEP RANGELOW RANGEHIGH RANGERESET
      \ RANGEOLDIC TOR_PER FOLD PS_Font PS_LW PS_FSIZE PS_COLOR S1 SLO1 SHI1 S2 SLO2
      \ SHI2 S3 SLO3 SHI3 STOCH POSTPROCESS HISTHI HISTLO HISTCOL POSTPROCESS SPECCOL
      \ SPECCOL2 SPECWIDTH SPECWIN NTST NMAX NPR DSMIN DSMAX DS PARMIN PARMAX NORMMIN
      \ NORMMAX AUTOXMIN AUTOXMAX AUTOYMIN AUTOYMAX AUTOVAR DLL_LIB DLL_FUN DFDRAW
      \ NCDRAW XPLOT YPLOT
"}}}

" Syntax: Numbers"{{{
" Integer with - + or nothing in front
syn match xppInteger '\v[+-]=\d+' contained
syn match xppNumber '\v[+-]=\d+' contained
" Floating point number with decimal no E or e 
syn match xppNumber '\v[+-]=\d+\.\d*' contained
syn match xppNumber '\v[+-]=\d*\.\d+' contained
" Floating point like number with E and no decimal point (+,-)
syn match xppNumber '\v[+-]=\d+[eE][+-]=\d+' contained
"" Floating point like number with E and decimal point (+,-)
syn match xppNumber '\v[+-]=\d+\.\d*[eE][+-]=\d+' contained
syn match xppNumber '\v[+-]=\d*\.\d+[eE][+-]=\d+' contained
"}}}

" Syntax: Valid identifier"{{{
syn match xppIdentifier "\v[[:alpha:]][[:alnum:]_]*" contained
"}}}

" Syntax: Key=Value pairs"{{{
syn match xppVal '\v[^[:blank:]=,}{]*' contained transparent contains=xppNumber
syn match xppAssignOperator contained '\v\=' nextgroup=xppVal
syn match xppAssignOperatorErr contained '\v\s*\=\s+' nextgroup=xppVal contains=xppAssignOperator
syn match xppAssignOperatorErr contained '\v\s+\=\s*' nextgroup=xppVal contains=xppAssignOperator
syn match xppKey '\v\a\w*\ze\s*\=' contained nextgroup=xppAssignOperatorErr,xppAssignOperator
syn match xppKeyArray '\v\a\w*\[[[:digit:].]+\]*\ze\s*\=' contained contains=xppInteger nextgroup=xppAssignOperatorErr,xppAssignOperator
" Keepend is necessary. Otherwise xppVal continues on matching everything.
syn region xppKeyValPair start='\v\a\w*[\[\]0-9.]*\s*\=' end='\v\ze(,|}|$)' oneline keepend contained contains=xppKey,xppKeyArray
" Generic match for containing region xppKeyValPair
syn match xppKeyValMatch '\v[^=[:blank:]]+\s*\=.*$' contained contains=xppKeyValPair
"}}}

" Syntax: Key=Value pairs for options definitions. "{{{
" This is here because I don't want to highlight valid option names listed by
" xppOptionKeys anywhere else
syn match xppOptKey '\v<\w+\ze\s*\=' contained contains=xppOptionKeys nextgroup=xppAssignOperatorErr,xppAssignOperator
syn region xppOptKeyValPair start='\v\w+\s*\=' end='\v\ze(,|}|$)' contained oneline keepend contains=xppOptKey
syn match xppOptKeyValMatch '\v[^=[:blank:]]+\s*\=.*$' contained contains=xppOptKeyValPair
syn match xppOptionLineMarker '\v^\@' skipwhite nextgroup=xppOptKeyValMatch
"}}}

" Syntax: Set definition lines"{{{
" Keys in sets may contain both options and params
syn match xppBraceMatch "\v\{[^}]*\}" contained contains=xppBraceRegion
syn region xppBraceRegion start="{" end="}" contained oneline keepend contains=xppOptKeyValMatch
syn match xppSetNameMatch "[[:alpha:]][[:alnum:]]*" contained skipwhite nextgroup=xppBraceMatch 
syn match xppSetLineMarker '^set' skipwhite nextgroup=xppSetNameMatch
"}}}

" Syntax: Arithmetic operators."{{{
syn match xppOperator "\v[*/+-]" contained
"}}}

" Syntax: Top-level and inner (aux f=w kind) equation capture"{{{
syn keyword xppEqualsOperator = contained
" Right hand side of equations. xppIdentifier prevents the numbers inside a
" variable identifier to be highlighted as numbers.
syn match xppEquationRHS '\v\=\s*\zs.*$' contained contains=xppOperator,xppFuncs,xppNumber,xppIdentifier
syn match xppEquation '\v\a\w*\s*\=[^=]+' contained contains=xppEqualsOperator,xppEquationRHS
syn match xppEquationArray '\v\a\w*\[[[:digit:].]+\]\s*\=[^=]+' contained contains=xppEqualsOperator,xppEquationRHS,xppInteger

syn match xppTopEquation '\v^\a\w*\s*\=[^=]+' contains=xppEqualsOperator,xppEquationRHS
syn match xppTopEquation '\v^\a\w*\(.*\)\s*\=[^=]+' contains=xppEqualsOperator,xppEquationRHS
syn match xppTopEquationArray '\v^\a\w*\[[[:digit:].]+\]\s*\=[^=]+' contains=xppEqualsOperator,xppEquationRHS,xppInteger
"??
"syn match xppTopEquationArray '\v^\a\w*\(.*\)\[[[:digit:].]+\]\s*\=[^=]+' contains=xppEqualsOperator,xppEquationRHS
"}}}

" Syntax: State equations/variables"{{{
syn match xppStateVar "\vd\a\w*/dt" containedin=xppStateLineMatch
syn match xppStateVar "\v\a\w*'" containedin=xppStateLineMatch
syn match xppStateVarArray "\vd\a\w*\[[[:digit:].]+\]*/dt" containedin=xppStateLineMatch
syn match xppStateVarArray "\v\a\w*\[[[:digit:].]+\]*'" containedin=xppStateLineMatch
syn match xppStateLineMatch /\v^d\w*[\[\]0-9.]*\/dt.*$/ contains=xppEquationRHS
syn match xppStateLineMatch /\v^\w*[\[\]0-9.]*\'.*$/ contains=xppEquationRHS
"}}}

hi def link xppNumber               Constant
hi def link xppInteger              xppNumber
hi def link xppOperator             Operator
hi def link xppEqualsOperator       Special

" When there are spaces around an assignment operator (i.e., '=' symbol when setting
" parameters, options etc.) the extra spaces are highlighted as erroneous.
hi def link xppAssignOperatorErr    Error
hi def link xppKeyValDelim          Delimiter

hi def link xppKeywords             Keyword
hi def link xppKeyValTypeKeywords   Type
hi def link xppEqTypeKeywords       Type
hi def link xppOptionKeys           Macro

hi def link xppFuncs                Function
hi def link xppStateVar             Underlined

hi def link xppSetNameMatch         String

hi def link xppOptionLineMarker     Type
hi def link xppSetLineMarker        Type

hi def link xppComment              Comment
hi def link xppTodo                 Todo
hi def link xppFancyComment         SpecialComment

let b:current_syntax = "xppaut"

" vim: fdm=marker ts=8 sts=2 sw=2 expandtab
