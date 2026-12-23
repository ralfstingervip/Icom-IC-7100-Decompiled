; ============================================================================
; Function: sub_FFF0A880
; Address:  0xFFF0A880 - 0xFFF0A89F (size=31 bytes, chunks=1)
; ============================================================================

sub_FFF0A880:
  ; XREF IN: 0xFFF7DD0C(Data_Offset), 0xFFF7DD1C(Data_Offset), 0xFFF7DD2C(Data_Offset)
  FFF0A880  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A886  5845              movu.b  [r4], r5
  FFF0A888  6611              mov.l   #1, r1
  FFF0A88A  6105              cmp     #0, r5
  FFF0A88C  2012              beq.b   loc_FFF0A89E  ; XREF OUT: 0xFFF0A89E:loc_FFF0A89E
  FFF0A88E  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A894  B0CD              movu.b  3[r4], r5
  FFF0A896  6105              cmp     #0, r5
  FFF0A898  14                beq.s   loc_FFF0A89C  ; XREF OUT: 0xFFF0A89C:loc_FFF0A89C
  FFF0A899  6125              cmp     #2, r5
  FFF0A89B  1B                bne.s   loc_FFF0A89E  ; XREF OUT: 0xFFF0A89E:loc_FFF0A89E
loc_FFF0A89C:
  ; XREF IN: 0xFFF0A898(Code_Near_Jump)
  FFF0A89C  6601              mov.l   #0, r1
loc_FFF0A89E:
  ; XREF IN: 0xFFF0A88C(Code_Near_Jump), 0xFFF0A89B(Code_Near_Jump)
  FFF0A89E  02                rts
