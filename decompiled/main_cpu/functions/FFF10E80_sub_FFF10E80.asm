; ============================================================================
; Function: sub_FFF10E80
; Address:  0xFFF10E80 - 0xFFF10E8E (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF10E80:
  FFF10E80  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10E86  F457              btst    #7, [r5].b
  FFF10E88  FCDB52            scgeu.l r5
  FFF10E8B  EF51              mov.l   r5, r1
  FFF10E8D  02                rts
