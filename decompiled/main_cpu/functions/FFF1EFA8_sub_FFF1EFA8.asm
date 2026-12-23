; ============================================================================
; Function: sub_FFF1EFA8
; Address:  0xFFF1EFA8 - 0xFFF1EFB1 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF05085 (sub_FFF05085) [Code_Near_Call]
; ============================================================================

sub_FFF1EFA8:
  ; XREF IN: 0xFFF1EF7D(Data_Offset)
  FFF1EFA8  6601              mov.l   #0, r1
  FFF1EFAA  05DB60FE          bsr.a   sub_FFF05085  ; XREF OUT: 0xFFF05085:sub_FFF05085
  FFF1EFAE  6601              mov.l   #0, r1
  FFF1EFB0  02                rts
