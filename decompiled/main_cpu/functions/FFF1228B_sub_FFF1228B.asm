; ============================================================================
; Function: sub_FFF1228B
; Address:  0xFFF1228B - 0xFFF12292 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4FD2E (sub_FFF4FE07) [Code_Near_Call]
; ============================================================================

sub_FFF1228B:
  ; XREF IN: 0xFFF4FD2E(Code_Near_Call)
  FFF1228B  F812632C0000      mov.l   #byte_2C63, [r1]  ; XREF OUT: 0x00002C63:byte_2C63
  FFF12291  02                rts
