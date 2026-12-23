; ============================================================================
; Function: sub_FFF26DB3
; Address:  0xFFF26DB3 - 0xFFF26DE1 (size=46 bytes, chunks=1)
; ============================================================================

sub_FFF26DB3:
  ; XREF IN: 0xFFF26E2F(Data_Offset), 0xFFF846D4(Data_Offset)
  FFF26DB3  6E67              pushm   r6-r7
  FFF26DB5  B02B              movu.b  1[r2], r3
  FFF26DB7  EC14              mov.l   [r1], r4
  FFF26DB9  A82E              mov.l   4[r2], r6
  FFF26DBB  4C43              mul     [r4], r3
  FFF26DBD  EF27              mov.l   r2, r7
  FFF26DBF  4B36              add     r3, r6
  FFF26DC1  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26DC7  66A3              mov.l   #0Ah, r3
  FFF26DC9  754220            mov.l   #20h, r2 ; ' '
  FFF26DCC  7F88              sstr.b
  FFF26DCE  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26DD4  B07B              movu.b  1[r7], r3
  FFF26DD6  EF62              mov.l   r6, r2
  FFF26DD8  FD74530A          min     #0Ah, r3
  FFF26DDC  7F8F              smovf
  FFF26DDE  3F6702            rtsd    #8, r6-r7
