; ============================================================================
; Function: sub_FFF5ACDF
; Address:  0xFFF5ACDF - 0xFFF5ACEE (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF535BD (sub_FFF535BD) [Code_Near_Jump]
; ============================================================================

sub_FFF5ACDF:
  ; XREF IN: 0xFFF535BD(Code_Near_Jump)
  FFF5ACDF  FB1244CF0000      mov.l   #byte_CF44, r1  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF5ACE5  7543C8            mov.l   #-38h, r3
  FFF5ACE8  7542FF            mov.l   #-1, r2
  FFF5ACEB  7F88              sstr.b
  FFF5ACED  02                rts
