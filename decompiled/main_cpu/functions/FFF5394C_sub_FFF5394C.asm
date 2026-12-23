; ============================================================================
; Function: sub_FFF5394C
; Address:  0xFFF5394C - 0xFFF53958 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF53A12 (sub_FFF53958) [Code_Near_Call]
;   <- 0xFFF53A98 (sub_FFF53A1D) [Code_Near_Call]
;   <- 0xFFF53FC3 (sub_FFF53F5F) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF4F916 (sub_FFF4F916) [Code_Near_Call]
;   -> 0xFFF4F8EB (sub_FFF4F8EB) [Code_Near_Call]
;   -> 0xFFF4F869 (sub_FFF4F869) [Code_Near_Jump]
; ============================================================================

sub_FFF5394C:
  ; XREF IN: 0xFFF53A12(Code_Near_Call), 0xFFF53A98(Code_Near_Call), 0xFFF53FC3(Code_Near_Jump)
  FFF5394C  05CABFFF          bsr.a   sub_FFF4F916  ; XREF OUT: 0xFFF4F916:sub_FFF4F916
  FFF53950  059BBFFF          bsr.a   sub_FFF4F8EB  ; XREF OUT: 0xFFF4F8EB:sub_FFF4F8EB
  FFF53954  0415BFFF          bra.a   sub_FFF4F869  ; XREF OUT: 0xFFF4F869:sub_FFF4F869
