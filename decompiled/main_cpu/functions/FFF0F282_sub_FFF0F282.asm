; ============================================================================
; Function: sub_FFF0F282
; Address:  0xFFF0F282 - 0xFFF0F289 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF0F282:
  ; XREF IN: 0xFFF0F244(Data_Offset)
  FFF0F282  05EDCC02          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF0F286  6601              mov.l   #0, r1
  FFF0F288  02                rts
