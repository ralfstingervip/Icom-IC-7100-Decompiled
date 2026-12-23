; ============================================================================
; Function: sub_FFF58ACF
; Address:  0xFFF58ACF - 0xFFF58AD6 (size=7 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF5808B (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF5809D (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF580AF (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF580C1 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF580DF (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF580F1 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF5814B (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF5815D (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF5816F (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF58247 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF58267 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF58287 (sub_FFF57EA9) [Code_Near_Call]
; ============================================================================

sub_FFF58ACF:
  ; XREF IN: 0xFFF5808B(Code_Near_Call), 0xFFF5809D(Code_Near_Call), 0xFFF580AF(Code_Near_Call), 0xFFF580C1(Code_Near_Call), 0xFFF580DF(Code_Near_Call), 0xFFF580F1(Code_Near_Call), 0xFFF5814B(Code_Near_Call), 0xFFF5815D(Code_Near_Call), ... (+4)
  FFF58ACF  FB1256430000      mov.l   #byte_4356, r1  ; XREF OUT: 0x00004356:byte_4356
  FFF58AD5  02                rts
