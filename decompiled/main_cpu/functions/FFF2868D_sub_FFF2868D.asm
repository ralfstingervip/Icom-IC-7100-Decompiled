; ============================================================================
; Function: sub_FFF2868D
; Address:  0xFFF2868D - 0xFFF286A0 (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF2868D:
  FFF2868D  3CEF03            mov.b   #3, 1Fh[r6]
  FFF28690  EF71              mov.l   r7, r1
  FFF28692  FB22B2BEF9FF      mov.l   #unk_FFF9BEB2, r2  ; XREF OUT: 0xFFF9BEB2:unk_FFF9BEB2
  FFF28698  754342            mov.l   #42h, r3 ; 'B'
  FFF2869B  7F8F              smovf
  FFF2869D  3F6702            rtsd    #8, r6-r7
