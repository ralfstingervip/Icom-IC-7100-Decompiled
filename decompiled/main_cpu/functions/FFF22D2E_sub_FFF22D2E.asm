; ============================================================================
; Function: sub_FFF22D2E
; Address:  0xFFF22D2E - 0xFFF22D37 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22D2E:
  ; XREF IN: 0xFFF22D17(Data_Offset)
  FFF22D2E  66E1              mov.l   #0Eh, r1
  FFF22D30  05BD9301          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22D34  6601              mov.l   #0, r1
  FFF22D36  02                rts
