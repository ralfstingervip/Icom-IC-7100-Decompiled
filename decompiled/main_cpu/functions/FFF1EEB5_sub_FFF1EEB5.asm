; ============================================================================
; Function: sub_FFF1EEB5
; Address:  0xFFF1EEB5 - 0xFFF1EEBE (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1EEB5:
  ; XREF IN: 0xFFF1EE82(Data_Offset)
  FFF1EEB5  6681              mov.l   #8, r1
  FFF1EEB7  0536D201          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF1EEBB  6641              mov.l   #4, r1
  FFF1EEBD  02                rts
