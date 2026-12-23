; ============================================================================
; Function: sub_FFF285C4
; Address:  0xFFF285C4 - 0xFFF285D7 (size=19 bytes, chunks=1)
; Strings referenced (1):
;   0xFFF9BD68: '- ADJUST -                                                        ALL RESET                                                         '
; ============================================================================

sub_FFF285C4:
  FFF285C4  3CEF01            mov.b   #1, 1Fh[r6]
  FFF285C7  EF71              mov.l   r7, r1
  FFF285C9  FB2268BDF9FF      mov.l   #unk_FFF9BD68, r2  ; XREF OUT: 0xFFF9BD68:unk_FFF9BD68
  FFF285CF  754342            mov.l   #42h, r3 ; 'B'
  FFF285D2  7F8F              smovf
  FFF285D4  3F6702            rtsd    #8, r6-r7
