; ============================================================================
; Function: sub_FFF3BA98
; Address:  0xFFF3BA98 - 0xFFF3BAA5 (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3BA98:
  ; XREF IN: 0xFFF86790(Data_Offset), 0xFFF867A8(Data_Offset)
  FFF3BA98  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF3BA9E  F8499100          mov.w   #91h, [r4]
  FFF3BAA2  3835F6            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
