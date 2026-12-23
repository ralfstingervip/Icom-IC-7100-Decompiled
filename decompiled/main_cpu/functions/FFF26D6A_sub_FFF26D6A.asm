; ============================================================================
; Function: sub_FFF26D6A
; Address:  0xFFF26D6A - 0xFFF26DB3 (size=73 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF26C04 (sub_FFF26C04) [Code_Near_Call]
; ============================================================================

sub_FFF26D6A:
  ; XREF IN: 0xFFF846CC(Data_Offset)
  FFF26D6A  7EA6              push.l  r6
  FFF26D6C  6040              sub     #4, sp
  FFF26D6E  EC14              mov.l   [r1], r4
  FFF26D70  EF16              mov.l   r1, r6
  FFF26D72  5845              movu.b  [r4], r5
  FFF26D74  EF01              mov.l   sp, r1
  FFF26D76  751563            mul     #63h, r5 ; 'c'
  FFF26D79  FD7895FF00        divu    #0FFh, r5
  FFF26D7E  6215              add     #1, r5
  FFF26D80  5B52              movu.b  r5, r2
  FFF26D82  05603CFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF26D86  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26D8C  66A3              mov.l   #0Ah, r3
  FFF26D8E  754220            mov.l   #20h, r2 ; ' '
  FFF26D91  7F88              sstr.b
  FFF26D93  6040              sub     #4, sp
  FFF26D95  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF26D99  FB22B8B20000      mov.l   #byte_B2B8, r2  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26D9F  710104            add     #8+var_4, sp, r1
  FFF26DA2  6634              mov.l   #3, r4
  FFF26DA4  6603              mov.l   #0, r3
  FFF26DA6  39D8E2            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF26DA9  6240              add     #4, sp
  FFF26DAB  EF61              mov.l   r6, r1
  FFF26DAD  3957FE            bsr.w   sub_FFF26C04  ; XREF OUT: 0xFFF26C04:sub_FFF26C04
  FFF26DB0  3F6602            rtsd    #8, r6-r6
