; ============================================================================
; Function: sub_FFF286E3
; Address:  0xFFF286E3 - 0xFFF286F6 (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF286E3:
  FFF286E3  3CEF01            mov.b   #1, 1Fh[r6]
  FFF286E6  EF71              mov.l   r7, r1
  FFF286E8  FB22BABFF9FF      mov.l   #(aAutoRepeaterSe+0C6h), r2; "Voice Error Display                    "...  ; XREF OUT: 0xFFF9BFBA
  FFF286EE  754342            mov.l   #42h, r3 ; 'B'
  FFF286F1  7F8F              smovf
  FFF286F3  3F6702            rtsd    #8, r6-r7
