; ============================================================================
; Function: sub_FFF0B0D9
; Address:  0xFFF0B0D9 - 0xFFF0B0EF (size=22 bytes, chunks=1)
; ============================================================================

sub_FFF0B0D9:
  ; XREF IN: 0xFFF7DA38(Data_Offset)
  FFF0B0D9  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B0DF  B14D              movu.b  5[r4], r5
  FFF0B0E1  6D95              shll    #19h, r5
  FFF0B0E3  69E5              shlr    #1Eh, r5
  FFF0B0E5  5B54              movu.b  r5, r4
  FFF0B0E7  6134              cmp     #3, r4
  FFF0B0E9  FCD010            sceq.b  [r1]
  FFF0B0EC  6211              add     #1, r1
  FFF0B0EE  02                rts
