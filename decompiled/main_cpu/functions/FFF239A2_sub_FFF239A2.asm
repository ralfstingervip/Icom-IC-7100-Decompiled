; ============================================================================
; Function: sub_FFF239A2
; Address:  0xFFF239A2 - 0xFFF239AC (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF239A2:
  ; XREF IN: 0xFFF2398F(Data_Offset)
  FFF239A2  754169            mov.l   #69h, r1 ; 'i'
  FFF239A5  05488701          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF239A9  6601              mov.l   #0, r1
  FFF239AB  02                rts
