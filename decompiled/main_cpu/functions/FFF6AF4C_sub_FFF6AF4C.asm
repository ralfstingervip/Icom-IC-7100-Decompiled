; ============================================================================
; Function: sub_FFF6AF4C
; Address:  0xFFF6AF4C - 0xFFF6AF62 (size=22 bytes, chunks=1)
; ============================================================================

sub_FFF6AF4C:
  ; XREF IN: 0xFFF7FB7C(Data_Offset)
  FFF6AF4C  FB422EC40000      mov.l   #byte_C42E, r4  ; XREF OUT: 0x0000C42E:byte_C42E
  FFF6AF52  5845              movu.b  [r4], r5
  FFF6AF54  6105              cmp     #0, r5
  FFF6AF56  FCD040            sceq.b  [r4]
  FFF6AF59  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6AF5F  F054              bset    #4, [r5].b
  FFF6AF61  02                rts
