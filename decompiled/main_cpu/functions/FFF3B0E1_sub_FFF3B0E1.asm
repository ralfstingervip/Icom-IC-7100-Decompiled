; ============================================================================
; Function: sub_FFF3B0E1
; Address:  0xFFF3B0E1 - 0xFFF3B101 (size=32 bytes, chunks=1)
; ============================================================================

sub_FFF3B0E1:
  ; XREF IN: 0xFFF862E0(Data_Offset)
  FFF3B0E1  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B0E7  5845              movu.b  [r4], r5
  FFF3B0E9  6105              cmp     #0, r5
  FFF3B0EB  2115              bne.b   loc_FFF3B100  ; XREF OUT: 0xFFF3B100:loc_FFF3B100
  FFF3B0ED  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF3B0F3  5C55              movu.w  [r5], r5
  FFF3B0F5  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3B0FB  6215              add     #1, r5
  FFF3B0FD  C7453C            mov.b   r5, 3Ch[r4]
loc_FFF3B100:
  ; XREF IN: 0xFFF3B0EB(Code_Near_Jump)
  FFF3B100  02                rts
