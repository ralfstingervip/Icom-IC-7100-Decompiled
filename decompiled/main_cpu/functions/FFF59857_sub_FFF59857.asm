; ============================================================================
; Function: sub_FFF59857
; Address:  0xFFF59857 - 0xFFF59865 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF59857:
  FFF59857  FB422BF70000      mov.l   #byte_F72B, r4  ; XREF OUT: 0x0000F72B:byte_F72B
  FFF5985D  5845              movu.b  [r4], r5
  FFF5985F  6105              cmp     #0, r5
  FFF59861  FCDB11            scne.l  r1
  FFF59864  02                rts
