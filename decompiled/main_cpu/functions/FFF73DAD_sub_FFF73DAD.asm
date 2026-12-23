; ============================================================================
; Function: sub_FFF73DAD
; Address:  0xFFF73DAD - 0xFFF73E6E (size=193 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF73F07 (sub_FFF73EED) [Code_Near_Call]
;   <- 0xFFF73F52 (sub_FFF73EED) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A5C6 (sub_FFF7A5C6) [Code_Near_Call]
; ============================================================================

sub_FFF73DAD:
  ; XREF IN: 0xFFF73F07(Code_Near_Call), 0xFFF73F52(Code_Near_Call)
  FFF73DAD  6E6C              pushm   r6-r12
  FFF73DAF  7100B0            add     #-50h, sp, sp
  FFF73DB2  711601            add     #1, r1, r6
  FFF73DB5  71150E            add     #0Eh, r1, r5
  FFF73DB8  71111C            add     #1Ch, r1, r1
  FFF73DBB  E305              mov.l   r5, 50h+var_50[sp]
  FFF73DBD  3E010C            mov.l   #0Ch, 50h+var_4C[sp]
  FFF73DC0  A081              mov.l   r1, 50h+var_48[sp]
  FFF73DC2  3E0304            mov.l   #4, 50h+var_44[sp]
  FFF73DC5  3E0400            mov.l   #0, 50h+var_40[sp]
  FFF73DC8  3E0504            mov.l   #4, 50h+var_3C[sp]
  FFF73DCB  71690A            add     #0Ah, r6, r9
  FFF73DCE  EF3C              mov.l   r3, r12
  FFF73DD0  EF2B              mov.l   r2, r11
  FFF73DD2  EF0A              mov.l   sp, r10
  FFF73DD4  710818            add     #50h+var_38, sp, r8
loc_FFF73DD7:
  ; XREF IN: 0xFFF73E08(Code_Near_Jump), 0xFFF73E14(Code_Near_Jump)
  FFF73DD7  6106              cmp     #0, r6
  FFF73DD9  203D              beq.b   loc_FFF73E16  ; XREF OUT: 0xFFF73E16:loc_FFF73E16
  FFF73DDB  B06F              movu.b  1[r6], r7
  FFF73DDD  6C87              shll    #8, r7
  FFF73DDF  4867              add     [r6], r7
  FFF73DE1  2035              beq.b   loc_FFF73E16  ; XREF OUT: 0xFFF73E16:loc_FFF73E16
  FFF73DE3  EF81              mov.l   r8, r1
  FFF73DE5  EF72              mov.l   r7, r2
  FFF73DE7  05DF6700          bsr.a   sub_FFF7A5C6  ; XREF OUT: 0xFFF7A5C6:sub_FFF7A5C6
  FFF73DEB  6101              cmp     #0, r1
  FFF73DED  2B06              ble.b   loc_FFF73DF3  ; XREF OUT: 0xFFF73DF3:loc_FFF73DF3
  FFF73DEF  4B18              add     r1, r8
  FFF73DF1  2E13              bra.b   loc_FFF73E04  ; XREF OUT: 0xFFF73E04:loc_FFF73E04
loc_FFF73DF3:
  ; XREF IN: 0xFFF73DED(Code_Near_Jump)
  FFF73DF3  76070001          cmp     #100h, r7
  FFF73DF7  2309              bltu.b  loc_FFF73E00  ; XREF OUT: 0xFFF73E00:loc_FFF73E00
  FFF73DF9  EF75              mov.l   r7, r5
  FFF73DFB  FD2085            mov.b   r5, [r8+]
  FFF73DFE  6887              shlr    #8, r7
loc_FFF73E00:
  ; XREF IN: 0xFFF73DF7(Code_Near_Jump)
  FFF73E00  C387              mov.b   r7, [r8]
  FFF73E02  6218              add     #1, r8
loc_FFF73E04:
  ; XREF IN: 0xFFF73DF1(Code_Near_Jump)
  FFF73E04  6226              add     #2, r6
  FFF73E06  4796              cmp     r9, r6
  FFF73E08  23CF              bltu.b  loc_FFF73DD7  ; XREF OUT: 0xFFF73DD7:loc_FFF73DD7
  FFF73E0A  ECA6              mov.l   [r10], r6
  FFF73E0C  EF69              mov.l   r6, r9
  FFF73E0E  0689A901          add     4[r10].l, r9
  FFF73E12  628A              add     #8, r10
  FFF73E14  2EC3              bra.b   loc_FFF73DD7  ; XREF OUT: 0xFFF73DD7:loc_FFF73DD7
loc_FFF73E16:
  ; XREF IN: 0xFFF73DD9(Code_Near_Jump), 0xFFF73DE1(Code_Near_Jump)
  FFF73E16  F88400            mov.b   #0, [r8]
  FFF73E19  DDB506            mov.w   0Ch[r11], r5
  FFF73E1C  710218            add     #50h+var_38, sp, r2
  FFF73E1F  FF0728            sub     r2, r8, r7
  FFF73E22  6015              sub     #1, r5
  FFF73E24  4775              cmp     r7, r5
  FFF73E26  2B2B              ble.b   loc_FFF73E51  ; XREF OUT: 0xFFF73E51:loc_FFF73E51
  FFF73E28  ECC6              mov.l   [r12], r6
  FFF73E2A  4375              sub     r7, r5
  FFF73E2C  FC1756            min     r5, r6
  FFF73E2F  EDB502            mov.l   8[r11], r5
  FFF73E32  EF63              mov.l   r6, r3
  FFF73E34  FF2457            add     r5, r7, r4
  FFF73E37  4754              cmp     r5, r4
  FFF73E39  2A0A              bgt.b   loc_FFF73E43  ; XREF OUT: 0xFFF73E43:loc_FFF73E43
  FFF73E3B  EF41              mov.l   r4, r1
  FFF73E3D  EF52              mov.l   r5, r2
  FFF73E3F  7F8F              smovf
  FFF73E41  2E1C              bra.b   loc_FFF73E5D  ; XREF OUT: 0xFFF73E5D:loc_FFF73E5D
loc_FFF73E43:
  ; XREF IN: 0xFFF73E39(Code_Near_Jump)
  FFF73E43  FF2143            add     r4, r3, r1
  FFF73E46  FF2253            add     r5, r3, r2
  FFF73E49  6011              sub     #1, r1
  FFF73E4B  6012              sub     #1, r2
  FFF73E4D  7F8B              smovb
  FFF73E4F  2E0E              bra.b   loc_FFF73E5D  ; XREF OUT: 0xFFF73E5D:loc_FFF73E5D
loc_FFF73E51:
  ; XREF IN: 0xFFF73E26(Code_Near_Jump)
  FFF73E51  E3C5              mov.l   r5, [r12]
  FFF73E53  EDB102            mov.l   8[r11], r1
  FFF73E56  EF53              mov.l   r5, r3
  FFF73E58  7F8F              smovf
  FFF73E5A  3F6C1B            rtsd    #6Ch, r6-r12 ; 'l'
loc_FFF73E5D:
  ; XREF IN: 0xFFF73E41(Code_Near_Jump), 0xFFF73E4F(Code_Near_Jump)
  FFF73E5D  EDB102            mov.l   8[r11], r1
  FFF73E60  710218            add     #50h+var_38, sp, r2
  FFF73E63  EF73              mov.l   r7, r3
  FFF73E65  7F8F              smovf
  FFF73E67  4B76              add     r7, r6
  FFF73E69  E3C6              mov.l   r6, [r12]
  FFF73E6B  3F6C1B            rtsd    #6Ch, r6-r12
