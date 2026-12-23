; ============================================================================
; Function: sub_FFF286B9
; Address:  0xFFF286B9 - 0xFFF286D0 (size=23 bytes, chunks=1)
; ============================================================================

sub_FFF286B9:
  FFF286B9  3CEF02            mov.b   #2, 1Fh[r6]
  FFF286BC  F9646201          mov.b   #1, 62h[r6]
  FFF286C0  EF71              mov.l   r7, r1
  FFF286C2  FB2236BFF9FF      mov.l   #(aAutoRepeaterSe+42h), r2; "USB Serial Set(Temporary)              "...  ; XREF OUT: 0xFFF9BF36
  FFF286C8  754342            mov.l   #42h, r3 ; 'B'
  FFF286CB  7F8F              smovf
  FFF286CD  3F6702            rtsd    #8, r6-r7
