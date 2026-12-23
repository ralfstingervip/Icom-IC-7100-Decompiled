; ============================================================================
; Function: sub_FFF1F46F
; Address:  0xFFF1F46F - 0xFFF1F479 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F46F:
  ; XREF IN: 0xFFF1F45C(Data_Offset)
  FFF1F46F  75418B            mov.l   #-75h, r1
  FFF1F472  057BCC01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF1F476  6601              mov.l   #0, r1
  FFF1F478  02                rts
