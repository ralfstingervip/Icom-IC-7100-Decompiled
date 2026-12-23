; ============================================================================
; Function: sub_FFF35CCF
; Address:  0xFFF35CCF - 0xFFF35CD8 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF54CB8 (sub_FFF54BD1) [Code_Near_Call]
;   <- 0xFFF5C7CD (sub_FFF5C7B3) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF005CF (sub_FFF005CF) [Code_Near_Call]
; ============================================================================

sub_FFF35CCF:
  ; XREF IN: 0xFFF54CB8(Code_Near_Call), 0xFFF5C7CD(Code_Near_Jump)
  FFF35CCF  5B11              movu.b  r1, r1
  FFF35CD1  05FEA8FC          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
  FFF35CD5  6601              mov.l   #0, r1
  FFF35CD7  02                rts
