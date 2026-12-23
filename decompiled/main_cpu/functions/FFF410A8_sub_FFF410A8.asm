; ============================================================================
; Function: sub_FFF410A8
; Address:  0xFFF410A8 - 0xFFF41173 (size=203 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF41186 (sub_FFF41173) [Code_Near_Call]
;   <- 0xFFF411BD (sub_FFF41173) [Code_Near_Call]
; ============================================================================

sub_FFF410A8:
  ; XREF IN: 0xFFF41186(Code_Near_Call), 0xFFF411BD(Code_Near_Call)
  FFF410A8  6E6B              pushm   r6-r11
  FFF410AA  6080              sub     #8, sp
  FFF410AC  5F35              movu.w  r3, r5
  FFF410AE  77157D7901        mul     #1797Dh, r5
  FFF410B3  660F              mov.l   #0, r15
  FFF410B5  FB8224CDF8FF      mov.l   #unk_FFF8CD24, r8  ; XREF OUT: 0xFFF8CD24:unk_FFF8CD24
  FFF410BB  FD9353            shlr    #13h, r5, r3
  FFF410BE  EF2A              mov.l   r2, r10
  FFF410C0  EF19              mov.l   r1, r9
  FFF410C2  EF56              mov.l   r5, r6
  FFF410C4  E30F              mov.l   r15, 8+var_8[sp]
  FFF410C6  E70F01            mov.l   r15, 8+var_4[sp]
  FFF410C9  710104            add     #8+var_4, sp, r1
  FFF410CC  EF02              mov.l   sp, r2
  FFF410CE  728B0004          add     #400h, r8, r11
  FFF410D2  6617              mov.l   #1, r7
loc_FFF410D4:
  ; XREF IN: 0xFFF41148(Code_Near_Jump)
  FFF410D4  4BF3              add     r15, r3
  FFF410D6  5F33              movu.w  r3, r3
  FFF410D8  76030102          cmp     #201h, r3
  FFF410DC  280F              bge.b   loc_FFF410EB  ; XREF OUT: 0xFFF410EB:loc_FFF410EB
  FFF410DE  FE5385            mov.w   [r3, r8], r5
  FFF410E1  D325              mov.w   r5, [r2]
  FFF410E3  FC0735            neg     r3, r5
  FFF410E6  FE55B4            mov.w   [r5, r11], r4
  FFF410E9  2E38              bra.b   loc_FFF41121  ; XREF OUT: 0xFFF41121:loc_FFF41121
loc_FFF410EB:
  ; XREF IN: 0xFFF410DC(Code_Near_Jump)
  FFF410EB  76030004          cmp     #400h, r3
  FFF410EF  2817              bge.b   loc_FFF41106  ; XREF OUT: 0xFFF41106:loc_FFF41106
  FFF410F1  723300FE          add     #-200h, r3, r3
  FFF410F5  5F33              movu.w  r3, r3
  FFF410F7  FC0735            neg     r3, r5
  FFF410FA  FE55B4            mov.w   [r5, r11], r4
  FFF410FD  FE5385            mov.w   [r3, r8], r5
  FFF41100  D324              mov.w   r4, [r2]
  FFF41102  7E15              neg     r5
  FFF41104  2E3A              bra.b   loc_FFF4113E  ; XREF OUT: 0xFFF4113E:loc_FFF4113E
loc_FFF41106:
  ; XREF IN: 0xFFF410EF(Code_Near_Jump)
  FFF41106  76030106          cmp     #601h, r3
  FFF4110A  281B              bge.b   loc_FFF41125  ; XREF OUT: 0xFFF41125:loc_FFF41125
  FFF4110C  723300FC          add     #-400h, r3, r3
  FFF41110  5F33              movu.w  r3, r3
  FFF41112  FE5385            mov.w   [r3, r8], r5
  FFF41115  7E15              neg     r5
  FFF41117  D325              mov.w   r5, [r2]
  FFF41119  FC0735            neg     r3, r5
  FFF4111C  FE55B4            mov.w   [r5, r11], r4
  FFF4111F  7E14              neg     r4
loc_FFF41121:
  ; XREF IN: 0xFFF410E9(Code_Near_Jump)
  FFF41121  D314              mov.w   r4, [r1]
  FFF41123  2E1D              bra.b   loc_FFF41140  ; XREF OUT: 0xFFF41140:loc_FFF41140
loc_FFF41125:
  ; XREF IN: 0xFFF4110A(Code_Near_Jump)
  FFF41125  76030008          cmp     #800h, r3
  FFF41129  2843              bge.b   loc_FFF4116C  ; XREF OUT: 0xFFF4116C:loc_FFF4116C
  FFF4112B  723300FA          add     #-600h, r3, r3
  FFF4112F  5F33              movu.w  r3, r3
  FFF41131  FC0734            neg     r3, r4
  FFF41134  FE54B5            mov.w   [r4, r11], r5
  FFF41137  7E15              neg     r5
  FFF41139  D325              mov.w   r5, [r2]
  FFF4113B  FE5385            mov.w   [r3, r8], r5
loc_FFF4113E:
  ; XREF IN: 0xFFF41104(Code_Near_Jump)
  FFF4113E  D315              mov.w   r5, [r1]
loc_FFF41140:
  ; XREF IN: 0xFFF41123(Code_Near_Jump)
  FFF41140  621F              add     #1, r15
  FFF41142  6222              add     #2, r2
  FFF41144  6221              add     #2, r1
  FFF41146  612F              cmp     #2, r15
  FFF41148  298C              blt.b   loc_FFF410D4  ; XREF OUT: 0xFFF410D4:loc_FFF410D4
  FFF4114A  DC02              mov.w   8+var_8[sp], r2
  FFF4114C  980D              mov.w   8+var_6[sp], r5
  FFF4114E  FD9064            shlr    #10h, r6, r4
  FFF41151  6474              and     #7, r4
  FFF41153  4325              sub     r2, r5
  FFF41155  4F45              mul     r4, r5
  FFF41157  6A35              shar    #3, r5
  FFF41159  4B25              add     r2, r5
  FFF4115B  D395              mov.w   r5, [r9]
  FFF4115D  9882              mov.w   8+var_4[sp], r2
  FFF4115F  988D              mov.w   8+var_2[sp], r5
  FFF41161  4325              sub     r2, r5
  FFF41163  4F45              mul     r4, r5
  FFF41165  6A35              shar    #3, r5
  FFF41167  4B25              add     r2, r5
  FFF41169  D3A5              mov.w   r5, [r10]
  FFF4116B  0B                bra.s   loc_FFF4116E  ; XREF OUT: 0xFFF4116E:loc_FFF4116E
loc_FFF4116C:
  ; XREF IN: 0xFFF41129(Code_Near_Jump)
  FFF4116C  6607              mov.l   #0, r7
loc_FFF4116E:
  ; XREF IN: 0xFFF4116B(Code_Near_Jump)
  FFF4116E  EF71              mov.l   r7, r1
  FFF41170  3F6B08            rtsd    #20h, r6-r11
