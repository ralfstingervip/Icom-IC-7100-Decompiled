; ============================================================================
; Function: sub_FFF4D0DD
; Address:  0xFFF4D0DD - 0xFFF4D0E1 (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF37FD2 (sub_FFF37FD2) [Code_Near_Jump]
;   <- 0xFFF518D8 (sub_FFF518BD) [Code_Near_Call]
;   <- 0xFFF51B47 (sub_FFF51B28) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF571E9 (sub_FFF571E9) [Code_Near_Jump]
; ============================================================================

sub_FFF4D0DD:
  ; XREF IN: 0xFFF37FD2(Code_Near_Jump), 0xFFF518D8(Code_Near_Call), 0xFFF51B47(Code_Near_Call)
  FFF4D0DD  040CA100          bra.a   sub_FFF571E9  ; XREF OUT: 0xFFF571E9:sub_FFF571E9
