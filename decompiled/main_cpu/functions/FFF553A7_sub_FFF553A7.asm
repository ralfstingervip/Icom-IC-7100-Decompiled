; ============================================================================
; Function: sub_FFF553A7
; Address:  0xFFF553A7 - 0xFFF553C0 (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF553A7:
  ; XREF IN: 0xFFF553C0(Data_Offset)
  FFF553A7  7EA6              push.l  r6
  FFF553A9  EF26              mov.l   r2, r6
  FFF553AB  EF12              mov.l   r1, r2
  FFF553AD  FB12F9F10000      mov.l   #byte_F1F9, r1  ; XREF OUT: 0x0000F1F9:byte_F1F9
  FFF553B3  754310            mov.l   #10h, r3
  FFF553B6  7F8F              smovf
  FFF553B8  F86404            mov.b   #4, [r6]
  FFF553BB  6611              mov.l   #1, r1
  FFF553BD  3F6601            rtsd    #4, r6-r6
