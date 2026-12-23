; ============================================================================
; Function: sub_FFF5720E
; Address:  0xFFF5720E - 0xFFF5721B (size=13 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF4D11B (sub_FFF4D119) [Code_Near_Jump]
;   <- 0xFFF4D8A6 (sub_FFF4D838) [Code_Near_Call]
;   <- 0xFFF4DB8D (sub_FFF4DB72) [Code_Near_Call]
;   <- 0xFFF57349 (sub_FFF572B9) [Code_Near_Call]
;   <- 0xFFF57356 (sub_FFF572B9) [Code_Near_Call]
;   <- 0xFFF57389 (sub_FFF57360) [Code_Near_Call]
;   <- 0xFFF57396 (sub_FFF57360) [Code_Near_Call]
;   <- 0xFFF573D7 (sub_FFF5739C) [Code_Near_Call]
; ============================================================================

sub_FFF5720E:
  ; XREF IN: 0xFFF4D11B(Code_Near_Jump), 0xFFF4D8A6(Code_Near_Call), 0xFFF4DB8D(Code_Near_Call), 0xFFF57349(Code_Near_Call), 0xFFF57356(Code_Near_Call), 0xFFF57389(Code_Near_Call), 0xFFF57396(Code_Near_Call), 0xFFF573D7(Code_Near_Call)
  FFF5720E  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57214  A8DC              mov.l   0Ch[r5], r4
  FFF57216  6254              add     #5, r4
  FFF57218  D341              mov.w   r1, [r4]
  FFF5721A  02                rts
