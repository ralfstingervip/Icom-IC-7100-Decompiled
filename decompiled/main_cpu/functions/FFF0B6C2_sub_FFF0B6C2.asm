; ============================================================================
; Function: sub_FFF0B6C2
; Address:  0xFFF0B6C2 - 0xFFF0B6D1 (size=15 bytes, chunks=1)
; ============================================================================

sub_FFF0B6C2:
  ; XREF IN: 0xFFF7DC68(Data_Offset)
  FFF0B6C2  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0B6C8  F456              btst    #6, [r5].b
  FFF0B6CA  FCDB52            scgeu.l r5
  FFF0B6CD  FD2015            mov.b   r5, [r1+]
  FFF0B6D0  02                rts
