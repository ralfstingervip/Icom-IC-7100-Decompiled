; ============================================================================
; Function: sub_FFF628A3
; Address:  0xFFF628A3 - 0xFFF628AD (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF64768 (sub_FFF64753) [Code_Near_Call]
;   <- 0xFFF649E2 (sub_FFF649B2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Jump]
; ============================================================================

sub_FFF628A3:
  ; XREF IN: 0xFFF64768(Code_Near_Call), 0xFFF649E2(Code_Near_Call)
  FFF628A3  0562EBFF          bsr.a   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF628A7  754244            mov.l   #44h, r2 ; 'D'
  FFF628AA  386DFF            bra.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
