; ============================================================================
; Function: sub_FFF43B75
; Address:  0xFFF43B75 - 0xFFF43B83 (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43B19 (sub_FFF43AA4) [Code_Near_Call]
;   <- 0xFFF43E4D (sub_FFF43DFA) [Code_Near_Call]
; ============================================================================

sub_FFF43B75:
  ; XREF IN: 0xFFF43B19(Code_Near_Call), 0xFFF43E4D(Code_Near_Call)
  FFF43B75  FB12B6DB0000      mov.l   #byte_DBB6, r1  ; XREF OUT: 0x0000DBB6:byte_DBB6
  FFF43B7B  6683              mov.l   #8, r3
  FFF43B7D  754220            mov.l   #20h, r2 ; ' '
  FFF43B80  7F88              sstr.b
  FFF43B82  02                rts
