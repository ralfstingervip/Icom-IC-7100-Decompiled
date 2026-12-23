; ============================================================================
; Function: sub_FFF4D5AA
; Address:  0xFFF4D5AA - 0xFFF4D5B4 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5315B (sub_FFF5310F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5A877 (sub_FFF5A877) [Code_Near_Call]
;   -> 0xFFF4F916 (sub_FFF4F916) [Code_Near_Jump]
; ============================================================================

sub_FFF4D5AA:
  ; XREF IN: 0xFFF5315B(Code_Near_Call)
  FFF4D5AA  5B11              movu.b  r1, r1
  FFF4D5AC  05CBD200          bsr.a   sub_FFF5A877  ; XREF OUT: 0xFFF5A877:sub_FFF5A877
  FFF4D5B0  04662300          bra.a   sub_FFF4F916  ; XREF OUT: 0xFFF4F916:sub_FFF4F916
