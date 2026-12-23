; ============================================================================
; Function: sub_FFF6AF62
; Address:  0xFFF6AF62 - 0xFFF6AF78 (size=22 bytes, chunks=1)
; ============================================================================

sub_FFF6AF62:
  ; XREF IN: 0xFFF7FB88(Data_Offset)
  FFF6AF62  FB422FC40000      mov.l   #byte_C42F, r4  ; XREF OUT: 0x0000C42F:byte_C42F
  FFF6AF68  5845              movu.b  [r4], r5
  FFF6AF6A  6105              cmp     #0, r5
  FFF6AF6C  FCD040            sceq.b  [r4]
  FFF6AF6F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6AF75  F054              bset    #4, [r5].b
  FFF6AF77  02                rts
