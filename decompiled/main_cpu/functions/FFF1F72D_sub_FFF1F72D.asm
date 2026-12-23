; ============================================================================
; Function: sub_FFF1F72D
; Address:  0xFFF1F72D - 0xFFF1F737 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F6DA (sub_FFF1F69A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F72D:
  ; XREF IN: 0xFFF1F6DA(Code_Near_Call), 0xFFF1F6C8(Data_Offset)
  FFF1F72D  754124            mov.l   #24h, r1 ; '$'
  FFF1F730  05BDC901          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF1F734  6601              mov.l   #0, r1
  FFF1F736  02                rts
