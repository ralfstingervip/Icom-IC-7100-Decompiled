; ============================================================================
; Function: sub_FFF0B036
; Address:  0xFFF0B036 - 0xFFF0B045 (size=15 bytes, chunks=1)
; ============================================================================

sub_FFF0B036:
  ; XREF IN: 0xFFF7D998(Data_Offset)
  FFF0B036  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B03C  F451              btst    #1, [r5].b
  FFF0B03E  FCDB52            scgeu.l r5
  FFF0B041  FD2015            mov.b   r5, [r1+]
  FFF0B044  02                rts
