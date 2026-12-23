; ============================================================================
; Function: sub_FFF48918
; Address:  0xFFF48918 - 0xFFF48926 (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF486F2 (sub_FFF486BB) [Code_Near_Call]
;   <- 0xFFF54DDC (sub_FFF54DC9) [Code_Near_Jump]
; ============================================================================

sub_FFF48918:
  ; XREF IN: 0xFFF486F2(Code_Near_Call), 0xFFF54DDC(Code_Near_Jump)
  FFF48918  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF4891E  F455              btst    #5, [r5].b
  FFF48920  FCDB52            scgeu.l r5
  FFF48923  EF51              mov.l   r5, r1
  FFF48925  02                rts
