; ============================================================================
; Function: sub_FFF0B0C9
; Address:  0xFFF0B0C9 - 0xFFF0B0D9 (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF0B0C9:
  ; XREF IN: 0xFFF7DA28(Data_Offset)
  FFF0B0C9  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B0CF  B24D              movu.b  9[r4], r5
  FFF0B0D1  6125              cmp     #2, r5
  FFF0B0D3  FCD010            sceq.b  [r1]
  FFF0B0D6  6211              add     #1, r1
  FFF0B0D8  02                rts
