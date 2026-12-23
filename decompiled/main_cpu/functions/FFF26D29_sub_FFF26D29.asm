; ============================================================================
; Function: sub_FFF26D29
; Address:  0xFFF26D29 - 0xFFF26D6A (size=65 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF26C04 (sub_FFF26C04) [Code_Near_Call]
; ============================================================================

sub_FFF26D29:
  ; XREF IN: 0xFFF846C4(Data_Offset)
  FFF26D29  7EA6              push.l  r6
  FFF26D2B  6040              sub     #4, sp
  FFF26D2D  EC15              mov.l   [r1], r5
  FFF26D2F  EF16              mov.l   r1, r6
  FFF26D31  5851              movu.b  [r5], r1
  FFF26D33  6211              add     #1, r1
  FFF26D35  5B11              movu.b  r1, r1
  FFF26D37  05923CFF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF26D3B  C301              mov.b   r1, 4+var_4[sp]
  FFF26D3D  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26D43  66A3              mov.l   #0Ah, r3
  FFF26D45  754220            mov.l   #20h, r2 ; ' '
  FFF26D48  7F88              sstr.b
  FFF26D4A  6040              sub     #4, sp
  FFF26D4C  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF26D50  FB22B8B20000      mov.l   #byte_B2B8, r2  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26D56  710104            add     #8+var_4, sp, r1
  FFF26D59  6624              mov.l   #2, r4
  FFF26D5B  6613              mov.l   #1, r3
  FFF26D5D  3921E3            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF26D60  6240              add     #4, sp
  FFF26D62  EF61              mov.l   r6, r1
  FFF26D64  39A0FE            bsr.w   sub_FFF26C04  ; XREF OUT: 0xFFF26C04:sub_FFF26C04
  FFF26D67  3F6602            rtsd    #8, r6-r6
