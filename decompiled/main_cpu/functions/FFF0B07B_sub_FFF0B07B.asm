; ============================================================================
; Function: sub_FFF0B07B
; Address:  0xFFF0B07B - 0xFFF0B091 (size=22 bytes, chunks=1)
; ============================================================================

sub_FFF0B07B:
  ; XREF IN: 0xFFF7D9D8(Data_Offset)
  FFF0B07B  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B081  B14D              movu.b  5[r4], r5
  FFF0B083  6D95              shll    #19h, r5
  FFF0B085  69E5              shlr    #1Eh, r5
  FFF0B087  5B54              movu.b  r5, r4
  FFF0B089  6124              cmp     #2, r4
  FFF0B08B  FCD010            sceq.b  [r1]
  FFF0B08E  6211              add     #1, r1
  FFF0B090  02                rts
