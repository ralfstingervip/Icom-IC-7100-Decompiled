; ============================================================================
; Function: sub_FFF409FE
; Address:  0xFFF409FE - 0xFFF40A09 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40762 (sub_FFF4075B) [Code_Near_Call]
; ============================================================================

sub_FFF409FE:
  ; XREF IN: 0xFFF40762(Code_Near_Call)
  FFF409FE  FB52340A0000      mov.l   #byte_A34, r5  ; XREF OUT: 0x00000A34:byte_A34
  FFF40A04  F9545500          mov.b   #0, 55h[r5]
  FFF40A08  02                rts
