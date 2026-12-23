; ============================================================================
; Function: sub_FFF0B653
; Address:  0xFFF0B653 - 0xFFF0B65F (size=12 bytes, chunks=1)
; ============================================================================

sub_FFF0B653:
  ; XREF IN: 0xFFF7DBE8(Data_Offset)
  FFF0B653  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0B659  B34D              movu.b  0Dh[r4], r5
  FFF0B65B  FD2015            mov.b   r5, [r1+]
  FFF0B65E  02                rts
