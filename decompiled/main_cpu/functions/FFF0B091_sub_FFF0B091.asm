; ============================================================================
; Function: sub_FFF0B091
; Address:  0xFFF0B091 - 0xFFF0B0A1 (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF0B091:
  ; XREF IN: 0xFFF7D9E8(Data_Offset)
  FFF0B091  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B097  F55601            btst    #6, 1[r5].b
  FFF0B09A  FCDB52            scgeu.l r5
  FFF0B09D  FD2015            mov.b   r5, [r1+]
  FFF0B0A0  02                rts
