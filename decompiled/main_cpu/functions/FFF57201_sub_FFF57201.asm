; ============================================================================
; Function: sub_FFF57201
; Address:  0xFFF57201 - 0xFFF5720E (size=13 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF4D115 (sub_FFF4D115) [Code_Near_Jump]
;   <- 0xFFF4D822 (sub_FFF4D822) [Code_Near_Jump]
;   <- 0xFFF4D848 (sub_FFF4D838) [Code_Near_Call]
;   <- 0xFFF57279 (sub_FFF57275) [Code_Near_Call]
;   <- 0xFFF572D2 (sub_FFF572B9) [Code_Near_Call]
;   <- 0xFFF57364 (sub_FFF57360) [Code_Near_Call]
;   <- 0xFFF573A9 (sub_FFF5739C) [Code_Near_Call]
;   <- 0xFFF57819 (sub_FFF57811) [Code_Near_Call]
;   <- 0xFFF57862 (sub_FFF5785E) [Code_Near_Call]
; ============================================================================

sub_FFF57201:
  ; XREF IN: 0xFFF4D115(Code_Near_Jump), 0xFFF4D822(Code_Near_Jump), 0xFFF4D848(Code_Near_Call), 0xFFF57279(Code_Near_Call), 0xFFF572D2(Code_Near_Call), 0xFFF57364(Code_Near_Call), 0xFFF573A9(Code_Near_Call), 0xFFF57819(Code_Near_Call), ... (+1)
  FFF57201  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57207  A8DC              mov.l   0Ch[r5], r4
  FFF57209  6254              add     #5, r4
  FFF5720B  5C41              movu.w  [r4], r1
  FFF5720D  02                rts
