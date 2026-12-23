; ============================================================================
; Function: sub_FFF2340A
; Address:  0xFFF2340A - 0xFFF23411 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF2340A:
  ; XREF IN: 0xFFF233F7(Data_Offset)
  FFF2340A  05658B01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF2340E  6601              mov.l   #0, r1
  FFF23410  02                rts
