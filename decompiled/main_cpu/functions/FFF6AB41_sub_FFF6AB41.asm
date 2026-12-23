; ============================================================================
; Function: sub_FFF6AB41
; Address:  0xFFF6AB41 - 0xFFF6AB65 (size=36 bytes, chunks=1)
; ============================================================================

sub_FFF6AB41:
  ; XREF IN: 0xFFF7FB5C(Data_Offset)
  FFF6AB41  F81402            mov.b   #2, [r1]
  FFF6AB44  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6AB4A  EC45              mov.l   [r4], r5
  FFF6AB4C  6105              cmp     #0, r5
  FFF6AB4E  2B14              ble.b   loc_FFF6AB62  ; XREF OUT: 0xFFF6AB62:loc_FFF6AB62
  FFF6AB50  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6AB56  5845              movu.b  [r4], r5
  FFF6AB58  6105              cmp     #0, r5
  FFF6AB5A  1D                bne.s   loc_FFF6AB5F  ; XREF OUT: 0xFFF6AB5F:loc_FFF6AB5F
  FFF6AB5B  F81401            mov.b   #1, [r1]
  FFF6AB5E  0C                bra.s   loc_FFF6AB62  ; XREF OUT: 0xFFF6AB62:loc_FFF6AB62
loc_FFF6AB5F:
  ; XREF IN: 0xFFF6AB5A(Code_Near_Jump)
  FFF6AB5F  F81400            mov.b   #0, [r1]
loc_FFF6AB62:
  ; XREF IN: 0xFFF6AB4E(Code_Near_Jump), 0xFFF6AB5E(Code_Near_Jump)
  FFF6AB62  6601              mov.l   #0, r1
  FFF6AB64  02                rts
