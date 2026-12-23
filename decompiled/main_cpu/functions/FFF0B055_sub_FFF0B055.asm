; ============================================================================
; Function: sub_FFF0B055
; Address:  0xFFF0B055 - 0xFFF0B065 (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF0B055:
  ; XREF IN: 0xFFF7D9B8(Data_Offset)
  FFF0B055  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B05B  B24D              movu.b  9[r4], r5
  FFF0B05D  6115              cmp     #1, r5
  FFF0B05F  FCD010            sceq.b  [r1]
  FFF0B062  6211              add     #1, r1
  FFF0B064  02                rts
