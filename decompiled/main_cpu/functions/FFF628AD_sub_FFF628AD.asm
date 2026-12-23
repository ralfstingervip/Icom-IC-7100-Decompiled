; ============================================================================
; Function: sub_FFF628AD
; Address:  0xFFF628AD - 0xFFF628B7 (size=10 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF629A9 (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF629DF (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF62BAE (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF62BE4 (sub_FFF62B00) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Jump]
; ============================================================================

sub_FFF628AD:
  ; XREF IN: 0xFFF629A9(Code_Near_Call), 0xFFF629DF(Code_Near_Call), 0xFFF62BAE(Code_Near_Call), 0xFFF62BE4(Code_Near_Call)
  FFF628AD  05C9EBFF          bsr.a   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF628B1  754244            mov.l   #44h, r2 ; 'D'
  FFF628B4  3863FF            bra.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
