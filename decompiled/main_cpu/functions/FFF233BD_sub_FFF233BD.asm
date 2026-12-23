; ============================================================================
; Function: sub_FFF233BD
; Address:  0xFFF233BD - 0xFFF233C7 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF233BD:
  ; XREF IN: 0xFFF233AA(Data_Offset)
  FFF233BD  754127            mov.l   #27h, r1 ; '''
  FFF233C0  052D8D01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF233C4  6601              mov.l   #0, r1
  FFF233C6  02                rts
