; ============================================================================
; Function: sub_FFF0E487
; Address:  0xFFF0E487 - 0xFFF0E49F (size=24 bytes, chunks=1)
; Callers (23):
;   <- 0xFFF08BED (sub_FFF08BBB) [Code_Near_Call]
;   <- 0xFFF09AD4 (sub_FFF09AB3) [Code_Near_Call]
;   <- 0xFFF0A8AF (sub_FFF0A89F) [Code_Near_Call]
;   <- 0xFFF0B24C (sub_FFF0B238) [Code_Near_Call]
;   <- 0xFFF0B60F (sub_FFF0B5FB) [Code_Near_Call]
;   <- 0xFFF0F92C (sub_FFF0F91E) [Code_Near_Call]
;   <- 0xFFF10299 (sub_FFF10269) [Code_Near_Call]
;   <- 0xFFF12B80 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1A650 (sub_FFF1A63C) [Code_Near_Call]
;   <- 0xFFF1A6BE (sub_FFF1A6AC) [Code_Near_Call]
;   <- 0xFFF1A7B0 (sub_FFF1A79B) [Code_Near_Call]
;   <- 0xFFF1D732 (sub_FFF1D708) [Code_Near_Jump]
;   <- 0xFFF1E761 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF20527 (sub_FFF20503) [Code_Near_Call]
;   <- 0xFFF20555 (sub_FFF20532) [Code_Near_Call]
;   <- 0xFFF205F6 (sub_FFF205B8) [Code_Near_Call]
;   <- 0xFFF21272 (sub_FFF21262) [Code_Near_Call]
;   <- 0xFFF237D2 (sub_FFF237C0) [Code_Near_Call]
;   <- 0xFFF2382C (sub_FFF2381A) [Code_Near_Call]
;   <- 0xFFF2597A (sub_FFF2596A) [Code_Near_Call]
;   <- 0xFFF2671F (sub_FFF266AD) [Code_Near_Call]
;   <- 0xFFF2796D (sub_FFF27959) [Code_Near_Call]
;   <- 0xFFF27A77 (sub_FFF27A65) [Code_Near_Call]
; ============================================================================

sub_FFF0E487:
  ; XREF IN: 0xFFF08BED(Code_Near_Call), 0xFFF09AD4(Code_Near_Call), 0xFFF0A8AF(Code_Near_Call), 0xFFF0B24C(Code_Near_Call), 0xFFF0B60F(Code_Near_Call), 0xFFF0F92C(Code_Near_Call), 0xFFF10299(Code_Near_Call), 0xFFF12B80(Code_Near_Call), ... (+15)
  FFF0E487  64F1              and     #0Fh, r1
  FFF0E489  FB428782F9FF      mov.l   #unk_FFF98287, r4  ; XREF OUT: 0xFFF98287:unk_FFF98287
  FFF0E48F  6C11              shll    #1, r1
  FFF0E491  FEC141            movu.b  [r1, r4], r1
  FFF0E494  6101              cmp     #0, r1
  FFF0E496  18                bne.s   loc_FFF0E49E  ; XREF OUT: 0xFFF0E49E:loc_FFF0E49E
  FFF0E497  5B22              movu.b  r2, r2
  FFF0E499  6112              cmp     #1, r2
  FFF0E49B  1B                bne.s   loc_FFF0E49E  ; XREF OUT: 0xFFF0E49E:loc_FFF0E49E
  FFF0E49C  6611              mov.l   #1, r1
loc_FFF0E49E:
  ; XREF IN: 0xFFF0E496(Code_Near_Jump), 0xFFF0E49B(Code_Near_Jump)
  FFF0E49E  02                rts
