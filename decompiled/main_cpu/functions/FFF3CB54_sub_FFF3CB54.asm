; ============================================================================
; Function: sub_FFF3CB54
; Address:  0xFFF3CB54 - 0xFFF3CB61 (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF06BE1 (sub_FFF06BE1) [Code_Near_Jump]
; ============================================================================

sub_FFF3CB54:
  ; XREF IN: 0xFFF82930(Data_Offset)
  FFF3CB54  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3CB5A  595169            movu.b  69h[r5], r1
  FFF3CB5D  0484A0FC          bra.a   sub_FFF06BE1  ; XREF OUT: 0xFFF06BE1:sub_FFF06BE1
