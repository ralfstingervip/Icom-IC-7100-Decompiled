; ============================================================================
; Function: sub_FFF404FB
; Address:  0xFFF404FB - 0xFFF4050A (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40421 (sub_FFF40421) [Code_Near_Call]
; ============================================================================

sub_FFF404FB:
  ; XREF IN: 0xFFF40421(Code_Near_Call)
  FFF404FB  FB5214370000      mov.l   #byte_3714, r5  ; XREF OUT: 0x00003714:byte_3714
  FFF40501  6614              mov.l   #1, r4
  FFF40503  C354              mov.b   r4, [r5]
  FFF40505  81D4              mov.b   r4, 6[r5]
  FFF40507  8354              mov.b   r4, 0Ch[r5]
  FFF40509  02                rts
