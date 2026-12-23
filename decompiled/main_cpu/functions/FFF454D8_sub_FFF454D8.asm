; ============================================================================
; Function: sub_FFF454D8
; Address:  0xFFF454D8 - 0xFFF454E8 (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF454D8:
  FFF454D8  FB5209DC0000      mov.l   #byte_DC09, r5  ; XREF OUT: 0x0000DC09:byte_DC09
  FFF454DE  5851              movu.b  [r5], r1
  FFF454E0  6C81              shll    #8, r1
  FFF454E2  495101            add     1[r5], r1
  FFF454E5  5F11              movu.w  r1, r1
  FFF454E7  02                rts
