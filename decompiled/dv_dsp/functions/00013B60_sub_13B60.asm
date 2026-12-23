; ============================================================================
; Function: sub_13B60
; Address:  0x00013B60 - 0x00013B7A (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0x00014ABD (sub_14A30) [Code_Near_Call]
;   <- 0x00015C6D (sub_15A70) [Code_Near_Call]
; Callees (1):
;   -> 0x00013A84 (sub_13A84) [Code_Near_Call]
; ============================================================================

sub_13B60:
  ; XREF IN: 0x00014ABD(Code_Near_Call), 0x00015C6D(Code_Near_Call)
  00013B60  4EFF              aadd    #-1, SP
  00013B62  DC3120004571      btst    #2, *(#word_8AE2), TC1  ; XREF OUT: 0x00008AE2:word_8AE2
  00013B68  6674              bcc     loc_13B76, !TC1  ; XREF OUT: 0x00013B76:loc_13B76
  00013B6A  F431FFFB004571    and     #0FFFBh, *(#word_8AE2)  ; XREF OUT: 0x00008AE2:word_8AE2
  00013B71  3C34              mov     #3, T0
  00013B73  08FF0E            call    sub_13A84  ; XREF OUT: 0x00013A84:sub_13A84
loc_13B76:
  ; XREF IN: 0x00013B68(Code_Near_Jump)
  00013B76  4E01              aadd    #1, SP
  00013B78  4804              ret
