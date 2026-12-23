; ============================================================================
; Function: sub_FFF3739C
; Address:  0xFFF3739C - 0xFFF373A9 (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF372A8 (sub_FFF372A8) [Code_Near_Jump]
; ============================================================================

sub_FFF3739C:
  ; XREF IN: 0xFFF373D0(Data_Offset)
  FFF3739C  FB5240080000      mov.l   #byte_840, r5  ; XREF OUT: 0x00000840:byte_840
  FFF373A2  B85A              movu.w  2[r5], r2
  FFF373A4  5851              movu.b  [r5], r1
  FFF373A6  3802FF            bra.w   sub_FFF372A8  ; XREF OUT: 0xFFF372A8:sub_FFF372A8
