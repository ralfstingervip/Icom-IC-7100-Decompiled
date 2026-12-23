; ============================================================================
; Function: sub_FFF63559
; Address:  0xFFF63559 - 0xFFF6357E (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63952 (sub_FFF6386A) [Code_Near_Call]
; ============================================================================

sub_FFF63559:
  ; XREF IN: 0xFFF63952(Code_Near_Call)
  FFF63559  5B15              movu.b  r1, r5
  FFF6355B  FB421C78F8FF      mov.l   #unk_FFF8781C, r4  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63561  751544            mul     #44h, r5 ; 'D'
  FFF63564  4B54              add     r5, r4
  FFF63566  A945              mov.l   10h[r4], r5
  FFF63568  6603              mov.l   #0, r3
  FFF6356A  E353              mov.l   r3, [r5]
  FFF6356C  A8CD              mov.l   0Ch[r4], r5
  FFF6356E  C353              mov.b   r3, [r5]
  FFF63570  A84D              mov.l   4[r4], r5
  FFF63572  C353              mov.b   r3, [r5]
  FFF63574  A9CD              mov.l   1Ch[r4], r5
  FFF63576  F85601            mov.l   #1, [r5]
  FFF63579  AB45              mov.l   30h[r4], r5
  FFF6357B  C353              mov.b   r3, [r5]
  FFF6357D  02                rts
