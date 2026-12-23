; ============================================================================
; Function: sub_FFF24337
; Address:  0xFFF24337 - 0xFFF2433E (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF34AA5 (sub_FFF34AA5) [Code_Near_Call]
; ============================================================================

sub_FFF24337:
  ; XREF IN: 0xFFF7FA74(Data_Offset)
  FFF24337  056E0701          bsr.a   sub_FFF34AA5  ; XREF OUT: 0xFFF34AA5:sub_FFF34AA5
  FFF2433B  6641              mov.l   #4, r1
  FFF2433D  02                rts
