; ============================================================================
; Function: sub_FFF5097B
; Address:  0xFFF5097B - 0xFFF50991 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF506C9 (sub_FFF506C5) [Code_Near_Jump]
; ============================================================================

sub_FFF5097B:
  ; XREF IN: 0xFFF506C9(Code_Near_Jump)
  FFF5097B  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50981  F15FED            bclr    #7, 0EDh[r5].b
  FFF50984  FB42ECEA0000      mov.l   #byte_EAEC, r4  ; XREF OUT: 0x0000EAEC:byte_EAEC
  FFF5098A  F15EED            bclr    #6, 0EDh[r5].b
  FFF5098D  F84400            mov.b   #0, [r4]
  FFF50990  02                rts
