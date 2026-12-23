; ============================================================================
; Function: sub_FFF0B0BD
; Address:  0xFFF0B0BD - 0xFFF0B0C9 (size=12 bytes, chunks=1)
; ============================================================================

sub_FFF0B0BD:
  ; XREF IN: 0xFFF7DA18(Data_Offset)
  FFF0B0BD  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B0C3  B1C5              movu.b  6[r4], r5
  FFF0B0C5  FD2015            mov.b   r5, [r1+]
  FFF0B0C8  02                rts
