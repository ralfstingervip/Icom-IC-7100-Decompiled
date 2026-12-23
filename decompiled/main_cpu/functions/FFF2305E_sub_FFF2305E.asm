; ============================================================================
; Function: sub_FFF2305E
; Address:  0xFFF2305E - 0xFFF23068 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF2305E:
  ; XREF IN: 0xFFF23036(Data_Offset)
  FFF2305E  754131            mov.l   #31h, r1 ; '1'
  FFF23061  058C9001          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF23065  6601              mov.l   #0, r1
  FFF23067  02                rts
