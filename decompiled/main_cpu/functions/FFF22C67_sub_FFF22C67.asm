; ============================================================================
; Function: sub_FFF22C67
; Address:  0xFFF22C67 - 0xFFF22C71 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22C67:
  ; XREF IN: 0xFFF22C54(Data_Offset)
  FFF22C67  75412A            mov.l   #2Ah, r1 ; '*'
  FFF22C6A  05839401          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22C6E  6601              mov.l   #0, r1
  FFF22C70  02                rts
