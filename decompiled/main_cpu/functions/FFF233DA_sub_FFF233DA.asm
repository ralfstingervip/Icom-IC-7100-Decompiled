; ============================================================================
; Function: sub_FFF233DA
; Address:  0xFFF233DA - 0xFFF233E4 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF233DA:
  ; XREF IN: 0xFFF233C7(Data_Offset)
  FFF233DA  754118            mov.l   #18h, r1
  FFF233DD  05108D01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF233E1  6601              mov.l   #0, r1
  FFF233E3  02                rts
