; ============================================================================
; Function: sub_FFF22F3E
; Address:  0xFFF22F3E - 0xFFF22F48 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22F3E:
  ; XREF IN: 0xFFF22F2B(Data_Offset)
  FFF22F3E  754119            mov.l   #19h, r1
  FFF22F41  05AC9101          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22F45  6601              mov.l   #0, r1
  FFF22F47  02                rts
