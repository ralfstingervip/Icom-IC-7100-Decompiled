; ============================================================================
; Function: sub_FFF6EF1D
; Address:  0xFFF6EF1D - 0xFFF6F152 (size=565 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E29 (sub_FFF64DFE) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF6ED05 (sub_FFF6ED05) [Code_Near_Call]
;   -> 0xFFF6EB38 (sub_FFF6EB38) [Code_Near_Call]
;   -> 0xFFF6593C (sub_FFF6593C) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6EB6C (sub_FFF6EB6C) [Code_Near_Call]
;   -> 0xFFF6EBB6 (sub_FFF6EBB6) [Code_Near_Call]
;   -> 0xFFF6EBF0 (sub_FFF6EBF0) [Code_Near_Call]
; ============================================================================

sub_FFF6EF1D:
  ; XREF IN: 0xFFF64E29(Code_Near_Call)
  FFF6EF1D  6E67              pushm   r6-r7
  FFF6EF1F  6040              sub     #4, sp
  FFF6EF21  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6EF27  5845              movu.b  [r4], r5
  FFF6EF29  6145              cmp     #4, r5
  FFF6EF2B  17                beq.s   loc_FFF6EF32  ; XREF OUT: 0xFFF6EF32:loc_FFF6EF32
  FFF6EF2C  6135              cmp     #3, r5
  FFF6EF2E  14                beq.s   loc_FFF6EF32  ; XREF OUT: 0xFFF6EF32:loc_FFF6EF32
  FFF6EF2F  6605              mov.l   #0, r5
  FFF6EF31  0B                bra.s   loc_FFF6EF34  ; XREF OUT: 0xFFF6EF34:loc_FFF6EF34
loc_FFF6EF32:
  ; XREF IN: 0xFFF6EF2B(Code_Near_Jump), 0xFFF6EF2E(Code_Near_Jump)
  FFF6EF32  6615              mov.l   #1, r5
loc_FFF6EF34:
  ; XREF IN: 0xFFF6EF31(Code_Near_Jump)
  FFF6EF34  EF57              mov.l   r5, r7
  FFF6EF36  39CFFD            bsr.w   sub_FFF6ED05  ; XREF OUT: 0xFFF6ED05:sub_FFF6ED05
  FFF6EF39  EF01              mov.l   sp, r1
  FFF6EF3B  05FDFBFF          bsr.a   sub_FFF6EB38  ; XREF OUT: 0xFFF6EB38:sub_FFF6EB38
  FFF6EF3F  6101              cmp     #0, r1
  FFF6EF41  11                beq.s   loc_FFF6EF4A  ; XREF OUT: 0xFFF6EF4A:loc_FFF6EF4A
  FFF6EF42  7501FF            cmp     #-1, r1
  FFF6EF45  2018              beq.b   loc_FFF6EF5D  ; XREF OUT: 0xFFF6EF5D:loc_FFF6EF5D
  FFF6EF47  389100            bra.w   loc_FFF6EFD8  ; XREF OUT: 0xFFF6EFD8:loc_FFF6EFD8
loc_FFF6EF4A:
  ; XREF IN: 0xFFF6EF41(Code_Near_Jump)
  FFF6EF4A  FB328E270100      mov.l   #byte_1278E, r3  ; XREF OUT: 0x0001278E:byte_1278E
  FFF6EF50  5835              movu.b  [r3], r5
  FFF6EF52  6135              cmp     #3, r5
  FFF6EF54  3B8400            bne.w   loc_FFF6EFD8  ; XREF OUT: 0xFFF6EFD8:loc_FFF6EFD8
  FFF6EF57  F83400            mov.b   #0, [r3]
  FFF6EF5A  387E00            bra.w   loc_FFF6EFD8  ; XREF OUT: 0xFFF6EFD8:loc_FFF6EFD8
loc_FFF6EF5D:
  ; XREF IN: 0xFFF6EF45(Code_Near_Jump)
  FFF6EF5D  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6EF63  5845              movu.b  [r4], r5
  FFF6EF65  6606              mov.l   #0, r6
  FFF6EF67  6135              cmp     #3, r5
  FFF6EF69  2013              beq.b   loc_FFF6EF7C  ; XREF OUT: 0xFFF6EF7C:loc_FFF6EF7C
  FFF6EF6B  6145              cmp     #4, r5
  FFF6EF6D  200F              beq.b   loc_FFF6EF7C  ; XREF OUT: 0xFFF6EF7C:loc_FFF6EF7C
  FFF6EF6F  6631              mov.l   #3, r1
  FFF6EF71  05CB69FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF6EF75  39D402            bsr.w   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF6EF78  6611              mov.l   #1, r1
  FFF6EF7A  2E53              bra.b   loc_FFF6EFCD  ; XREF OUT: 0xFFF6EFCD:loc_FFF6EFCD
loc_FFF6EF7C:
  ; XREF IN: 0xFFF6EF69(Code_Near_Jump), 0xFFF6EF6D(Code_Near_Jump)
  FFF6EF7C  5805              movu.b  4+var_4[sp], r5
  FFF6EF7E  6115              cmp     #1, r5
  FFF6EF80  2010              beq.b   loc_FFF6EF90  ; XREF OUT: 0xFFF6EF90:loc_FFF6EF90
  FFF6EF82  6125              cmp     #2, r5
  FFF6EF84  2016              beq.b   loc_FFF6EF9A  ; XREF OUT: 0xFFF6EF9A:loc_FFF6EF9A
  FFF6EF86  6135              cmp     #3, r5
  FFF6EF88  2029              beq.b   loc_FFF6EFB1  ; XREF OUT: 0xFFF6EFB1:loc_FFF6EFB1
  FFF6EF8A  6145              cmp     #4, r5
  FFF6EF8C  2028              beq.b   loc_FFF6EFB4  ; XREF OUT: 0xFFF6EFB4:loc_FFF6EFB4
  FFF6EF8E  2E37              bra.b   loc_FFF6EFC5  ; XREF OUT: 0xFFF6EFC5:loc_FFF6EFC5
loc_FFF6EF90:
  ; XREF IN: 0xFFF6EF80(Code_Near_Jump)
  FFF6EF90  6631              mov.l   #3, r1
  FFF6EF92  05AA69FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF6EF96  5805              movu.b  4+var_4[sp], r5
  FFF6EF98  2E2D              bra.b   loc_FFF6EFC5  ; XREF OUT: 0xFFF6EFC5:loc_FFF6EFC5
loc_FFF6EF9A:
  ; XREF IN: 0xFFF6EF84(Code_Near_Jump)
  FFF6EF9A  FB328E270100      mov.l   #byte_1278E, r3  ; XREF OUT: 0x0001278E:byte_1278E
  FFF6EFA0  5834              movu.b  [r3], r4
  FFF6EFA2  6104              cmp     #0, r4
  FFF6EFA4  19                bne.s   loc_FFF6EFAD  ; XREF OUT: 0xFFF6EFAD:loc_FFF6EFAD
  FFF6EFA5  6671              mov.l   #7, r1
  FFF6EFA7  059569FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF6EFAB  5805              movu.b  4+var_4[sp], r5
loc_FFF6EFAD:
  ; XREF IN: 0xFFF6EFA4(Code_Near_Jump)
  FFF6EFAD  6616              mov.l   #1, r6
  FFF6EFAF  2E16              bra.b   loc_FFF6EFC5  ; XREF OUT: 0xFFF6EFC5:loc_FFF6EFC5
loc_FFF6EFB1:
  ; XREF IN: 0xFFF6EF88(Code_Near_Jump)
  FFF6EFB1  6631              mov.l   #3, r1
  FFF6EFB3  0B                bra.s   loc_FFF6EFB6  ; XREF OUT: 0xFFF6EFB6:loc_FFF6EFB6
loc_FFF6EFB4:
  ; XREF IN: 0xFFF6EF8C(Code_Near_Jump)
  FFF6EFB4  66B1              mov.l   #0Bh, r1
loc_FFF6EFB6:
  ; XREF IN: 0xFFF6EFB3(Code_Near_Jump)
  FFF6EFB6  058669FF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF6EFBA  FB3283270100      mov.l   #byte_12783, r3  ; XREF OUT: 0x00012783:byte_12783
  FFF6EFC0  F83401            mov.b   #1, [r3]
  FFF6EFC3  5805              movu.b  4+var_4[sp], r5
loc_FFF6EFC5:
  ; XREF IN: 0xFFF6EF8E(Code_Near_Jump), 0xFFF6EF98(Code_Near_Jump), 0xFFF6EFAF(Code_Near_Jump)
  FFF6EFC5  6125              cmp     #2, r5
  FFF6EFC7  11                beq.s   loc_FFF6EFD0  ; XREF OUT: 0xFFF6EFD0:loc_FFF6EFD0
  FFF6EFC8  398102            bsr.w   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF6EFCB  6601              mov.l   #0, r1
loc_FFF6EFCD:
  ; XREF IN: 0xFFF6EF7A(Code_Near_Jump)
  FFF6EFCD  398602            bsr.w   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
loc_FFF6EFD0:
  ; XREF IN: 0xFFF6EFC7(Code_Near_Jump)
  FFF6EFD0  FB328E270100      mov.l   #byte_1278E, r3  ; XREF OUT: 0x0001278E:byte_1278E
  FFF6EFD6  C336              mov.b   r6, [r3]
loc_FFF6EFD8:
  ; XREF IN: 0xFFF6EF47(Code_Near_Jump), 0xFFF6EF54(Code_Near_Jump), 0xFFF6EF5A(Code_Near_Jump)
  FFF6EFD8  FB6238C30000      mov.l   #byte_C338, r6  ; XREF OUT: 0x0000C338:byte_C338
  FFF6EFDE  5964B5            movu.b  0B5h[r6], r4
  FFF6EFE1  FB328F270100      mov.l   #byte_1278F, r3  ; XREF OUT: 0x0001278F:byte_1278F
  FFF6EFE7  4434              cmp     [r3], r4
  FFF6EFE9  2016              beq.b   loc_FFF6EFFF  ; XREF OUT: 0xFFF6EFFF:loc_FFF6EFFF
  FFF6EFEB  6104              cmp     #0, r4
  FFF6EFED  19                bne.s   loc_FFF6EFF6  ; XREF OUT: 0xFFF6EFF6:loc_FFF6EFF6
  FFF6EFEE  395B02            bsr.w   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF6EFF1  6611              mov.l   #1, r1
  FFF6EFF3  396002            bsr.w   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
loc_FFF6EFF6:
  ; XREF IN: 0xFFF6EFED(Code_Near_Jump)
  FFF6EFF6  FB328F270100      mov.l   #byte_1278F, r3  ; XREF OUT: 0x0001278F:byte_1278F
  FFF6EFFC  C163B5            mov.b   0B5h[r6], [r3]
loc_FFF6EFFF:
  ; XREF IN: 0xFFF6EFE9(Code_Near_Jump)
  FFF6EFFF  FB3290270100      mov.l   #byte_12790, r3  ; XREF OUT: 0x00012790:byte_12790
  FFF6F005  4437              cmp     [r3], r7
  FFF6F007  2015              beq.b   loc_FFF6F01C  ; XREF OUT: 0xFFF6F01C:loc_FFF6F01C
  FFF6F009  6107              cmp     #0, r7
  FFF6F00B  19                bne.s   loc_FFF6F014  ; XREF OUT: 0xFFF6F014:loc_FFF6F014
  FFF6F00C  393D02            bsr.w   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF6F00F  6611              mov.l   #1, r1
  FFF6F011  394202            bsr.w   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
loc_FFF6F014:
  ; XREF IN: 0xFFF6F00B(Code_Near_Jump)
  FFF6F014  FB3290270100      mov.l   #byte_12790, r3  ; XREF OUT: 0x00012790:byte_12790
  FFF6F01A  C337              mov.b   r7, [r3]
loc_FFF6F01C:
  ; XREF IN: 0xFFF6F007(Code_Near_Jump)
  FFF6F01C  FB421E160100      mov.l   #byte_1161E, r4  ; XREF OUT: 0x0001161E:byte_1161E
  FFF6F022  5845              movu.b  [r4], r5
  FFF6F024  6105              cmp     #0, r5
  FFF6F026  2013              beq.b   loc_FFF6F039  ; XREF OUT: 0xFFF6F039:loc_FFF6F039
  FFF6F028  FB328E270100      mov.l   #byte_1278E, r3  ; XREF OUT: 0x0001278E:byte_1278E
  FFF6F02E  5835              movu.b  [r3], r5
  FFF6F030  F84400            mov.b   #0, [r4]
  FFF6F033  6115              cmp     #1, r5
  FFF6F035  1C                bne.s   loc_FFF6F039  ; XREF OUT: 0xFFF6F039:loc_FFF6F039
  FFF6F036  F83402            mov.b   #2, [r3]
loc_FFF6F039:
  ; XREF IN: 0xFFF6F026(Code_Near_Jump), 0xFFF6F035(Code_Near_Jump)
  FFF6F039  6107              cmp     #0, r7
  FFF6F03B  201A              beq.b   loc_FFF6F055  ; XREF OUT: 0xFFF6F055:loc_FFF6F055
  FFF6F03D  FB3283270100      mov.l   #byte_12783, r3  ; XREF OUT: 0x00012783:byte_12783
  FFF6F043  5835              movu.b  [r3], r5
  FFF6F045  6105              cmp     #0, r5
  FFF6F047  210E              bne.b   loc_FFF6F055  ; XREF OUT: 0xFFF6F055:loc_FFF6F055
  FFF6F049  FB328E270100      mov.l   #byte_1278E, r3  ; XREF OUT: 0x0001278E:byte_1278E
  FFF6F04F  5835              movu.b  [r3], r5
  FFF6F051  6115              cmp     #1, r5
  FFF6F053  2110              bne.b   loc_FFF6F063  ; XREF OUT: 0xFFF6F063:loc_FFF6F063
loc_FFF6F055:
  ; XREF IN: 0xFFF6F03B(Code_Near_Jump), 0xFFF6F047(Code_Near_Jump)
  FFF6F055  FB4293270100      mov.l   #byte_12793, r4  ; XREF OUT: 0x00012793:byte_12793
  FFF6F05B  FBF294270100      mov.l   #byte_12794, r15  ; XREF OUT: 0x00012794:byte_12794
  FFF6F061  C04F              mov.b   [r4], [r15]
loc_FFF6F063:
  ; XREF IN: 0xFFF6F053(Code_Near_Jump)
  FFF6F063  6107              cmp     #0, r7
  FFF6F065  206D              beq.b   loc_FFF6F0D2  ; XREF OUT: 0xFFF6F0D2:loc_FFF6F0D2
  FFF6F067  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF6F06D  5845              movu.b  [r4], r5
  FFF6F06F  6105              cmp     #0, r5
  FFF6F071  2161              bne.b   loc_FFF6F0D2  ; XREF OUT: 0xFFF6F0D2:loc_FFF6F0D2
  FFF6F073  FB4293270100      mov.l   #byte_12793, r4  ; XREF OUT: 0x00012793:byte_12793
  FFF6F079  FBF294270100      mov.l   #byte_12794, r15  ; XREF OUT: 0x00012794:byte_12794
  FFF6F07F  5844              movu.b  [r4], r4
  FFF6F081  58F3              movu.b  [r15], r3
  FFF6F083  4734              cmp     r3, r4
  FFF6F085  205F              beq.b   loc_FFF6F0E4  ; XREF OUT: 0xFFF6F0E4:loc_FFF6F0E4
  FFF6F087  5965B5            movu.b  0B5h[r6], r5
  FFF6F08A  6105              cmp     #0, r5
  FFF6F08C  2058              beq.b   loc_FFF6F0E4  ; XREF OUT: 0xFFF6F0E4:loc_FFF6F0E4
  FFF6F08E  DC62              mov.w   [r6], r2
  FFF6F090  FB12E8270000      mov.l   #byte_27E8, r1  ; XREF OUT: 0x000027E8:byte_27E8
  FFF6F096  6C63              shll    #6, r3
  FFF6F098  6352              mul     #5, r2
  FFF6F09A  4B31              add     r3, r1
  FFF6F09C  5964B8            movu.b  0B8h[r6], r4
  FFF6F09F  5963B7            movu.b  0B7h[r6], r3
  FFF6F0A2  DF22              mov.w   r2, r2
  FFF6F0A4  05C8FAFF          bsr.a   sub_FFF6EB6C  ; XREF OUT: 0xFFF6EB6C:sub_FFF6EB6C
  FFF6F0A8  6101              cmp     #0, r1
  FFF6F0AA  213A              bne.b   loc_FFF6F0E4  ; XREF OUT: 0xFFF6F0E4:loc_FFF6F0E4
  FFF6F0AC  FBF294270100      mov.l   #byte_12794, r15  ; XREF OUT: 0x00012794:byte_12794
  FFF6F0B2  58F5              movu.b  [r15], r5
  FFF6F0B4  6215              add     #1, r5
  FFF6F0B6  C3F5              mov.b   r5, [r15]
  FFF6F0B8  5B55              movu.b  r5, r5
  FFF6F0BA  61A5              cmp     #0Ah, r5
  FFF6F0BC  2305              bltu.b  loc_FFF6F0C1  ; XREF OUT: 0xFFF6F0C1:loc_FFF6F0C1
  FFF6F0BE  F8F400            mov.b   #0, [r15]
loc_FFF6F0C1:
  ; XREF IN: 0xFFF6F0BC(Code_Near_Jump)
  FFF6F0C1  FB328E270100      mov.l   #byte_1278E, r3  ; XREF OUT: 0x0001278E:byte_1278E
  FFF6F0C7  5835              movu.b  [r3], r5
  FFF6F0C9  6125              cmp     #2, r5
  FFF6F0CB  2119              bne.b   loc_FFF6F0E4  ; XREF OUT: 0xFFF6F0E4:loc_FFF6F0E4
  FFF6F0CD  F83403            mov.b   #3, [r3]
  FFF6F0D0  2E14              bra.b   loc_FFF6F0E4  ; XREF OUT: 0xFFF6F0E4:loc_FFF6F0E4
loc_FFF6F0D2:
  ; XREF IN: 0xFFF6F065(Code_Near_Jump), 0xFFF6F071(Code_Near_Jump)
  FFF6F0D2  6605              mov.l   #0, r5
  FFF6F0D4  FB3283270100      mov.l   #byte_12783, r3  ; XREF OUT: 0x00012783:byte_12783
  FFF6F0DA  C335              mov.b   r5, [r3]
  FFF6F0DC  FB328E270100      mov.l   #byte_1278E, r3  ; XREF OUT: 0x0001278E:byte_1278E
  FFF6F0E2  C335              mov.b   r5, [r3]
loc_FFF6F0E4:
  ; XREF IN: 0xFFF6F085(Code_Near_Jump), 0xFFF6F08C(Code_Near_Jump), 0xFFF6F0AA(Code_Near_Jump), 0xFFF6F0CB(Code_Near_Jump), 0xFFF6F0D0(Code_Near_Jump)
  FFF6F0E4  FB6291270100      mov.l   #byte_12791, r6  ; XREF OUT: 0x00012791:byte_12791
  FFF6F0EA  5863              movu.b  [r6], r3
  FFF6F0EC  6103              cmp     #0, r3
  FFF6F0EE  203D              beq.b   loc_FFF6F12B  ; XREF OUT: 0xFFF6F12B:loc_FFF6F12B
  FFF6F0F0  FB4284270100      mov.l   #byte_12784, r4  ; XREF OUT: 0x00012784:byte_12784
  FFF6F0F6  5845              movu.b  [r4], r5
  FFF6F0F8  6105              cmp     #0, r5
  FFF6F0FA  200E              beq.b   loc_FFF6F108  ; XREF OUT: 0xFFF6F108:loc_FFF6F108
  FFF6F0FC  FB4285270100      mov.l   #byte_12785, r4  ; XREF OUT: 0x00012785:byte_12785
  FFF6F102  5845              movu.b  [r4], r5
  FFF6F104  6105              cmp     #0, r5
  FFF6F106  2125              bne.b   loc_FFF6F12B  ; XREF OUT: 0xFFF6F12B:loc_FFF6F12B
loc_FFF6F108:
  ; XREF IN: 0xFFF6F0FA(Code_Near_Jump)
  FFF6F108  FB4293270100      mov.l   #byte_12793, r4  ; XREF OUT: 0x00012793:byte_12793
  FFF6F10E  5844              movu.b  [r4], r4
  FFF6F110  FBF294270100      mov.l   #byte_12794, r15  ; XREF OUT: 0x00012794:byte_12794
  FFF6F116  44F4              cmp     [r15], r4
  FFF6F118  2113              bne.b   loc_FFF6F12B  ; XREF OUT: 0xFFF6F12B:loc_FFF6F12B
  FFF6F11A  6601              mov.l   #0, r1
  FFF6F11C  6123              cmp     #2, r3
  FFF6F11E  1B                bne.s   loc_FFF6F121  ; XREF OUT: 0xFFF6F121:loc_FFF6F121
  FFF6F11F  6611              mov.l   #1, r1
loc_FFF6F121:
  ; XREF IN: 0xFFF6F11E(Code_Near_Jump)
  FFF6F121  0595FAFF          bsr.a   sub_FFF6EBB6  ; XREF OUT: 0xFFF6EBB6:sub_FFF6EBB6
  FFF6F125  6101              cmp     #0, r1
  FFF6F127  1C                bne.s   loc_FFF6F12B  ; XREF OUT: 0xFFF6F12B:loc_FFF6F12B
  FFF6F128  F86400            mov.b   #0, [r6]
loc_FFF6F12B:
  ; XREF IN: 0xFFF6F0EE(Code_Near_Jump), 0xFFF6F106(Code_Near_Jump), 0xFFF6F118(Code_Near_Jump), 0xFFF6F127(Code_Near_Jump)
  FFF6F12B  FB2292270100      mov.l   #byte_12792, r2  ; XREF OUT: 0x00012792:byte_12792
  FFF6F131  5825              movu.b  [r2], r5
  FFF6F133  6105              cmp     #0, r5
  FFF6F135  201A              beq.b   loc_FFF6F14F  ; XREF OUT: 0xFFF6F14F:loc_FFF6F14F
  FFF6F137  FB4293270100      mov.l   #byte_12793, r4  ; XREF OUT: 0x00012793:byte_12793
  FFF6F13D  5844              movu.b  [r4], r4
  FFF6F13F  FBF294270100      mov.l   #byte_12794, r15  ; XREF OUT: 0x00012794:byte_12794
  FFF6F145  44F4              cmp     [r15], r4
  FFF6F147  18                bne.s   loc_FFF6F14F  ; XREF OUT: 0xFFF6F14F:loc_FFF6F14F
  FFF6F148  F82400            mov.b   #0, [r2]
  FFF6F14B  05A5FAFF          bsr.a   sub_FFF6EBF0  ; XREF OUT: 0xFFF6EBF0:sub_FFF6EBF0
loc_FFF6F14F:
  ; XREF IN: 0xFFF6F135(Code_Near_Jump), 0xFFF6F147(Code_Near_Jump)
  FFF6F14F  3F6703            rtsd    #0Ch, r6-r7
