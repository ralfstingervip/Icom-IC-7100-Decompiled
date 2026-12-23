; ============================================================================
; Function: sub_FFF4D0E1
; Address:  0xFFF4D0E1 - 0xFFF4D0E7 (size=6 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4D04D (sub_FFF4D040) [Code_Near_Call]
;   <- 0xFFF4D083 (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0B7 (sub_FFF4D0A0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF571F5 (sub_FFF571F5) [Code_Near_Jump]
; ============================================================================

sub_FFF4D0E1:
  ; XREF IN: 0xFFF4D04D(Code_Near_Call), 0xFFF4D083(Code_Near_Call), 0xFFF4D0B7(Code_Near_Call)
  FFF4D0E1  5B11              movu.b  r1, r1
  FFF4D0E3  0412A100          bra.a   sub_FFF571F5  ; XREF OUT: 0xFFF571F5:sub_FFF571F5
