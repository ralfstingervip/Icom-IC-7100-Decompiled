; ============================================================================
; Function: sub_FFF00F25
; Address:  0xFFF00F25 - 0xFFF00F33 (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0143F (sub_FFF0143F) [Code_Near_Jump]
; ============================================================================

sub_FFF00F25:
  ; XREF IN: 0xFFF00D58(Data_Offset)
  FFF00F25  EF12              mov.l   r1, r2
  FFF00F27  FB12B8340100      mov.l   #byte_134B8, r1  ; XREF OUT: 0x000134B8:byte_134B8
  FFF00F2D  5B22              movu.b  r2, r2
  FFF00F2F  04100500          bra.a   sub_FFF0143F  ; XREF OUT: 0xFFF0143F:sub_FFF0143F
