; ============================================================================
; Function: sub_FFF226E4
; Address:  0xFFF226E4 - 0xFFF226EA (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
; ============================================================================

sub_FFF226E4:
  ; XREF IN: 0xFFF226CD(Data_Offset)
  FFF226E4  390600            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF226E7  6601              mov.l   #0, r1
  FFF226E9  02                rts
