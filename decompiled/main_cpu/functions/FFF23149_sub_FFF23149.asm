; ============================================================================
; Function: sub_FFF23149
; Address:  0xFFF23149 - 0xFFF23153 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF23149:
  ; XREF IN: 0xFFF23163(Data_Offset)
  FFF23149  75416A            mov.l   #6Ah, r1 ; 'j'
  FFF2314C  05A18F01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF23150  6601              mov.l   #0, r1
  FFF23152  02                rts
