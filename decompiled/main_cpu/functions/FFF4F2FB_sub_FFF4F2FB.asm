; ============================================================================
; Function: sub_FFF4F2FB
; Address:  0xFFF4F2FB - 0xFFF4F2FF (size=4 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4E177 (sub_FFF4E101) [Code_Near_Call]
;   <- 0xFFF4E206 (sub_FFF4E101) [Code_Near_Call]
;   <- 0xFFF4E24B (sub_FFF4E101) [Code_Near_Call]
;   <- 0xFFF4E366 (sub_FFF4E38A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Jump]
; ============================================================================

sub_FFF4F2FB:
  ; XREF IN: 0xFFF4E177(Code_Near_Call), 0xFFF4E206(Code_Near_Call), 0xFFF4E24B(Code_Near_Call), 0xFFF4E366(Code_Near_Call)
  FFF4F2FB  0404FCFE          bra.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
