; ============================================================================
; Function: sub_FFF0A775
; Address:  0xFFF0A775 - 0xFFF0A784 (size=15 bytes, chunks=1)
; ============================================================================

sub_FFF0A775:
  ; XREF IN: 0xFFF7D98C(Data_Offset)
  FFF0A775  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0A77B  F55707            btst    #7, 7[r5].b
  FFF0A77E  FCDB52            scgeu.l r5
  FFF0A781  EF51              mov.l   r5, r1
  FFF0A783  02                rts
