; ============================================================================
; Function: sub_FFF0B5E2
; Address:  0xFFF0B5E2 - 0xFFF0B5FB (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF0B5E2:
  ; XREF IN: 0xFFF7DA98(Data_Offset)
  FFF0B5E2  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B5E8  FB32D6C00000      mov.l   #byte_C0D6, r3  ; XREF OUT: 0x0000C0D6:byte_C0D6
  FFF0B5EE  F55601            btst    #6, 1[r5].b
  FFF0B5F1  FCDB52            scgeu.l r5
  FFF0B5F4  FEC534            movu.b  [r5, r3], r4
  FFF0B5F7  FD2014            mov.b   r4, [r1+]
  FFF0B5FA  02                rts
