; ============================================================================
; Function: sub_FFF3BE02
; Address:  0xFFF3BE02 - 0xFFF3BE10 (size=14 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF09549 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF1CDA6 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF1E530 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF24E2F (sub_FFF24D59) [Code_Near_Call]
;   <- 0xFFF268F4 (sub_FFF268D9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BD1D (sub_FFF3BD1D) [Code_Near_Call]
; ============================================================================

sub_FFF3BE02:
  ; XREF IN: 0xFFF09549(Code_Near_Call), 0xFFF1CDA6(Code_Near_Call), 0xFFF1E530(Code_Near_Call), 0xFFF24E2F(Code_Near_Call), 0xFFF268F4(Code_Near_Call)
  FFF3BE02  5F11              movu.w  r1, r1
  FFF3BE04  3919FF            bsr.w   sub_FFF3BD1D  ; XREF OUT: 0xFFF3BD1D:sub_FFF3BD1D
  FFF3BE07  F51313            btst    #3, 13h[r1].b
  FFF3BE0A  FCDB52            scgeu.l r5
  FFF3BE0D  EF51              mov.l   r5, r1
  FFF3BE0F  02                rts
