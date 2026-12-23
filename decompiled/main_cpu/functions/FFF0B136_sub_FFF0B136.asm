; ============================================================================
; Function: sub_FFF0B136
; Address:  0xFFF0B136 - 0xFFF0B146 (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF0B136:
  ; XREF IN: 0xFFF7DAA8(Data_Offset)
  FFF0B136  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B13C  B14D              movu.b  5[r4], r5
  FFF0B13E  6DB5              shll    #1Bh, r5
  FFF0B140  69E5              shlr    #1Eh, r5
  FFF0B142  FD2015            mov.b   r5, [r1+]
  FFF0B145  02                rts
