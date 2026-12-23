; ============================================================================
; Function: sub_FFF286D0
; Address:  0xFFF286D0 - 0xFFF286E3 (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF286D0:
  FFF286D0  3CEF01            mov.b   #1, 1Fh[r6]
  FFF286D3  EF71              mov.l   r7, r1
  FFF286D5  FB2278BFF9FF      mov.l   #(aAutoRepeaterSe+84h), r2; "Repeater Control                       "...  ; XREF OUT: 0xFFF9BF78
  FFF286DB  754342            mov.l   #42h, r3 ; 'B'
  FFF286DE  7F8F              smovf
  FFF286E0  3F6702            rtsd    #8, r6-r7
