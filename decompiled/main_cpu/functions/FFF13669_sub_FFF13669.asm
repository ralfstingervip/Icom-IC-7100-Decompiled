; ============================================================================
; Function: sub_FFF13669
; Address:  0xFFF13669 - 0xFFF1366C (size=3 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF13674 (sub_FFF1366C) [Code_Near_Call]
;   <- 0xFFF1377B (sub_FFF1374C) [Code_Near_Call]
;   <- 0xFFF13785 (sub_FFF1374C) [Code_Near_Call]
;   <- 0xFFF137F5 (sub_FFF137C6) [Code_Near_Call]
;   <- 0xFFF137FF (sub_FFF137C6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF13887 (sub_FFF13887) [Code_Near_Jump]
; ============================================================================

sub_FFF13669:
  ; XREF IN: 0xFFF13674(Code_Near_Call), 0xFFF1377B(Code_Near_Call), 0xFFF13785(Code_Near_Call), 0xFFF137F5(Code_Near_Call), 0xFFF137FF(Code_Near_Call)
  FFF13669  381E02            bra.w   sub_FFF13887  ; XREF OUT: 0xFFF13887:sub_FFF13887
