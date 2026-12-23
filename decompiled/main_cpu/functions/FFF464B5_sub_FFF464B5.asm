; ============================================================================
; Function: sub_FFF464B5
; Address:  0xFFF464B5 - 0xFFF464C3 (size=14 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF4631D (sub_FFF46310) [Code_Near_Call]
;   <- 0xFFF474AF (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4757D (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47634 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF476ED (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF477A8 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4783B (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF478CC (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4799B (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4DD40 (sub_FFF4DD34) [Code_Near_Call]
; ============================================================================

sub_FFF464B5:
  ; XREF IN: 0xFFF4631D(Code_Near_Call), 0xFFF474AF(Code_Near_Call), 0xFFF4757D(Code_Near_Call), 0xFFF47634(Code_Near_Call), 0xFFF476ED(Code_Near_Call), 0xFFF477A8(Code_Near_Call), 0xFFF4783B(Code_Near_Call), 0xFFF478CC(Code_Near_Call), ... (+2)
  FFF464B5  FB52B9DC0000      mov.l   #byte_DCB9, r5  ; XREF OUT: 0x0000DCB9:byte_DCB9
  FFF464BB  F457              btst    #7, [r5].b
  FFF464BD  FCDB52            scgeu.l r5
  FFF464C0  EF51              mov.l   r5, r1
  FFF464C2  02                rts
