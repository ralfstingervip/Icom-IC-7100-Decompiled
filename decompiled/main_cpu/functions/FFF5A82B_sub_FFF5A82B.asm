; ============================================================================
; Function: sub_FFF5A82B
; Address:  0xFFF5A82B - 0xFFF5A839 (size=14 bytes, chunks=1)
; Callers (25):
;   <- 0xFFF10404 (sub_FFF103F4) [Code_Near_Call]
;   <- 0xFFF1E83A (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF20190 (sub_FFF20179) [Code_Near_Call]
;   <- 0xFFF201EC (sub_FFF201D5) [Code_Near_Call]
;   <- 0xFFF20233 (sub_FFF20231) [Code_Near_Call]
;   <- 0xFFF2026F (sub_FFF2026D) [Code_Near_Call]
;   <- 0xFFF202BE (sub_FFF202A9) [Code_Near_Call]
;   <- 0xFFF2033B (sub_FFF20337) [Code_Near_Call]
;   <- 0xFFF20A49 (sub_FFF20A0A) [Code_Near_Call]
;   <- 0xFFF21B86 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF21F96 (sub_FFF21F5D) [Code_Near_Call]
;   <- 0xFFF22461 (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF24E1D (sub_FFF24D59) [Code_Near_Call]
;   <- 0xFFF3A79C (sub_FFF3A786) [Code_Near_Call]
;   <- 0xFFF4CB6A (sub_FFF4CB5E) [Code_Near_Call]
;   <- 0xFFF4CBD9 (sub_FFF4CB7D) [Code_Near_Call]
;   <- 0xFFF4D332 (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF4D6F1 (sub_FFF4D6DB) [Code_Near_Call]
;   <- 0xFFF4D732 (sub_FFF4D72C) [Code_Near_Call]
;   <- 0xFFF4D76B (sub_FFF4D765) [Code_Near_Call]
;   <- 0xFFF4D90F (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4DA8F (sub_FFF4DA8B) [Code_Near_Call]
;   <- 0xFFF4DAEF (sub_FFF4DAE7) [Code_Near_Call]
;   <- 0xFFF4DB27 (sub_FFF4DB15) [Code_Near_Call]
;   <- 0xFFF578AD (sub_FFF5785E) [Code_Near_Call]
; ============================================================================

sub_FFF5A82B:
  ; XREF IN: 0xFFF10404(Code_Near_Call), 0xFFF1E83A(Code_Near_Call), 0xFFF20190(Code_Near_Call), 0xFFF201EC(Code_Near_Call), 0xFFF20233(Code_Near_Call), 0xFFF2026F(Code_Near_Call), 0xFFF202BE(Code_Near_Call), 0xFFF2033B(Code_Near_Call), ... (+17)
  FFF5A82B  FB5298FB0000      mov.l   #byte_FB98, r5  ; XREF OUT: 0x0000FB98:byte_FB98
  FFF5A831  F457              btst    #7, [r5].b
  FFF5A833  FCDB52            scgeu.l r5
  FFF5A836  EF51              mov.l   r5, r1
  FFF5A838  02                rts
