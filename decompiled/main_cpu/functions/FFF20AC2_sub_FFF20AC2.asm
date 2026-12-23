; ============================================================================
; Function: sub_FFF20AC2
; Address:  0xFFF20AC2 - 0xFFF20ACB (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF20AC2:
  ; XREF IN: 0xFFF20A92(Data_Offset), 0xFFF20AA7(Data_Offset)
  FFF20AC2  6661              mov.l   #6, r1
  FFF20AC4  0529B601          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF20AC8  6601              mov.l   #0, r1
  FFF20ACA  02                rts
