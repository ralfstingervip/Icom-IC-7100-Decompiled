; ============================================================================
; Function: sub_FFF23A8C
; Address:  0xFFF23A8C - 0xFFF23A93 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF23A8C:
  ; XREF IN: 0xFFF7FA34(Data_Offset)
  FFF23A8C  05523901          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF23A90  6641              mov.l   #4, r1
  FFF23A92  02                rts
