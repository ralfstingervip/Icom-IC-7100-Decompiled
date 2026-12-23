; ============================================================================
; Function: sub_FFF0B706
; Address:  0xFFF0B706 - 0xFFF0B714 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF0B706:
  ; XREF IN: 0xFFF7DC88(Data_Offset)
  FFF0B706  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0B70C  5A457F01          movu.b  17Fh[r4], r5
  FFF0B710  FD2015            mov.b   r5, [r1+]
  FFF0B713  02                rts
