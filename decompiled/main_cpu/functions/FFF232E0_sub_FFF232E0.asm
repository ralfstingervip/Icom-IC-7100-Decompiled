; ============================================================================
; Function: sub_FFF232E0
; Address:  0xFFF232E0 - 0xFFF232E9 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF232E0:
  ; XREF IN: 0xFFF232CD(Data_Offset)
  FFF232E0  6691              mov.l   #9, r1
  FFF232E2  050B8E01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF232E6  6601              mov.l   #0, r1
  FFF232E8  02                rts
