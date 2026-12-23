; ============================================================================
; Function: sub_FFF382CC
; Address:  0xFFF382CC - 0xFFF382D2 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3830C (sub_FFF3830A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4B9F6 (sub_FFF4B9F6) [Code_Near_Jump]
; ============================================================================

sub_FFF382CC:
  ; XREF IN: 0xFFF3830C(Code_Near_Call), 0xFFF80358(Data_Offset)
  FFF382CC  5B11              movu.b  r1, r1
  FFF382CE  04283701          bra.a   sub_FFF4B9F6  ; XREF OUT: 0xFFF4B9F6:sub_FFF4B9F6
