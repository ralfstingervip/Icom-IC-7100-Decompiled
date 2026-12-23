; ============================================================================
; Function: sub_FFF22D8D
; Address:  0xFFF22D8D - 0xFFF22D97 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22D8D:
  ; XREF IN: 0xFFF22D7A(Data_Offset)
  FFF22D8D  754128            mov.l   #28h, r1 ; '('
  FFF22D90  055D9301          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22D94  6601              mov.l   #0, r1
  FFF22D96  02                rts
