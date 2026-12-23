; ============================================================================
; Function: sub_FFF4D466
; Address:  0xFFF4D466 - 0xFFF4D470 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5314E (sub_FFF5310F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5A847 (sub_FFF5A847) [Code_Near_Call]
;   -> 0xFFF4F8EB (sub_FFF4F8EB) [Code_Near_Jump]
; ============================================================================

sub_FFF4D466:
  ; XREF IN: 0xFFF5314E(Code_Near_Call)
  FFF4D466  5B11              movu.b  r1, r1
  FFF4D468  05DFD300          bsr.a   sub_FFF5A847  ; XREF OUT: 0xFFF5A847:sub_FFF5A847
  FFF4D46C  047F2400          bra.a   sub_FFF4F8EB  ; XREF OUT: 0xFFF4F8EB:sub_FFF4F8EB
