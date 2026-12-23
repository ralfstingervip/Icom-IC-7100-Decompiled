; ============================================================================
; Function: sub_FFF0AEAB
; Address:  0xFFF0AEAB - 0xFFF0AEC3 (size=24 bytes, chunks=1)
; ============================================================================

sub_FFF0AEAB:
  ; XREF IN: 0xFFF7D778(Data_Offset)
  FFF0AEAB  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF0AEB1  FB326381F9FF      mov.l   #off_FFF98163, r3  ; XREF OUT: 0xFFF98163:off_FFF98163
  FFF0AEB7  F455              btst    #5, [r5].b
  FFF0AEB9  FCDB52            scgeu.l r5
  FFF0AEBC  FEC534            movu.b  [r5, r3], r4
  FFF0AEBF  FD2014            mov.b   r4, [r1+]
  FFF0AEC2  02                rts
