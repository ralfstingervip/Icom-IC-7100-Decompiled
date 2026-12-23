; ============================================================================
; Function: sub_FFF22F99
; Address:  0xFFF22F99 - 0xFFF22FA3 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22F99:
  ; XREF IN: 0xFFF22F86(Data_Offset)
  FFF22F99  754168            mov.l   #68h, r1 ; 'h'
  FFF22F9C  05519101          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22FA0  6601              mov.l   #0, r1
  FFF22FA2  02                rts
