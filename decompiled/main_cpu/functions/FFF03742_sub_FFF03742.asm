; ============================================================================
; Function: sub_FFF03742
; Address:  0xFFF03742 - 0xFFF03751 (size=15 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF1CF2E (sub_FFF1CF2E) [Code_Near_Call]
; ============================================================================

sub_FFF03742:
  ; XREF IN: 0xFFF7FAC4(Data_Offset)
  FFF03742  6611              mov.l   #1, r1
  FFF03744  058C2400          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF03748  6621              mov.l   #2, r1
  FFF0374A  05E49701          bsr.a   sub_FFF1CF2E  ; XREF OUT: 0xFFF1CF2E:sub_FFF1CF2E
  FFF0374E  6601              mov.l   #0, r1
  FFF03750  02                rts
