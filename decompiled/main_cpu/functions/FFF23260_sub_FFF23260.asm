; ============================================================================
; Function: sub_FFF23260
; Address:  0xFFF23260 - 0xFFF23272 (size=18 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF23260:
  ; XREF IN: 0xFFF2323B(Data_Offset)
  FFF23260  754129            mov.l   #29h, r1 ; ')'
  FFF23263  058A8E01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF23267  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2326D  F055              bset    #5, [r5].b
  FFF2326F  6601              mov.l   #0, r1
  FFF23271  02                rts
