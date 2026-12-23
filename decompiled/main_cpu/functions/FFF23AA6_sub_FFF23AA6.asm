; ============================================================================
; Function: sub_FFF23AA6
; Address:  0xFFF23AA6 - 0xFFF23AAD (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF23AA6:
  ; XREF IN: 0xFFF23A93(Data_Offset)
  FFF23AA6  05383901          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF23AAA  6601              mov.l   #0, r1
  FFF23AAC  02                rts
