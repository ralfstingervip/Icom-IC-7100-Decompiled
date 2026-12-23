; ============================================================================
; Function: sub_FFF22CA1
; Address:  0xFFF22CA1 - 0xFFF22CAB (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22CA1:
  ; XREF IN: 0xFFF22C8E(Data_Offset)
  FFF22CA1  75412D            mov.l   #2Dh, r1 ; '-'
  FFF22CA4  05499401          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22CA8  6601              mov.l   #0, r1
  FFF22CAA  02                rts
