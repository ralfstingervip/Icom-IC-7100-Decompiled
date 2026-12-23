; ============================================================================
; Function: sub_FFF1F7FD
; Address:  0xFFF1F7FD - 0xFFF1F804 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF1F7FD:
  ; XREF IN: 0xFFF7F6FC(Data_Offset)
  FFF1F7FD  0572C701          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1F801  6621              mov.l   #2, r1
  FFF1F803  02                rts
