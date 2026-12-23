; ============================================================================
; Function: sub_FFF22F7C
; Address:  0xFFF22F7C - 0xFFF22F86 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22F7C:
  ; XREF IN: 0xFFF22F69(Data_Offset)
  FFF22F7C  754167            mov.l   #67h, r1 ; 'g'
  FFF22F7F  056E9101          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22F83  6601              mov.l   #0, r1
  FFF22F85  02                rts
