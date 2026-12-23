; ============================================================================
; Function: sub_FFF48A01
; Address:  0xFFF48A01 - 0xFFF48A0F (size=14 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF30BE8 (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF312F6 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF48A0F (sub_FFF48A0F) [Code_Near_Call]
;   <- 0xFFF54BF5 (sub_FFF54BD1) [Code_Near_Call]
; ============================================================================

sub_FFF48A01:
  ; XREF IN: 0xFFF30BE8(Code_Near_Call), 0xFFF312F6(Code_Near_Call), 0xFFF48A0F(Code_Near_Call), 0xFFF54BF5(Code_Near_Call)
  FFF48A01  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF48A07  F453              btst    #3, [r5].b
  FFF48A09  FCDB52            scgeu.l r5
  FFF48A0C  EF51              mov.l   r5, r1
  FFF48A0E  02                rts
