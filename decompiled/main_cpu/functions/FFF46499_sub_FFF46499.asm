; ============================================================================
; Function: sub_FFF46499
; Address:  0xFFF46499 - 0xFFF464A7 (size=14 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF46324 (sub_FFF46310) [Code_Near_Call]
;   <- 0xFFF474F2 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF475BF (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47676 (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4772F (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF477EA (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4787D (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF4790E (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF479DD (sub_FFF470BC) [Code_Near_Call]
; ============================================================================

sub_FFF46499:
  ; XREF IN: 0xFFF46324(Code_Near_Call), 0xFFF474F2(Code_Near_Call), 0xFFF475BF(Code_Near_Call), 0xFFF47676(Code_Near_Call), 0xFFF4772F(Code_Near_Call), 0xFFF477EA(Code_Near_Call), 0xFFF4787D(Code_Near_Call), 0xFFF4790E(Code_Near_Call), ... (+1)
  FFF46499  FB52B8DC0000      mov.l   #byte_DCB8, r5  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF4649F  F457              btst    #7, [r5].b
  FFF464A1  FCDB52            scgeu.l r5
  FFF464A4  EF51              mov.l   r5, r1
  FFF464A6  02                rts
