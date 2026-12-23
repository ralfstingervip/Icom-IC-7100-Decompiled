; ============================================================================
; Function: sub_FFF00DB4
; Address:  0xFFF00DB4 - 0xFFF00DC2 (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0143F (sub_FFF0143F) [Code_Near_Jump]
; ============================================================================

sub_FFF00DB4:
  ; XREF IN: 0xFFF007D7(Data_Offset)
  FFF00DB4  EF12              mov.l   r1, r2
  FFF00DB6  FB12B0340100      mov.l   #byte_134B0, r1  ; XREF OUT: 0x000134B0:byte_134B0
  FFF00DBC  5B22              movu.b  r2, r2
  FFF00DBE  04810600          bra.a   sub_FFF0143F  ; XREF OUT: 0xFFF0143F:sub_FFF0143F
