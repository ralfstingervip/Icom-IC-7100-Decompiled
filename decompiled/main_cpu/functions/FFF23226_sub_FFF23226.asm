; ============================================================================
; Function: sub_FFF23226
; Address:  0xFFF23226 - 0xFFF23230 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF23226:
  ; XREF IN: 0xFFF23213(Data_Offset)
  FFF23226  754116            mov.l   #16h, r1
  FFF23229  05C48E01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF2322D  6601              mov.l   #0, r1
  FFF2322F  02                rts
