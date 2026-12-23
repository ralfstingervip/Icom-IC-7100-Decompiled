; ============================================================================
; Function: sub_FFF22FFF
; Address:  0xFFF22FFF - 0xFFF23009 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22FFF:
  ; XREF IN: 0xFFF22FEC(Data_Offset)
  FFF22FFF  754113            mov.l   #13h, r1
  FFF23002  05EB9001          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF23006  6601              mov.l   #0, r1
  FFF23008  02                rts
