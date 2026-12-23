" Vim syntax file
" Language: Tarmac Trace file format

if exists("b:current_syntax")
  finish
endif

syn match traceScale "\<clk\>"

syn match traceType "\<IT\>"
syn match traceType "\<IS\>"
syn match traceType "\<FD\>"
syn match traceType "\<FI\>"
syn match traceType "\<FR\>"
syn match traceType "\<R\>"
syn match traceType "\<CACHE MAINTENANCE\>"
syn match traceType "\<CACHE\>"
syn match traceType "\<TTW\>"
syn match traceType "\<TTU\>"
syn match traceType "\<TLB\>"
syn match traceType "\<WALKCACHE\>"
syn match traceType "\<E\>"
syn match traceType "\v M[RW][1248] "
syn match traceType "\v M[RW][1248][XTL] "
syn match traceType "\v B[RW]\d[ID][LX_][P_][SN] "

syn match traceLabel "\v[A-Za-z0-9_\+]+:"

syn match traceDisasm "\v : .*"

syn match traceGPR "\v[XW][0-9][0-9]?"

syn match traceSPR "\v[A-Z0-9_]+_EL[0-3]"
syn match traceSPR "\<cpsr\>"
syn match traceSPR "\vSPSR_..."
syn match traceSPR "\<DBGDSCRext\>"

"syn match traceNumber "\v#[0-9]+" containedin=traceDisasm
"syn match traceNumber "\v#0[xX][0-9a-fA-F]+" containedin=traceDisasm
"syn match traceNumber "\v[0-9a-fA-F]+"
syn match traceNumber "\v\) [0-9a-fA-F]+"

let b:current_syntax = "lister"

" Valid highlight types are:
" Type, Number, Comment, Statement, Error, Special, Todo, Identifiier
" hi def link name type

hi def link traceType Statement
hi def link traceGPR Type
hi def link traceSPR Type
hi def link traceNumber Number
hi def link traceDisasm Identifier
hi def link traceLabel Identifier
