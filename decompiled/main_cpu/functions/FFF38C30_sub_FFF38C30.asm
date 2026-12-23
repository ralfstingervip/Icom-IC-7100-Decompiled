; ============================================================================
; Function: sub_FFF38C30
; Address:  0xFFF38C30 - 0xFFF38C41 (size=17 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2CDF0 (sub_FFF2CDF0) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38C30:
  ; XREF IN: 0xFFF38C45(Data_Offset)
  FFF38C30  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF38C36  5C45              movu.w  [r4], r5
  FFF38C38  5B51              movu.b  r5, r1
  FFF38C3A  05B641FF          bsr.a   sub_FFF2CDF0  ; XREF OUT: 0xFFF2CDF0:sub_FFF2CDF0
  FFF38C3E  38A0E7            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
