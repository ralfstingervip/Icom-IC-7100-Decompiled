; ============================================================================
; Function: sub_FFF34181
; Address:  0xFFF34181 - 0xFFF34199 (size=24 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C498 (sub_FFF2C498) [Code_Near_Jump]
; ============================================================================

sub_FFF34181:
  ; XREF IN: 0xFFF7FAFC(Data_Offset)
  FFF34181  F81401            mov.b   #1, [r1]
  FFF34184  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF3418A  5C41              movu.w  [r4], r1
  FFF3418C  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34192  4841              add     [r4], r1
  FFF34194  5B11              movu.b  r1, r1
  FFF34196  380283            bra.w   sub_FFF2C498  ; XREF OUT: 0xFFF2C498:sub_FFF2C498
