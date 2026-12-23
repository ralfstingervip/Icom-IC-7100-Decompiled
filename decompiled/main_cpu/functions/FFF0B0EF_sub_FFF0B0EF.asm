; ============================================================================
; Function: sub_FFF0B0EF
; Address:  0xFFF0B0EF - 0xFFF0B0FF (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF0B0EF:
  ; XREF IN: 0xFFF7DA48(Data_Offset)
  FFF0B0EF  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B0F5  F55401            btst    #4, 1[r5].b
  FFF0B0F8  FCDB52            scgeu.l r5
  FFF0B0FB  FD2015            mov.b   r5, [r1+]
  FFF0B0FE  02                rts
