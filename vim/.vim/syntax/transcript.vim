" Vim syntax file
" Language: transcript

if exists("b:current_syntax")
  finish
endif

syn match transcriptValue "\v[_A-Za-z0-9]+\=\zs[_A-Za-z0-9]+"
syn match transcriptKey "\v[_A-Za-z0-9]+\ze\=[_A-Za-z0-9]+"
syn match transcriptValue "\v[_A-Za-z0-9]+:\zs[_A-Za-z0-9]+"
"syn match transcriptKey "\v[_A-Za-z0-9]+\ze:[_A-Za-z0-9]+"

" containedin=listerComment
syn match transcriptNum "\v\=\zs[_0-9a-fx]+\ze[ \t,:]"
syn match transcriptNum "\v:\zs[_0-9a-f]+\ze[ \t,:]"
syn match transcriptNum "\v#\zs[_0-9a-f]+\ze[ \t,:]"
syn match transcriptNum "\v0x[_0-9a-f]+\ze[ \t,:]"

syn match transcriptComment "\v;.*$"
syn match transcriptComment "===>"
syn match transcriptInst "<==="
syn match transcriptComment "=====================>"
syn match transcriptComment "RECEIVED"
syn match transcriptNum "REQUESTED"

syn match transcriptGPR "\v\b\([WX][0-9]|[WX][12][0-9]|[WX]30\)\b"
syn match transcriptGPR "\v\b\([WX][012345679]\)\b"
syn match transcriptGPR "\v[WX][0-9]+"

