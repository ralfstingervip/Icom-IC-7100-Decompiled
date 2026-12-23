; ============================================================================
; Function: sub_FFF1F4C0
; Address:  0xFFF1F4C0 - 0xFFF1F4C7 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF1F4C0:
  ; XREF IN: 0xFFF7F6AC(Data_Offset)
  FFF1F4C0  05AFCA01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1F4C4  6641              mov.l   #4, r1
  FFF1F4C6  02                rts
