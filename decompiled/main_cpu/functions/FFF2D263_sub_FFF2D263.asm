; ============================================================================
; Function: sub_FFF2D263
; Address:  0xFFF2D263 - 0xFFF2D26F (size=12 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF17AE8 (sub_FFF17AE8) [Code_Near_Jump]
; ============================================================================

sub_FFF2D263:
  ; XREF IN: 0xFFF85C2C(Data_Offset)
  FFF2D263  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D269  B059              movu.b  1[r5], r1
  FFF2D26B  047DA8FE          bra.a   sub_FFF17AE8  ; XREF OUT: 0xFFF17AE8:sub_FFF17AE8
