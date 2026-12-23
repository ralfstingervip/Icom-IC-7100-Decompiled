; ============================================================================
; Function: sub_FFF22C4A
; Address:  0xFFF22C4A - 0xFFF22C54 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22C4A:
  ; XREF IN: 0xFFF22C37(Data_Offset)
  FFF22C4A  754111            mov.l   #11h, r1
  FFF22C4D  05A09401          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22C51  6601              mov.l   #0, r1
  FFF22C53  02                rts
