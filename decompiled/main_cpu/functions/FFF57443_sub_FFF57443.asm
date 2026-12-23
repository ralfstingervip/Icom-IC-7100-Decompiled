; ============================================================================
; Function: sub_FFF57443
; Address:  0xFFF57443 - 0xFFF57451 (size=14 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF4D278 (sub_FFF4D26C) [Code_Near_Jump]
;   <- 0xFFF4D9B9 (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4DA7D (sub_FFF4DA2B) [Code_Near_Call]
;   <- 0xFFF4DBDC (sub_FFF4DBB2) [Code_Near_Call]
;   <- 0xFFF57686 (sub_FFF57661) [Code_Near_Call]
;   <- 0xFFF57690 (sub_FFF57661) [Code_Near_Call]
;   <- 0xFFF576F5 (sub_FFF576AD) [Code_Near_Call]
;   <- 0xFFF57725 (sub_FFF576AD) [Code_Near_Call]
; ============================================================================

sub_FFF57443:
  ; XREF IN: 0xFFF4D278(Code_Near_Jump), 0xFFF4D9B9(Code_Near_Call), 0xFFF4DA7D(Code_Near_Call), 0xFFF4DBDC(Code_Near_Call), 0xFFF57686(Code_Near_Call), 0xFFF57690(Code_Near_Call), 0xFFF576F5(Code_Near_Call), 0xFFF57725(Code_Near_Call)
  FFF57443  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57449  A8DC              mov.l   0Ch[r5], r4
  FFF5744B  714549            add     #49h, r4, r5 ; 'I'
  FFF5744E  D351              mov.w   r1, [r5]
  FFF57450  02                rts
