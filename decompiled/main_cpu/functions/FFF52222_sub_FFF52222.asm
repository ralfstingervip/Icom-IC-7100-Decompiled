; ============================================================================
; Function: sub_FFF52222
; Address:  0xFFF52222 - 0xFFF5223B (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF52222:
  ; XREF IN: 0xFFF514D1(Data_Offset)
  FFF52222  7EA6              push.l  r6
  FFF52224  EF26              mov.l   r2, r6
  FFF52226  EF12              mov.l   r1, r2
  FFF52228  FB127A0D0000      mov.l   #byte_D7A, r1  ; XREF OUT: 0x00000D7A:byte_D7A
  FFF5222E  754310            mov.l   #10h, r3
  FFF52231  7F8F              smovf
  FFF52233  F86404            mov.b   #4, [r6]
  FFF52236  6611              mov.l   #1, r1
  FFF52238  3F6601            rtsd    #4, r6-r6
