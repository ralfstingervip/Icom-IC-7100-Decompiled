; ============================================================================
; Function: sub_FFF203D9
; Address:  0xFFF203D9 - 0xFFF203E3 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF203D9:
  ; XREF IN: 0xFFF203A9(Data_Offset)
  FFF203D9  75419C            mov.l   #-64h, r1
  FFF203DC  0511BD01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF203E0  6601              mov.l   #0, r1
  FFF203E2  02                rts
