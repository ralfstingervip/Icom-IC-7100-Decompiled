; ============================================================================
; Function: sub_FFF380F5
; Address:  0xFFF380F5 - 0xFFF380FB (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38115 (sub_FFF38113) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4B787 (sub_FFF4B787) [Code_Near_Jump]
; ============================================================================

sub_FFF380F5:
  ; XREF IN: 0xFFF38115(Code_Near_Call), 0xFFF802F8(Data_Offset)
  FFF380F5  5B11              movu.b  r1, r1
  FFF380F7  04903601          bra.a   sub_FFF4B787  ; XREF OUT: 0xFFF4B787:sub_FFF4B787
