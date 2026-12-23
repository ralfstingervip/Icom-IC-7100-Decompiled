; ============================================================================
; Function: sub_FFF16812
; Address:  0xFFF16812 - 0xFFF1681D (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2426B (sub_FFF2426B) [Code_Near_Call]
; ============================================================================

sub_FFF16812:
  ; XREF IN: 0xFFF2426B(Code_Near_Call)
  FFF16812  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF16818  F9449800          mov.b   #0, 98h[r4]
  FFF1681C  02                rts
