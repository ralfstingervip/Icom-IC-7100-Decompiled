; ============================================================================
; Function: sub_FFF57405
; Address:  0xFFF57405 - 0xFFF57411 (size=12 bytes, chunks=1)
; Callers (20):
;   <- 0xFFF4D1E5 (sub_FFF4D1E5) [Code_Near_Jump]
;   <- 0xFFF4D2CE (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF4D6A9 (sub_FFF4D69D) [Code_Near_Call]
;   <- 0xFFF4D6DF (sub_FFF4D6DB) [Code_Near_Call]
;   <- 0xFFF4D77B (sub_FFF4D765) [Code_Near_Call]
;   <- 0xFFF4D7BF (sub_FFF4D7BF) [Code_Near_Call]
;   <- 0xFFF4D7DF (sub_FFF4D7DF) [Code_Near_Call]
;   <- 0xFFF4D91A (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4DAA1 (sub_FFF4DA8B) [Code_Near_Call]
;   <- 0xFFF4DAE9 (sub_FFF4DAE7) [Code_Near_Call]
;   <- 0xFFF4DB21 (sub_FFF4DB15) [Code_Near_Call]
;   <- 0xFFF4DBB6 (sub_FFF4DBB2) [Code_Near_Call]
;   <- 0xFFF5762B (sub_FFF57629) [Code_Near_Call]
;   <- 0xFFF5764D (sub_FFF5763B) [Code_Near_Call]
;   <- 0xFFF57698 (sub_FFF57661) [Code_Near_Call]
;   <- 0xFFF576FA (sub_FFF576AD) [Code_Near_Call]
;   <- 0xFFF5775D (sub_FFF5772B) [Code_Near_Call]
;   <- 0xFFF577B1 (sub_FFF4D2AB) [Code_Near_Call]
;   <- 0xFFF5782B (sub_FFF57811) [Code_Near_Call]
;   <- 0xFFF57881 (sub_FFF5785E) [Code_Near_Call]
; ============================================================================

sub_FFF57405:
  ; XREF IN: 0xFFF4D1E5(Code_Near_Jump), 0xFFF4D2CE(Code_Near_Call), 0xFFF4D6A9(Code_Near_Call), 0xFFF4D6DF(Code_Near_Call), 0xFFF4D77B(Code_Near_Call), 0xFFF4D7BF(Code_Near_Call), 0xFFF4D7DF(Code_Near_Call), 0xFFF4D91A(Code_Near_Call), ... (+12)
  FFF57405  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF5740B  A8CD              mov.l   0Ch[r4], r5
  FFF5740D  595146            movu.b  46h[r5], r1
  FFF57410  02                rts
