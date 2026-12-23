; ============================================================================
; Function: sub_FFF38D0B
; Address:  0xFFF38D0B - 0xFFF38D1C (size=17 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C977 (sub_FFF2C977) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38D0B:
  ; XREF IN: 0xFFF38D20(Data_Offset)
  FFF38D0B  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF38D11  5C45              movu.w  [r4], r5
  FFF38D13  5B51              movu.b  r5, r1
  FFF38D15  05623CFF          bsr.a   sub_FFF2C977  ; XREF OUT: 0xFFF2C977:sub_FFF2C977
  FFF38D19  38C5E6            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
