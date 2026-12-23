; ============================================================================
; Function: sub_FFF6ED05
; Address:  0xFFF6ED05 - 0xFFF6EF1D (size=536 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6EF36 (sub_FFF6EF1D) [Code_Near_Call]
; Callees (19):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF6F152 (sub_FFF6F152) [Code_Near_Call]
;   -> 0xFFF65155 (sub_FFF65155) [Code_Near_Call]
;   -> 0xFFF6631E (sub_FFF6631E) [Code_Near_Call]
;   -> 0xFFF6F470 (sub_FFF6F470) [Code_Near_Call]
;   -> 0xFFF6F2A7 (sub_FFF6F2A7) [Code_Near_Call]
;   -> 0xFFF6F1A8 (sub_FFF6F1A8) [Code_Near_Call]
;   -> 0xFFF6F2B1 (sub_FFF6F2B1) [Code_Near_Call]
;   -> 0xFFF6F46E (sub_FFF6F46E) [Code_Near_Call]
;   -> 0xFFF6F1C6 (sub_FFF6F1C6) [Code_Near_Call]
;   -> 0xFFF6F298 (sub_FFF6F298) [Code_Near_Call]
;   -> 0xFFF6F186 (sub_FFF6F186) [Code_Near_Call]
;   -> 0xFFF3509F (sub_FFF3509F) [Code_Near_Call]
;   -> 0xFFF4A606 (sub_FFF4A606) [Code_Near_Call]
;   -> 0xFFF6F2CF (sub_FFF6F2CF) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF6F164 (sub_FFF6F164) [Code_Near_Call]
;   -> 0xFFF44751 (sub_FFF44751) [Code_Near_Call]
; ============================================================================

sub_FFF6ED05:
  ; XREF IN: 0xFFF6EF36(Code_Near_Call)
  FFF6ED05  7EA6              push.l  r6
  FFF6ED07  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6ED0D  5A453A01          movu.b  13Ah[r4], r5
  FFF6ED11  6115              cmp     #1, r5
  FFF6ED13  3BFE01            bne.w   loc_FFF6EF11  ; XREF OUT: 0xFFF6EF11:loc_FFF6EF11
  FFF6ED16  051EFCFC          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF6ED1A  05F8FCFC          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF6ED1E  FB4285270100      mov.l   #byte_12785, r4  ; XREF OUT: 0x00012785:byte_12785
  FFF6ED24  5845              movu.b  [r4], r5
  FFF6ED26  6105              cmp     #0, r5
  FFF6ED28  211A              bne.b   loc_FFF6ED42  ; XREF OUT: 0xFFF6ED42:loc_FFF6ED42
  FFF6ED2A  F84401            mov.b   #1, [r4]
  FFF6ED2D  6605              mov.l   #0, r5
  FFF6ED2F  FB6284270100      mov.l   #byte_12784, r6  ; XREF OUT: 0x00012784:byte_12784
  FFF6ED35  FB4286270100      mov.l   #byte_12786, r4  ; XREF OUT: 0x00012786:byte_12786
  FFF6ED3B  C365              mov.b   r5, [r6]
  FFF6ED3D  C345              mov.b   r5, [r4]
  FFF6ED3F  391304            bsr.w   sub_FFF6F152  ; XREF OUT: 0xFFF6F152:sub_FFF6F152
loc_FFF6ED42:
  ; XREF IN: 0xFFF6ED28(Code_Near_Jump)
  FFF6ED42  051364FF          bsr.a   sub_FFF65155  ; XREF OUT: 0xFFF65155:sub_FFF65155
  FFF6ED46  6101              cmp     #0, r1
  FFF6ED48  2054              beq.b   loc_FFF6ED9C  ; XREF OUT: 0xFFF6ED9C:loc_FFF6ED9C
  FFF6ED4A  05D475FF          bsr.a   sub_FFF6631E  ; XREF OUT: 0xFFF6631E:sub_FFF6631E
  FFF6ED4E  6101              cmp     #0, r1
  FFF6ED50  210E              bne.b   loc_FFF6ED5E  ; XREF OUT: 0xFFF6ED5E:loc_FFF6ED5E
  FFF6ED52  FB42EA360000      mov.l   #byte_36EA, r4  ; XREF OUT: 0x000036EA:byte_36EA
  FFF6ED58  B8CD              movu.w  6[r4], r5
  FFF6ED5A  6105              cmp     #0, r5
  FFF6ED5C  2040              beq.b   loc_FFF6ED9C  ; XREF OUT: 0xFFF6ED9C:loc_FFF6ED9C
loc_FFF6ED5E:
  ; XREF IN: 0xFFF6ED50(Code_Near_Jump)
  FFF6ED5E  FB6284270100      mov.l   #byte_12784, r6  ; XREF OUT: 0x00012784:byte_12784
  FFF6ED64  5865              movu.b  [r6], r5
  FFF6ED66  6115              cmp     #1, r5
  FFF6ED68  2034              beq.b   loc_FFF6ED9C  ; XREF OUT: 0xFFF6ED9C:loc_FFF6ED9C
  FFF6ED6A  FB4286270100      mov.l   #byte_12786, r4  ; XREF OUT: 0x00012786:byte_12786
  FFF6ED70  5845              movu.b  [r4], r5
  FFF6ED72  6105              cmp     #0, r5
  FFF6ED74  14                beq.s   loc_FFF6ED78  ; XREF OUT: 0xFFF6ED78:loc_FFF6ED78
  FFF6ED75  39FB06            bsr.w   sub_FFF6F470  ; XREF OUT: 0xFFF6F470:sub_FFF6F470
loc_FFF6ED78:
  ; XREF IN: 0xFFF6ED74(Code_Near_Jump)
  FFF6ED78  39DA03            bsr.w   sub_FFF6F152  ; XREF OUT: 0xFFF6F152:sub_FFF6F152
  FFF6ED7B  392C05            bsr.w   sub_FFF6F2A7  ; XREF OUT: 0xFFF6F2A7:sub_FFF6F2A7
  FFF6ED7E  392A04            bsr.w   sub_FFF6F1A8  ; XREF OUT: 0xFFF6F1A8:sub_FFF6F1A8
  FFF6ED81  393005            bsr.w   sub_FFF6F2B1  ; XREF OUT: 0xFFF6F2B1:sub_FFF6F2B1
  FFF6ED84  39EA06            bsr.w   sub_FFF6F46E  ; XREF OUT: 0xFFF6F46E:sub_FFF6F46E
  FFF6ED87  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6ED8D  F86401            mov.b   #1, [r6]
  FFF6ED90  3C5B00            mov.b   #0, 0Bh[r5]
  FFF6ED93  FB5208370000      mov.l   #byte_3708, r5  ; XREF OUT: 0x00003708:byte_3708
  FFF6ED99  3D5400            mov.w   #0, 8[r5]
loc_FFF6ED9C:
  ; XREF IN: 0xFFF6ED48(Code_Near_Jump), 0xFFF6ED5C(Code_Near_Jump), 0xFFF6ED68(Code_Near_Jump)
  FFF6ED9C  FB6284270100      mov.l   #byte_12784, r6  ; XREF OUT: 0x00012784:byte_12784
  FFF6EDA2  5865              movu.b  [r6], r5
  FFF6EDA4  6115              cmp     #1, r5
  FFF6EDA6  2017              beq.b   loc_FFF6EDBD  ; XREF OUT: 0xFFF6EDBD:loc_FFF6EDBD
  FFF6EDA8  6125              cmp     #2, r5
  FFF6EDAA  2045              beq.b   loc_FFF6EDEF  ; XREF OUT: 0xFFF6EDEF:loc_FFF6EDEF
  FFF6EDAC  6135              cmp     #3, r5
  FFF6EDAE  207F              beq.b   loc_FFF6EE2D  ; XREF OUT: 0xFFF6EE2D:loc_FFF6EE2D
  FFF6EDB0  6145              cmp     #4, r5
  FFF6EDB2  3AAE00            beq.w   loc_FFF6EE60  ; XREF OUT: 0xFFF6EE60:loc_FFF6EE60
  FFF6EDB5  6155              cmp     #5, r5
  FFF6EDB7  3A1E01            beq.w   loc_FFF6EED5  ; XREF OUT: 0xFFF6EED5:loc_FFF6EED5
  FFF6EDBA  386001            bra.w   loc_FFF6EF1A  ; XREF OUT: 0xFFF6EF1A:loc_FFF6EF1A
loc_FFF6EDBD:
  ; XREF IN: 0xFFF6EDA6(Code_Near_Jump)
  FFF6EDBD  059863FF          bsr.a   sub_FFF65155  ; XREF OUT: 0xFFF65155:sub_FFF65155
  FFF6EDC1  6101              cmp     #0, r1
  FFF6EDC3  3A8E00            beq.w   loc_FFF6EE51  ; XREF OUT: 0xFFF6EE51:loc_FFF6EE51
  FFF6EDC6  055875FF          bsr.a   sub_FFF6631E  ; XREF OUT: 0xFFF6631E:sub_FFF6631E
  FFF6EDCA  6101              cmp     #0, r1
  FFF6EDCC  210E              bne.b   loc_FFF6EDDA  ; XREF OUT: 0xFFF6EDDA:loc_FFF6EDDA
  FFF6EDCE  FB42EA360000      mov.l   #byte_36EA, r4  ; XREF OUT: 0x000036EA:byte_36EA
  FFF6EDD4  B8CD              movu.w  6[r4], r5
  FFF6EDD6  6105              cmp     #0, r5
  FFF6EDD8  2079              beq.b   loc_FFF6EE51  ; XREF OUT: 0xFFF6EE51:loc_FFF6EE51
loc_FFF6EDDA:
  ; XREF IN: 0xFFF6EDCC(Code_Near_Jump)
  FFF6EDDA  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6EDE0  3C5B00            mov.b   #0, 0Bh[r5]
  FFF6EDE3  FB5208370000      mov.l   #byte_3708, r5  ; XREF OUT: 0x00003708:byte_3708
  FFF6EDE9  3D5400            mov.w   #0, 8[r5]
  FFF6EDEC  3F6601            rtsd    #4, r6-r6
loc_FFF6EDEF:
  ; XREF IN: 0xFFF6EDAA(Code_Near_Jump)
  FFF6EDEF  39D703            bsr.w   sub_FFF6F1C6  ; XREF OUT: 0xFFF6F1C6:sub_FFF6F1C6
  FFF6EDF2  6101              cmp     #0, r1
  FFF6EDF4  3B1701            bne.w   loc_FFF6EF0B  ; XREF OUT: 0xFFF6EF0B:loc_FFF6EF0B
  FFF6EDF7  39A104            bsr.w   sub_FFF6F298  ; XREF OUT: 0xFFF6F298:sub_FFF6F298
  FFF6EDFA  6101              cmp     #0, r1
  FFF6EDFC  3B0F01            bne.w   loc_FFF6EF0B  ; XREF OUT: 0xFFF6EF0B:loc_FFF6EF0B
  FFF6EDFF  398703            bsr.w   sub_FFF6F186  ; XREF OUT: 0xFFF6F186:sub_FFF6F186
  FFF6EE02  6101              cmp     #0, r1
  FFF6EE04  3A1601            beq.w   loc_FFF6EF1A  ; XREF OUT: 0xFFF6EF1A:loc_FFF6EF1A
  FFF6EE07  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6EE0D  3C5B00            mov.b   #0, 0Bh[r5]
  FFF6EE10  394203            bsr.w   sub_FFF6F152  ; XREF OUT: 0xFFF6F152:sub_FFF6F152
  FFF6EE13  058C62FC          bsr.a   sub_FFF3509F  ; XREF OUT: 0xFFF3509F:sub_FFF3509F
  FFF6EE17  05EFB7FD          bsr.a   sub_FFF4A606  ; XREF OUT: 0xFFF4A606:sub_FFF4A606
  FFF6EE1B  398C04            bsr.w   sub_FFF6F2A7  ; XREF OUT: 0xFFF6F2A7:sub_FFF6F2A7
  FFF6EE1E  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF6EE24  F86403            mov.b   #3, [r6]
  FFF6EE27  3CD300            mov.b   #0, 13h[r5]
  FFF6EE2A  3F6601            rtsd    #4, r6-r6
loc_FFF6EE2D:
  ; XREF IN: 0xFFF6EDAE(Code_Near_Jump)
  FFF6EE2D  399903            bsr.w   sub_FFF6F1C6  ; XREF OUT: 0xFFF6F1C6:sub_FFF6F1C6
  FFF6EE30  6101              cmp     #0, r1
  FFF6EE32  3BD900            bne.w   loc_FFF6EF0B  ; XREF OUT: 0xFFF6EF0B:loc_FFF6EF0B
  FFF6EE35  395103            bsr.w   sub_FFF6F186  ; XREF OUT: 0xFFF6F186:sub_FFF6F186
  FFF6EE38  6101              cmp     #0, r1
  FFF6EE3A  2017              beq.b   loc_FFF6EE51  ; XREF OUT: 0xFFF6EE51:loc_FFF6EE51
  FFF6EE3C  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF6EE42  B4CD              movu.b  13h[r4], r5
  FFF6EE44  755539            cmp     #39h, r5 ; '9'
  FFF6EE47  2560              bleu.b  loc_FFF6EEA7  ; XREF OUT: 0xFFF6EEA7:loc_FFF6EEA7
  FFF6EE49  398604            bsr.w   sub_FFF6F2CF  ; XREF OUT: 0xFFF6F2CF:sub_FFF6F2CF
  FFF6EE4C  F86404            mov.b   #4, [r6]
  FFF6EE4F  2E58              bra.b   loc_FFF6EEA7  ; XREF OUT: 0xFFF6EEA7:loc_FFF6EEA7
loc_FFF6EE51:
  ; XREF IN: 0xFFF6EDC3(Code_Near_Jump), 0xFFF6EDD8(Code_Near_Jump), 0xFFF6EE3A(Code_Near_Jump)
  FFF6EE51  FB4295270100      mov.l   #byte_12795, r4  ; XREF OUT: 0x00012795:byte_12795
  FFF6EE57  F84400            mov.b   #0, [r4]
  FFF6EE5A  F86402            mov.b   #2, [r6]
  FFF6EE5D  3F6601            rtsd    #4, r6-r6
loc_FFF6EE60:
  ; XREF IN: 0xFFF6EDB2(Code_Near_Jump)
  FFF6EE60  396603            bsr.w   sub_FFF6F1C6  ; XREF OUT: 0xFFF6F1C6:sub_FFF6F1C6
  FFF6EE63  6101              cmp     #0, r1
  FFF6EE65  3BA300            bne.w   loc_FFF6EF08  ; XREF OUT: 0xFFF6EF08:loc_FFF6EF08
  FFF6EE68  391E03            bsr.w   sub_FFF6F186  ; XREF OUT: 0xFFF6F186:sub_FFF6F186
  FFF6EE6B  6101              cmp     #0, r1
  FFF6EE6D  2046              beq.b   loc_FFF6EEB3  ; XREF OUT: 0xFFF6EEB3:loc_FFF6EEB3
  FFF6EE6F  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF6EE75  B151              movu.b  4[r5], r1
  FFF6EE77  64F1              and     #0Fh, r1
  FFF6EE79  0500F6F9          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF6EE7D  6131              cmp     #3, r1
  FFF6EE7F  2A28              bgt.b   loc_FFF6EEA7  ; XREF OUT: 0xFFF6EEA7:loc_FFF6EEA7
  FFF6EE81  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF6EE87  F456              btst    #6, [r5].b
  FFF6EE89  12                beq.s   loc_FFF6EE93  ; XREF OUT: 0xFFF6EE93:loc_FFF6EE93
  FFF6EE8A  FB5208370000      mov.l   #byte_3708, r5  ; XREF OUT: 0x00003708:byte_3708
  FFF6EE90  3D5400            mov.w   #0, 8[r5]
loc_FFF6EE93:
  ; XREF IN: 0xFFF6EE89(Code_Near_Jump)
  FFF6EE93  FB4208370000      mov.l   #byte_3708, r4  ; XREF OUT: 0x00003708:byte_3708
  FFF6EE99  B945              movu.w  8[r4], r5
  FFF6EE9B  76057017          cmp     #1770h, r5
  FFF6EE9F  2308              bltu.b  loc_FFF6EEA7  ; XREF OUT: 0xFFF6EEA7:loc_FFF6EEA7
  FFF6EEA1  39CF05            bsr.w   sub_FFF6F470  ; XREF OUT: 0xFFF6F470:sub_FFF6F470
  FFF6EEA4  39C002            bsr.w   sub_FFF6F164  ; XREF OUT: 0xFFF6F164:sub_FFF6F164
loc_FFF6EEA7:
  ; XREF IN: 0xFFF6EE47(Code_Near_Jump), 0xFFF6EE4F(Code_Near_Jump), 0xFFF6EE7F(Code_Near_Jump), 0xFFF6EE9F(Code_Near_Jump)
  FFF6EEA7  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6EEAD  3C5B00            mov.b   #0, 0Bh[r5]
  FFF6EEB0  3F6601            rtsd    #4, r6-r6
loc_FFF6EEB3:
  ; XREF IN: 0xFFF6EE6D(Code_Near_Jump)
  FFF6EEB3  FB42E0270000      mov.l   #byte_27E0, r4  ; XREF OUT: 0x000027E0:byte_27E0
  FFF6EEB9  B145              movu.b  4[r4], r5
  FFF6EEBB  6185              cmp     #8, r5
  FFF6EEBD  19                bne.s   loc_FFF6EEC6  ; XREF OUT: 0xFFF6EEC6:loc_FFF6EEC6
  FFF6EEBE  059358FD          bsr.a   sub_FFF44751  ; XREF OUT: 0xFFF44751:sub_FFF44751
  FFF6EEC2  6101              cmp     #0, r1
  FFF6EEC4  2056              beq.b   loc_FFF6EF1A  ; XREF OUT: 0xFFF6EF1A:loc_FFF6EF1A
loc_FFF6EEC6:
  ; XREF IN: 0xFFF6EEBD(Code_Near_Jump)
  FFF6EEC6  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6EECC  3C5B00            mov.b   #0, 0Bh[r5]
  FFF6EECF  F86405            mov.b   #5, [r6]
  FFF6EED2  3F6601            rtsd    #4, r6-r6
loc_FFF6EED5:
  ; XREF IN: 0xFFF6EDB7(Code_Near_Jump)
  FFF6EED5  39F102            bsr.w   sub_FFF6F1C6  ; XREF OUT: 0xFFF6F1C6:sub_FFF6F1C6
  FFF6EED8  6101              cmp     #0, r1
  FFF6EEDA  212E              bne.b   loc_FFF6EF08  ; XREF OUT: 0xFFF6EF08:loc_FFF6EF08
  FFF6EEDC  39AA02            bsr.w   sub_FFF6F186  ; XREF OUT: 0xFFF6F186:sub_FFF6F186
  FFF6EEDF  6101              cmp     #0, r1
  FFF6EEE1  2011              beq.b   loc_FFF6EEF2  ; XREF OUT: 0xFFF6EEF2:loc_FFF6EEF2
  FFF6EEE3  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6EEE9  3C5B00            mov.b   #0, 0Bh[r5]
  FFF6EEEC  F86404            mov.b   #4, [r6]
  FFF6EEEF  3F6601            rtsd    #4, r6-r6
loc_FFF6EEF2:
  ; XREF IN: 0xFFF6EEE1(Code_Near_Jump)
  FFF6EEF2  FB4261DA0000      mov.l   #byte_DA61, r4  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6EEF8  B2CD              movu.b  0Bh[r4], r5
  FFF6EEFA  755514            cmp     #14h, r5
  FFF6EEFD  251D              bleu.b  loc_FFF6EF1A  ; XREF OUT: 0xFFF6EF1A:loc_FFF6EF1A
  FFF6EEFF  397105            bsr.w   sub_FFF6F470  ; XREF OUT: 0xFFF6F470:sub_FFF6F470
  FFF6EF02  F86402            mov.b   #2, [r6]
  FFF6EF05  3F6601            rtsd    #4, r6-r6
loc_FFF6EF08:
  ; XREF IN: 0xFFF6EE65(Code_Near_Jump), 0xFFF6EEDA(Code_Near_Jump)
  FFF6EF08  396805            bsr.w   sub_FFF6F470  ; XREF OUT: 0xFFF6F470:sub_FFF6F470
loc_FFF6EF0B:
  ; XREF IN: 0xFFF6EDF4(Code_Near_Jump), 0xFFF6EDFC(Code_Near_Jump), 0xFFF6EE32(Code_Near_Jump)
  FFF6EF0B  395902            bsr.w   sub_FFF6F164  ; XREF OUT: 0xFFF6F164:sub_FFF6F164
  FFF6EF0E  3F6601            rtsd    #4, r6-r6
loc_FFF6EF11:
  ; XREF IN: 0xFFF6ED13(Code_Near_Jump)
  FFF6EF11  FB4285270100      mov.l   #byte_12785, r4  ; XREF OUT: 0x00012785:byte_12785
  FFF6EF17  F84400            mov.b   #0, [r4]
loc_FFF6EF1A:
  ; XREF IN: 0xFFF6EDBA(Code_Near_Jump), 0xFFF6EE04(Code_Near_Jump), 0xFFF6EEC4(Code_Near_Jump), 0xFFF6EEFD(Code_Near_Jump)
  FFF6EF1A  3F6601            rtsd    #4, r6-r6
