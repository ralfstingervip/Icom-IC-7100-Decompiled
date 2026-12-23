; ============================================================================
; Function: sub_FFF123AC
; Address:  0xFFF123AC - 0xFFF123AE (size=2 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF11A21 (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF11FA7 (sub_FFF11F21) [Code_Near_Call]
;   <- 0xFFF12424 (sub_FFF12419) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF123A0 (sub_FFF123A0) [Code_Near_Jump]
; ============================================================================

sub_FFF123AC:
  ; XREF IN: 0xFFF11A21(Code_Near_Call), 0xFFF11FA7(Code_Near_Call), 0xFFF12424(Code_Near_Jump)
  FFF123AC  2EF4              bra.b   sub_FFF123A0  ; XREF OUT: 0xFFF123A0:sub_FFF123A0
