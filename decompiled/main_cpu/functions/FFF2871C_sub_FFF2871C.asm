; ============================================================================
; Function: sub_FFF2871C
; Address:  0xFFF2871C - 0xFFF2872F (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF2871C:
  FFF2871C  3CEF01            mov.b   #1, 1Fh[r6]
  FFF2871F  EF71              mov.l   r7, r1
  FFF28721  FB2280C0F9FF      mov.l   #(aAutoRepeaterSe+18Ch), r2; "DV Check Mode                          "...  ; XREF OUT: 0xFFF9C080
  FFF28727  754342            mov.l   #42h, r3 ; 'B'
  FFF2872A  7F8F              smovf
  FFF2872C  3F6702            rtsd    #8, r6-r7
