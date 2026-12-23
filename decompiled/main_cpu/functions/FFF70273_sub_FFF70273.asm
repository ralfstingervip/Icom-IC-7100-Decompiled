; ============================================================================
; Function: sub_FFF70273
; Address:  0xFFF70273 - 0xFFF70297 (size=36 bytes, chunks=1)
; ============================================================================

sub_FFF70273:
  FFF70273  EF25              mov.l   r2, r5
  FFF70275  772500FF00        and     #0FF00h, r5
  FFF7027A  6885              shlr    #8, r5
  FFF7027C  C312              mov.b   r2, [r1]
  FFF7027E  801D              mov.b   r5, 1[r1]
  FFF70280  EF25              mov.l   r2, r5
  FFF70282  74250000FF00      and     #0FF0000h, r5
  FFF70288  7422000000FF      and     #-1000000h, r2
  FFF7028E  6905              shlr    #10h, r5
  FFF70290  6982              shlr    #18h, r2
  FFF70292  8095              mov.b   r5, 2[r1]
  FFF70294  809A              mov.b   r2, 3[r1]
  FFF70296  02                rts
