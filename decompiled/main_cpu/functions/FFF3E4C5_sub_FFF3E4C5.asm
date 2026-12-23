; ============================================================================
; Function: sub_FFF3E4C5
; Address:  0xFFF3E4C5 - 0xFFF3E4D4 (size=15 bytes, chunks=1)
; Callers (22):
;   <- 0xFFF0BC51 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0F533 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF1095C (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1901F (sub_FFF18F4B) [Code_Near_Call]
;   <- 0xFFF1EAA8 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF23915 (sub_FFF23913) [Code_Near_Call]
;   <- 0xFFF24DB1 (sub_FFF24D59) [Code_Near_Call]
;   <- 0xFFF36965 (sub_FFF368DF) [Code_Near_Call]
;   <- 0xFFF39B52 (sub_FFF23307) [Code_Near_Call]
;   <- 0xFFF39C3C (sub_FFF2331B) [Code_Near_Call]
;   <- 0xFFF39D33 (sub_FFF39D11) [Code_Near_Call]
;   <- 0xFFF3A08E (sub_FFF39FB2) [Code_Near_Call]
;   <- 0xFFF3AC84 (sub_FFF3AC5E) [Code_Near_Call]
;   <- 0xFFF3E8F3 (sub_FFF3E8D8) [Code_Near_Call]
;   <- 0xFFF3F38A (sub_FFF3F28A) [Code_Near_Call]
;   <- 0xFFF3F5F3 (sub_FFF3F546) [Code_Near_Call]
;   <- 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   <- 0xFFF3F6F6 (sub_FFF3F6F6) [Code_Near_Call]
;   <- 0xFFF416E7 (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF4237B (sub_FFF42300) [Code_Near_Call]
;   <- 0xFFF428B8 (sub_FFF42830) [Code_Near_Call]
;   <- 0xFFF66351 (sub_FFF6631E) [Code_Near_Call]
; ============================================================================

sub_FFF3E4C5:
  ; XREF IN: 0xFFF0BC51(Code_Near_Call), 0xFFF0F533(Code_Near_Call), 0xFFF1095C(Code_Near_Call), 0xFFF1901F(Code_Near_Call), 0xFFF1EAA8(Code_Near_Call), 0xFFF23915(Code_Near_Call), 0xFFF24DB1(Code_Near_Call), 0xFFF36965(Code_Near_Call), ... (+14)
  FFF3E4C5  FB521C0A0000      mov.l   #byte_A1C, r5  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E4CB  F55712            btst    #7, 12h[r5].b
  FFF3E4CE  FCDB52            scgeu.l r5
  FFF3E4D1  EF51              mov.l   r5, r1
  FFF3E4D3  02                rts
