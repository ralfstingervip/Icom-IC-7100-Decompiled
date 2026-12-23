; ============================================================================
; Function: sub_FFF22C84
; Address:  0xFFF22C84 - 0xFFF22C8E (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22C84:
  ; XREF IN: 0xFFF22C71(Data_Offset)
  FFF22C84  75412C            mov.l   #2Ch, r1 ; ','
  FFF22C87  05669401          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22C8B  6601              mov.l   #0, r1
  FFF22C8D  02                rts
