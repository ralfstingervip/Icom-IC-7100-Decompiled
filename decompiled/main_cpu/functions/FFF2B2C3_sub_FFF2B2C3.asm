; ============================================================================
; Function: sub_FFF2B2C3
; Address:  0xFFF2B2C3 - 0xFFF2B2D0 (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2B285 (sub_FFF2B285) [Code_Near_Jump]
; ============================================================================

sub_FFF2B2C3:
  FFF2B2C3  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2B2C9  5B12              movu.b  r1, r2
  FFF2B2CB  59514C            movu.b  4Ch[r5], r1
  FFF2B2CE  2EB7              bra.b   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
