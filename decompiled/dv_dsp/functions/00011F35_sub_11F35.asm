; ============================================================================
; Function: sub_11F35
; Address:  0x00011F35 - 0x00011F4C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0x000137CA (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_11F35:
  ; XREF IN: 0x000137CA(Code_Near_Call)
  00011F35  160049            mov     #4, BRC0
  00011F38  EC31BE0047AE      amar    *(#word_8F5C), XAR3  ; XREF OUT: 0x00008F5C:word_8F5C
  00011F3E  4A88              rptblocal loc_11F48  ; XREF OUT: 0x00011F48:loc_11F48
  00011F40  A003              mov     *AR0+, AC0
  00011F42  100708            sftl    AC0, #8
  00011F45  DA0300            or      *AR0+, AC0, AC0
loc_11F48:
  ; XREF IN: 0x00011F3E(Data_Informational)
  00011F48  C063              mov     AC0, *AR3+
  00011F4A  4804              ret
