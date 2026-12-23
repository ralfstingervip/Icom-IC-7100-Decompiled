; ============================================================================
; Function: sub_FFF20138
; Address:  0xFFF20138 - 0xFFF20142 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF20138:
  ; XREF IN: 0xFFF20127(Data_Offset)
  FFF20138  F81404            mov.b   #4, [r1]
  FFF2013B  0534BE01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF2013F  6621              mov.l   #2, r1
  FFF20141  02                rts
