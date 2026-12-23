; ============================================================================
; Function: sub_FFF205AD
; Address:  0xFFF205AD - 0xFFF205B6 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF205AD:
  ; XREF IN: 0xFFF2059A(Data_Offset)
  FFF205AD  6631              mov.l   #3, r1
  FFF205AF  053EBB01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF205B3  6601              mov.l   #0, r1
  FFF205B5  02                rts
