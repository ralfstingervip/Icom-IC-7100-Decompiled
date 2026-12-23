; ============================================================================
; Function: sub_FFF1FEBB
; Address:  0xFFF1FEBB - 0xFFF1FEC2 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF1FEBB:
  ; XREF IN: 0xFFF1FEA8(Data_Offset)
  FFF1FEBB  05B4C001          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1FEBF  6601              mov.l   #0, r1
  FFF1FEC1  02                rts
