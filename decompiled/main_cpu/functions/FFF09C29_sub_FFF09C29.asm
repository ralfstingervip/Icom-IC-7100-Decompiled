; ============================================================================
; Function: sub_FFF09C29
; Address:  0xFFF09C29 - 0xFFF09C4D (size=36 bytes, chunks=1)
; ============================================================================

sub_FFF09C29:
  ; XREF IN: 0xFFF7DB94(Data_Offset)
  FFF09C29  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF09C2F  6601              mov.l   #0, r1
  FFF09C31  F451              btst    #1, [r5].b
  FFF09C33  FCDB52            scgeu.l r5
  FFF09C36  1C                bne.s   loc_FFF09C3A  ; XREF OUT: 0xFFF09C3A:loc_FFF09C3A
  FFF09C37  6621              mov.l   #2, r1
  FFF09C39  02                rts
loc_FFF09C3A:
  ; XREF IN: 0xFFF09C36(Code_Near_Jump)
  FFF09C3A  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF09C40  B0CD              movu.b  3[r4], r5
  FFF09C42  6105              cmp     #0, r5
  FFF09C44  18                bne.s   loc_FFF09C4C  ; XREF OUT: 0xFFF09C4C:loc_FFF09C4C
  FFF09C45  F8490201          mov.w   #102h, [r4]
  FFF09C49  3C4200            mov.b   #0, 2[r4]
loc_FFF09C4C:
  ; XREF IN: 0xFFF09C44(Code_Near_Jump)
  FFF09C4C  02                rts
