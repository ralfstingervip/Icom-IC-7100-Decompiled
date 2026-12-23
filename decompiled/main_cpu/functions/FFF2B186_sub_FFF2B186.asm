; ============================================================================
; Function: sub_FFF2B186
; Address:  0xFFF2B186 - 0xFFF2B194 (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2B0FD (sub_FFF2B0FD) [Code_Near_Jump]
; ============================================================================

sub_FFF2B186:
  FFF2B186  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2B18C  5B12              movu.b  r1, r2
  FFF2B18E  59514C            movu.b  4Ch[r5], r1
  FFF2B191  386CFF            bra.w   sub_FFF2B0FD  ; XREF OUT: 0xFFF2B0FD:sub_FFF2B0FD
