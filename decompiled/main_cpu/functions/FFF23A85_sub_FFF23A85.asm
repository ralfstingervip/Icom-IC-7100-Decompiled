; ============================================================================
; Function: sub_FFF23A85
; Address:  0xFFF23A85 - 0xFFF23A8C (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF37566 (sub_FFF37566) [Code_Near_Call]
; ============================================================================

sub_FFF23A85:
  ; XREF IN: 0xFFF23A62(Data_Offset)
  FFF23A85  05E13A01          bsr.a   sub_FFF37566  ; XREF OUT: 0xFFF37566:sub_FFF37566
  FFF23A89  6601              mov.l   #0, r1
  FFF23A8B  02                rts
