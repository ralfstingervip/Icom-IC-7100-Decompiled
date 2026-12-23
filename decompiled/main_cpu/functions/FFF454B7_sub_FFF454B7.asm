; ============================================================================
; Function: sub_FFF454B7
; Address:  0xFFF454B7 - 0xFFF454C2 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43FD2 (sub_FFF43FC3) [Code_Near_Call]
; ============================================================================

sub_FFF454B7:
  ; XREF IN: 0xFFF43FD2(Code_Near_Call)
  FFF454B7  FB22EDDB0000      mov.l   #byte_DBED, r2  ; XREF OUT: 0x0000DBED:byte_DBED
  FFF454BD  6683              mov.l   #8, r3
  FFF454BF  7F8F              smovf
  FFF454C1  02                rts
