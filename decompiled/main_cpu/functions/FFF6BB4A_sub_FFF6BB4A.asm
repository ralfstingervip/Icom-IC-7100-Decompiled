; ============================================================================
; Function: sub_FFF6BB4A
; Address:  0xFFF6BB4A - 0xFFF6BB56 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3409B (sub_FFF34034) [Code_Near_Call]
; ============================================================================

sub_FFF6BB4A:
  ; XREF IN: 0xFFF3409B(Code_Near_Call)
  FFF6BB4A  FB4250250000      mov.l   #byte_2550, r4  ; XREF OUT: 0x00002550:byte_2550
  FFF6BB50  E041              mov.l   [r4], [r1]
  FFF6BB52  E14201            mov.l   4[r4], [r2]
  FFF6BB55  02                rts
