; ============================================================================
; Function: sub_FFF0AE9E
; Address:  0xFFF0AE9E - 0xFFF0AEAB (size=13 bytes, chunks=1)
; ============================================================================

sub_FFF0AE9E:
  ; XREF IN: 0xFFF7DAE8(Data_Offset)
  FFF0AE9E  FB521C1DF8FF      mov.l   #unk_FFF81D1C, r5  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF0AEA4  C251280C          mov.b   0C28h[r5], [r1]
  FFF0AEA8  6211              add     #1, r1
  FFF0AEAA  02                rts
