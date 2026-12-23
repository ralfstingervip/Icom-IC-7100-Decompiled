; ============================================================================
; Function: sub_FFF0B065
; Address:  0xFFF0B065 - 0xFFF0B07B (size=22 bytes, chunks=1)
; ============================================================================

sub_FFF0B065:
  ; XREF IN: 0xFFF7D9C8(Data_Offset)
  FFF0B065  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B06B  B14D              movu.b  5[r4], r5
  FFF0B06D  6D95              shll    #19h, r5
  FFF0B06F  69E5              shlr    #1Eh, r5
  FFF0B071  5B54              movu.b  r5, r4
  FFF0B073  6114              cmp     #1, r4
  FFF0B075  FCD010            sceq.b  [r1]
  FFF0B078  6211              add     #1, r1
  FFF0B07A  02                rts
