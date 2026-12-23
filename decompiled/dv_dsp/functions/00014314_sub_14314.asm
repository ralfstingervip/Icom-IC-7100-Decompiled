; ============================================================================
; Function: sub_14314
; Address:  0x00014314 - 0x0001432E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00014389 (sub_1432E) [Code_Near_Call]
; ============================================================================

sub_14314:
  ; XREF IN: 0x00014389(Code_Near_Call)
  00014314  DC3170002D03      btst    #7, *(#word_5A06), TC1  ; XREF OUT: 0x00005A06:word_5A06
  0001431A  9674              xcc     !TC1
  0001431C  F431EFFF002DF6    and     #0EFFFh, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  00014323  9664              xcc     TC1
  00014325  F5311000002DF6    or      #1000h, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  0001432C  4804              ret
