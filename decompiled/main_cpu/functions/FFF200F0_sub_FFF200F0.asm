; ============================================================================
; Function: sub_FFF200F0
; Address:  0xFFF200F0 - 0xFFF20101 (size=17 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF200F0:
  ; XREF IN: 0xFFF200DF(Data_Offset)
  FFF200F0  F81404            mov.b   #4, [r1]
  FFF200F3  7541A9            mov.l   #-57h, r1
  FFF200F6  050AC201          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF200FA  0575BE01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF200FE  6621              mov.l   #2, r1
  FFF20100  02                rts
