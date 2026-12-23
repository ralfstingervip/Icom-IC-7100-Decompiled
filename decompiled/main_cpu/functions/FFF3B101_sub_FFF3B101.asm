; ============================================================================
; Function: sub_FFF3B101
; Address:  0xFFF3B101 - 0xFFF3B12E (size=45 bytes, chunks=1)
; ============================================================================

sub_FFF3B101:
  ; XREF IN: 0xFFF86340(Data_Offset)
  FFF3B101  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B107  5845              movu.b  [r4], r5
  FFF3B109  6105              cmp     #0, r5
  FFF3B10B  2122              bne.b   loc_FFF3B12D  ; XREF OUT: 0xFFF3B12D:loc_FFF3B12D
  FFF3B10D  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF3B113  5C55              movu.w  [r5], r5
  FFF3B115  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3B11B  6215              add     #1, r5
  FFF3B11D  593440            movu.b  40h[r3], r4
  FFF3B120  64F5              and     #0Fh, r5
  FFF3B122  7624C300          and     #0C3h, r4
  FFF3B126  6C25              shll    #2, r5
  FFF3B128  5754              or      r5, r4
  FFF3B12A  C73440            mov.b   r4, 40h[r3]
loc_FFF3B12D:
  ; XREF IN: 0xFFF3B10B(Code_Near_Jump)
  FFF3B12D  02                rts
