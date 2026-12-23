; ============================================================================
; Function: sub_FFF26C8B
; Address:  0xFFF26C8B - 0xFFF26CE8 (size=93 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF26C04 (sub_FFF26C04) [Code_Near_Call]
; ============================================================================

sub_FFF26C8B:
  ; XREF IN: 0xFFF846B4(Data_Offset)
  FFF26C8B  6E67              pushm   r6-r7
  FFF26C8D  6040              sub     #4, sp
  FFF26C8F  EC15              mov.l   [r1], r5
  FFF26C91  EF16              mov.l   r1, r6
  FFF26C93  5851              movu.b  [r5], r1
  FFF26C95  FB72B8B20000      mov.l   #byte_B2B8, r7  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26C9B  052E3DFF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF26C9F  C301              mov.b   r1, 4+var_4[sp]
  FFF26CA1  EF71              mov.l   r7, r1
  FFF26CA3  66A3              mov.l   #0Ah, r3
  FFF26CA5  754220            mov.l   #20h, r2 ; ' '
  FFF26CA8  7F88              sstr.b
  FFF26CAA  6040              sub     #4, sp
  FFF26CAC  6614              mov.l   #1, r4
  FFF26CAE  3C0206            mov.b   #6, 8+var_6[sp]
  FFF26CB1  F8090101          mov.w   #101h, 8+var_8[sp]
  FFF26CB5  EF72              mov.l   r7, r2
  FFF26CB7  710104            add     #8+var_4, sp, r1
  FFF26CBA  EF43              mov.l   r4, r3
  FFF26CBC  3988E3            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF26CBF  6240              add     #4, sp
  FFF26CC1  FB1263E8F9FF      mov.l   #unk_FFF9E863, r1  ; XREF OUT: 0xFFF9E863:unk_FFF9E863
  FFF26CC7  6602              mov.l   #0, r2
  FFF26CC9  FB36FF            mov.l   #-1, r3
  FFF26CCC  7F80              suntil.b
  FFF26CCE  717103            add     #3, r7, r1
  FFF26CD1  EF35              mov.l   r3, r5
  FFF26CD3  FB36FE            mov.l   #-2, r3
  FFF26CD6  4353              sub     r5, r3
  FFF26CD8  FB2263E8F9FF      mov.l   #unk_FFF9E863, r2  ; XREF OUT: 0xFFF9E863:unk_FFF9E863
  FFF26CDE  7F8F              smovf
  FFF26CE0  EF61              mov.l   r6, r1
  FFF26CE2  3922FF            bsr.w   sub_FFF26C04  ; XREF OUT: 0xFFF26C04:sub_FFF26C04
  FFF26CE5  3F6703            rtsd    #0Ch, r6-r7
