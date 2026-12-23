; ============================================================================
; Function: sub_142FA
; Address:  0x000142FA - 0x00014314 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00014386 (sub_1432E) [Code_Near_Call]
; ============================================================================

sub_142FA:
  ; XREF IN: 0x00014386(Code_Near_Call)
  000142FA  DC3170002D01      btst    #7, *(#word_5A02), TC1  ; XREF OUT: 0x00005A02:word_5A02
  00014300  9674              xcc     !TC1
  00014302  F431F7FF002DF6    and     #0F7FFh, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  00014309  9664              xcc     TC1
  0001430B  F5310800002DF6    or      #800h, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  00014312  4804              ret
