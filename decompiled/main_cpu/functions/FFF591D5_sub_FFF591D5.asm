; ============================================================================
; Function: sub_FFF591D5
; Address:  0xFFF591D5 - 0xFFF591FD (size=40 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5125E (sub_FFF51217) [Code_Near_Call]
;   <- 0xFFF515AE (sub_FFF51590) [Code_Near_Call]
;   <- 0xFFF515B9 (sub_FFF51590) [Code_Near_Call]
;   <- 0xFFF5169E (sub_FFF51680) [Code_Near_Call]
;   <- 0xFFF591FD (sub_FFF591FD) [Code_Near_Call]
; ============================================================================

sub_FFF591D5:
  ; XREF IN: 0xFFF5125E(Code_Near_Call), 0xFFF515AE(Code_Near_Call), 0xFFF515B9(Code_Near_Call), 0xFFF5169E(Code_Near_Call), 0xFFF591FD(Code_Near_Call)
  FFF591D5  EF12              mov.l   r1, r2
  FFF591D7  6651              mov.l   #5, r1
  FFF591D9  6603              mov.l   #0, r3
  FFF591DB  FB429076F8FF      mov.l   #unk_FFF87690, r4  ; XREF OUT: 0xFFF87690:unk_FFF87690
loc_FFF591E1:
  ; XREF IN: 0xFFF591F8(Code_Near_Jump)
  FFF591E1  068442            cmp     [r4].l, r2
  FFF591E4  230C              bltu.b  loc_FFF591F0  ; XREF OUT: 0xFFF591F0:loc_FFF591F0
  FFF591E6  06854201          cmp     4[r4].l, r2
  FFF591EA  2206              bgeu.b  loc_FFF591F0  ; XREF OUT: 0xFFF591F0:loc_FFF591F0
  FFF591EC  EF31              mov.l   r3, r1
  FFF591EE  2E0C              bra.b   loc_FFF591FA  ; XREF OUT: 0xFFF591FA:loc_FFF591FA
loc_FFF591F0:
  ; XREF IN: 0xFFF591E4(Code_Near_Jump), 0xFFF591EA(Code_Near_Jump)
  FFF591F0  6213              add     #1, r3
  FFF591F2  5B33              movu.b  r3, r3
  FFF591F4  6284              add     #8, r4
  FFF591F6  6143              cmp     #4, r3
  FFF591F8  29E9              blt.b   loc_FFF591E1  ; XREF OUT: 0xFFF591E1:loc_FFF591E1
loc_FFF591FA:
  ; XREF IN: 0xFFF591EE(Code_Near_Jump)
  FFF591FA  5B11              movu.b  r1, r1
  FFF591FC  02                rts
