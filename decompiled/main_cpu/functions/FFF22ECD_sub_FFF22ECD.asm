; ============================================================================
; Function: sub_FFF22ECD
; Address:  0xFFF22ECD - 0xFFF22ED6 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22ECD:
  ; XREF IN: 0xFFF22EBA(Data_Offset)
  FFF22ECD  66F1              mov.l   #0Fh, r1
  FFF22ECF  051E9201          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22ED3  6601              mov.l   #0, r1
  FFF22ED5  02                rts
