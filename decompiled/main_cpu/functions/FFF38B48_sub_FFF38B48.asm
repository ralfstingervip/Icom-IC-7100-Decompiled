; ============================================================================
; Function: sub_FFF38B48
; Address:  0xFFF38B48 - 0xFFF38B4E (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF53336 (sub_FFF53336) [Code_Near_Jump]
; ============================================================================

sub_FFF38B48:
  ; XREF IN: 0xFFF38B66(Data_Offset)
  FFF38B48  6611              mov.l   #1, r1
  FFF38B4A  04ECA701          bra.a   sub_FFF53336  ; XREF OUT: 0xFFF53336:sub_FFF53336
