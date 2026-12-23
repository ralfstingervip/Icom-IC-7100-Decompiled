; ============================================================================
; Function: sub_FFF2301C
; Address:  0xFFF2301C - 0xFFF23026 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF2301C:
  ; XREF IN: 0xFFF23009(Data_Offset)
  FFF2301C  754130            mov.l   #30h, r1 ; '0'
  FFF2301F  05CE9001          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF23023  6601              mov.l   #0, r1
  FFF23025  02                rts
