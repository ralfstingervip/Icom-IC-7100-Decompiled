; ============================================================================
; Function: sub_2828E
; Address:  0x0002828E - 0x000282AA (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0x00025582 (sub_253D6) [Code_Near_Call]
;   <- 0x000282BD (sub_282AA) [Code_Near_Call]
; ============================================================================

sub_2828E:
  ; XREF IN: 0x00025582(Code_Near_Call), 0x000282BD(Code_Near_Call)
  0002828E  043A15            bcc     loc_282A6, AR2 <= #0  ; XREF OUT: 0x000282A6:loc_282A6
  00028291  421A              sub     #1, AR2
  00028293  52AE              mov     AR2, BRC0
  00028295  2645              sub     T0, T1
  00028297  4693              bset    SATD
  00028299  ED2318            mov     dbl(*AR1+), AC1
  0002829C  4A85              rptblocal loc_282A3  ; XREF OUT: 0x000282A3:loc_282A3
  0002829E  ED2318            mov     dbl(*AR1+), AC1
  000282A1  5D15              || sfts AC1, T1, AC0
loc_282A3:
  ; XREF IN: 0x0002829C(Data_Informational)
  000282A3  E80305            mov     rnd(hi(saturate(AC0))), *AR0+
loc_282A6:
  ; XREF IN: 0x0002828E(Code_Near_Jump)
  000282A6  4692              bclr    SATD
  000282A8  4804              ret
