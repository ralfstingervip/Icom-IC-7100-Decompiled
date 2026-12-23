; ============================================================================
; Function: sub_FFF34199
; Address:  0xFFF34199 - 0xFFF341A0 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF34199:
  ; XREF IN: 0xFFF7FAF8(Data_Offset)
  FFF34199  7541C7            mov.l   #-39h, r1
  FFF3419C  04517F00          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
