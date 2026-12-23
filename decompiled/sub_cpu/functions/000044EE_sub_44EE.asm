; ============================================================================
; Function: sub_44EE
; Address:  0x000044EE - 0x000044F4 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0x0000637E (App_Vec_000_Reset) [Code_Near_Call]
; ============================================================================

sub_44EE:
  ; XREF IN: 0x0000637E(Code_Near_Call)
  000044EE  7FDC7220          bclr    #2, @0xFFFFFFDC:8  ; XREF OUT: 0xFFFFFFDC
  000044F2  5470              rts
