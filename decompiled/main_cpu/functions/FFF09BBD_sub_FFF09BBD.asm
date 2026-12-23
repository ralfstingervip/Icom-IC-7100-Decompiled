; ============================================================================
; Function: sub_FFF09BBD
; Address:  0xFFF09BBD - 0xFFF09BC6 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1CF2E (sub_FFF1CF2E) [Code_Near_Call]
; ============================================================================

sub_FFF09BBD:
  ; XREF IN: 0xFFF7DB64(Data_Offset)
  FFF09BBD  6631              mov.l   #3, r1
  FFF09BBF  056F3301          bsr.a   sub_FFF1CF2E  ; XREF OUT: 0xFFF1CF2E:sub_FFF1CF2E
  FFF09BC3  6601              mov.l   #0, r1
  FFF09BC5  02                rts