syn keyword transcriptInst ADC ADCS ADD ADDG ADDS ADR ADRP AND ANDS ASR ASRV AT
syn keyword transcriptInst AUTDA AUTDZA AUTIA AUTIA1716 AUTIASP AUTIAZ AUTIZA
syn keyword transcriptInst AUTDB AUTDZB AUTIB AUTIB1716 AUTIBSP AUTIBZ AUTIBA
syn keyword transcriptInst AXFLAG B BFC BFI BFM BFXIL BIC BICS BL BLR BLRAA
syn keyword transcriptInst BLRAAZ BLRAB BLRABZ BR BRAA BRAAZ BRAB BRABZ BRK BTI
syn keyword transcriptInst CASB CASAB CASALB CASLB CASH CASAH CASALH CASLH
syn keyword transcriptInst CASP CASPA CASPAL CASPL CAS CASA CASAL CASL CBNZ CBZ
syn keyword transcriptInst CCMN CCMP CFINV CFP CINC CINV CLREX CLS CLZ CMN CMP
syn keyword transcriptInst CMPP CNEG CPP CRC32B CRC32H CRC32W CRC32X CRC32CB
syn keyword transcriptInst CRC32CH CRC32CW CRC32CX CSDB CSEL CSET CSETM CSINC
syn keyword transcriptInst CSINV CSNEG DC DCPS1 DCPS2 DCPS3 DGB DMB DRPS DSB
syn keyword transcriptInst DVP EON EOR ERET ERETAA ERETAB ESB EXTR GMI HINT
syn keyword transcriptInst HLT HVC IC IRG ISB LDADDB LDADDAB LDADDALB LDADDLB
syn keyword transcriptInst LDADDH LDADDAH LDADDALH LDADDLH LDADD LDADDA LDADDAL
syn keyword transcriptInst LDADDL LDAPR LDAPRB LDAPRH LDAPUR LDAPURB LDAPURH
syn keyword transcriptInst LDAPURSB LDAPURSH LDAPURSW LDAR LDARB LDARH LDAXP
syn keyword transcriptInst LDAXR LDAXRB LDAXRH LDCLRB LDCLRAB LDCLRALB LDCLRLB
syn keyword transcriptInst LDCLRH LDCLRAH LDCLRALH LDCLRLH LDCLR LDCLRA LDCLRAL
syn keyword transcriptInst LDCLRL LDERB LDEORAB LDEORALB LDEORLB LDEORH LDEORAH
syn keyword transcriptInst LDEORALH LDEORLH LDEOR LDEORA LDEORAL LDEORL LDG
syn keyword transcriptInst LDGM LDLARB LDLARH LDLAR LDNP LDP LDPSW LDR LDRAA
syn keyword transcriptInst LDRAB LDRB LDRH LDRSB LDRSH LDRSW LDTR LDTRB LDTRH
syn keyword transcriptInst LSL LSLV LSR LSRV MADD MNEG MOV MOVK MOVN MOVZ MOVI MRS
syn keyword transcriptInst MSR MSUB MUL MVN NEG NEGS NGC NGCS NOP ORN ORR PACDA
syn keyword transcriptInst PACDZA PACDB PACDZB PACGA PACIA PACIA1716 PACIAZ
syn keyword transcriptInst PACIZA PACIB PACIB1716 PACIBSP PACIBZ PACIZB PRFM
syn keyword transcriptInst PRFUM PSSBB RBIT RET RETAA RETAB REV REV16 REV32
syn keyword transcriptInst REV64 RMIF ROR RORV SB SBC SBCS SBFIZ SBFM SBFX SDIV
syn keyword transcriptInst SETF8 SETF16 SEV SEVL SMADDL SMC SMNEGL SMSUBL SMULH
syn keyword transcriptInst SMULL SSBB ST2G STADDB STADDLB STADDH STADDLH STADD
syn keyword transcriptInst STADDL STCLRB STCRLB STCLRH STCLRLH STCLR STCLRL
syn keyword transcriptInst STEORB STEORLB STEORH STEORLH STEOR STEORL STG STGM
syn keyword transcriptInst STGP STLLRB STLLRH STLLR STLR STLRB STLRH STLUR
syn keyword transcriptInst STLURB STLURH STLXP STLXR STLXRB STLXRH STNP STP STR
syn keyword transcriptInst STRB STRH STSETB STSETLB STSETH STSETLB STSET STSETL
syn keyword transcriptInst STTR STTRB STTRH STUR STURB STURH STXP STXR STXRB
syn keyword transcriptInst STXRH STZ2G STZG STZGM SUB SUBG SUBP SUBPS SUBS SVC
syn keyword transcriptInst SXTB SXTH SXTW SYS SYSL TBNZ TBZ TLBI TST UBFIZ
syn keyword transcriptInst UBFM UBFX UDF UDIV UMADDL UMNEGL UMSUBL UMULH UMULL
syn keyword transcriptInst UXTB UXTH WFE WFI XAFLAG XPACD XPACI XPACLRI YIELD
syn keyword transcriptInst SWPB SWPAB SWPALB SWPLB SWPH SWPAH SWPALH SWPLH
syn keyword transcriptInst SWP SWPA SWPAL SWPL ABS ADDHN ADDHN2 ADDP ADDV AESD
syn keyword transcriptInst AESE AESIMC AESMC BCAX BFCVT BFCVTN BFCVTN2 BFDOT
syn keyword transcriptInst BFMLALB BFMLALT BFMLALB BFMLALT BFMMLA BIF BIT BSL
syn keyword transcriptInst CMEQ CMGE CMGT CMHI CMHS CMLE CMLT CMTST CNT DUP
syn keyword transcriptInst EOR3 EXT FABD FABS FACGE FACGT FADD FADDP FCADD
syn keyword transcriptInst FCCMP FCCMPE FCMEQ FCMGE FCMGT FCMLA FCMLE FCMLT
syn keyword transcriptInst FCMP FCMPE FCSEL FCVT FCVTAS FCVTAU FCVTL FCVTL2
syn keyword transcriptInst FDIV FJCVTZS FMADD FMAX FMAXNM FMAXNMP FMAXNMV
syn keyword transcriptInst FMAXP FMAXV FMIN FMINNM FMINMP FIMINMV FMINP FMINV
syn keyword transcriptInst FMLA FMLAL FMLAL2 FMLS FMOV FMSUB FMUL SHL SHLL
syn keyword transcriptInst SHLL2 SHRN SHRN2 SH SUB SLI SMOV SQABS SQADD SQNEG

syn match transcriptError "\v:\zsE\ze:"
syn match transcriptError "changed  mismatch"
syn match transcriptError "Error"
syn match transcriptError "ERROR"
syn match transcriptError "error"
syn match transcriptError "TRACE FAILED"
syn match transcriptError "\v[mM]ismatch"
syn match transcriptError "\v[mM]ismatched"

syn match transcriptNum "INFO"
syn match transcriptInst "DEBUG"
syn keyword transcriptType WARNING WARN
syn match transcriptError "CRITICAL"
syn match transcriptType ":\zsI\ze:"

syn match transcriptBracket "\v[\[\](){}]"
syn match transcriptOp "<-"
syn match transcriptOp "->"

syn match transcriptBlock "\vuvm_test_top\.m_env\.cpu\.\zs[a-zA-Z_0-9]+"

syn match transcriptKey "\v([a-fA-F]+)@=\:"

let b:current_syntax = "transcript"
" Valid highlight types are:
" Type, Number, Comment, Statement, Error, Special, Todo, Identifier
" hi def link name type
hi def link transcriptNum Number
hi def link transcriptInst Special
hi def link transcriptGPR Type
hi def link transcriptError Error
hi def link transcriptType Type
hi def link transcriptBracket Special
"hi def link transcriptOp Identifier
hi def link transcriptComment Todo 
hi def link transcriptKey Type
hi def link transcriptBlock Special
hi def link transcriptValue Statement
