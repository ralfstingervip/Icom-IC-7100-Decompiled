; ============================================================================
; Function: sub_FFF22D69
; Address:  0xFFF22D69 - 0xFFF22D73 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22D69:
  ; XREF IN: 0xFFF22D52(Data_Offset)
  FFF22D69  754137            mov.l   #37h, r1 ; '7'
  FFF22D6C  05819301          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22D70  6601              mov.l   #0, r1
  FFF22D72  02                rts
