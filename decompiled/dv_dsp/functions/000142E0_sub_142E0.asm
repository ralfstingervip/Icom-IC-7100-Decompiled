; ============================================================================
; Function: sub_142E0
; Address:  0x000142E0 - 0x000142FA (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00014383 (sub_1432E) [Code_Near_Call]
; ============================================================================

sub_142E0:
  ; XREF IN: 0x00014383(Code_Near_Call)
  000142E0  DC3120002D01      btst    #2, *(#word_5A02), TC1  ; XREF OUT: 0x00005A02:word_5A02
  000142E6  9674              xcc     !TC1
  000142E8  F431FFBF002DF6    and     #0FFBFh, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  000142EF  9664              xcc     TC1
  000142F1  F5310040002DF6    or      #40h, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  000142F8  4804              ret
