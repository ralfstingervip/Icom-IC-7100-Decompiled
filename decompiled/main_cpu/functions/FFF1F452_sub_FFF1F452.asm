; ============================================================================
; Function: sub_FFF1F452
; Address:  0xFFF1F452 - 0xFFF1F45C (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F452:
  ; XREF IN: 0xFFF1F43F(Data_Offset)
  FFF1F452  754183            mov.l   #-7Dh, r1
  FFF1F455  0598CC01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF1F459  6601              mov.l   #0, r1
  FFF1F45B  02                rts
