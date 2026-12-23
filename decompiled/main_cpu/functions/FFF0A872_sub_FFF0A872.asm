; ============================================================================
; Function: sub_FFF0A872
; Address:  0xFFF0A872 - 0xFFF0A880 (size=14 bytes, chunks=1)
; ============================================================================

sub_FFF0A872:
  ; XREF IN: 0xFFF7DCDC(Data_Offset), 0xFFF7DCFC(Data_Offset)
  FFF0A872  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A878  5845              movu.b  [r4], r5
  FFF0A87A  6105              cmp     #0, r5
  FFF0A87C  FCDB10            sceq.l  r1
  FFF0A87F  02                rts
