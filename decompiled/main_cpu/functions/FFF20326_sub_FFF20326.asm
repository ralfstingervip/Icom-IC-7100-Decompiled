; ============================================================================
; Function: sub_FFF20326
; Address:  0xFFF20326 - 0xFFF20330 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF20326:
  ; XREF IN: 0xFFF202F6(Data_Offset)
  FFF20326  754197            mov.l   #-69h, r1
  FFF20329  05C4BD01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF2032D  6601              mov.l   #0, r1
  FFF2032F  02                rts
