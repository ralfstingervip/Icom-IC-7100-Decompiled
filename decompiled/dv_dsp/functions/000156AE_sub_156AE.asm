; ============================================================================
; Function: sub_156AE
; Address:  0x000156AE - 0x000156C5 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0x000137B6 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_156AE:
  ; XREF IN: 0x000137B6(Code_Near_Call)
  000156AE  160079            mov     #7, BRC0
  000156B1  EC31BE004972      amar    *(#word_92E4), XAR3  ; XREF OUT: 0x000092E4:word_92E4
  000156B7  4A88              rptblocal loc_156C1  ; XREF OUT: 0x000156C1:loc_156C1
  000156B9  A003              mov     *AR0+, AC0
  000156BB  100708            sftl    AC0, #8
  000156BE  DA0300            or      *AR0+, AC0, AC0
loc_156C1:
  ; XREF IN: 0x000156B7(Data_Informational)
  000156C1  C063              mov     AC0, *AR3+
  000156C3  4804              ret
