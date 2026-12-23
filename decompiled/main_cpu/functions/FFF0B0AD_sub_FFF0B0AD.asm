; ============================================================================
; Function: sub_FFF0B0AD
; Address:  0xFFF0B0AD - 0xFFF0B0BD (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF0B0AD:
  ; XREF IN: 0xFFF7DA08(Data_Offset)
  FFF0B0AD  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B0B3  F55701            btst    #7, 1[r5].b
  FFF0B0B6  FCDB52            scgeu.l r5
  FFF0B0B9  FD2015            mov.b   r5, [r1+]
  FFF0B0BC  02                rts
