; ============================================================================
; Function: sub_FFF2313F
; Address:  0xFFF2313F - 0xFFF23149 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF2313F:
  ; XREF IN: 0xFFF23117(Data_Offset)
  FFF2313F  75412E            mov.l   #2Eh, r1 ; '.'
  FFF23142  05AB8F01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF23146  6601              mov.l   #0, r1
  FFF23148  02                rts
