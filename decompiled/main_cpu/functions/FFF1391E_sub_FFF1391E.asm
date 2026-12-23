; ============================================================================
; Function: sub_FFF1391E
; Address:  0xFFF1391E - 0xFFF1392D (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF664CD (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF68515 (sub_FFF68513) [Code_Near_Call]
; ============================================================================

sub_FFF1391E:
  ; XREF IN: 0xFFF664CD(Code_Near_Call), 0xFFF68515(Code_Near_Call)
  FFF1391E  FB52D0040000      mov.l   #byte_4D0, r5  ; XREF OUT: 0x000004D0:byte_4D0
  FFF13924  F55202            btst    #2, 2[r5].b
  FFF13927  FCDB52            scgeu.l r5
  FFF1392A  EF51              mov.l   r5, r1
  FFF1392C  02                rts
