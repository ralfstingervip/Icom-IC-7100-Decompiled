; ============================================================================
; Function: sub_FFF1CD23
; Address:  0xFFF1CD23 - 0xFFF1CF2E (size=523 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1C15C (sub_FFF1C0A5) [Code_Near_Call]
;   <- 0xFFF1CF40 (sub_FFF1CF3E) [Code_Near_Call]
; Callees (40):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF3BE02 (sub_FFF3BE02) [Code_Near_Call]
;   -> 0xFFF16628 (sub_FFF16628) [Code_Near_Call]
;   -> 0xFFF1763A (sub_FFF1763A) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3ACD7 (sub_FFF3ACD7) [Code_Near_Call]
;   -> 0xFFF0EBF4 (sub_FFF0EBF4) [Code_Near_Call]
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Call]
;   -> 0xFFF199C4 (sub_FFF199C4) [Code_Near_Call]
;   -> 0xFFF362DD (sub_FFF362DD) [Code_Near_Call]
;   -> 0xFFF4184B (sub_FFF4184B) [Code_Near_Call]
;   -> 0xFFF18F4B (sub_FFF18F4B) [Code_Near_Call]
;   -> 0xFFF05C1A (sub_FFF05C0F) [Code_Near_Call]
;   -> 0xFFF3D6F5 (sub_FFF3D6F5) [Code_Near_Call]
;   -> 0xFFF06F87 (sub_FFF06F87) [Code_Near_Call]
;   -> 0xFFF19636 (sub_FFF19636) [Code_Near_Call]
;   -> 0xFFF1987A (sub_FFF1987A) [Code_Near_Call]
;   -> 0xFFF35D6D (sub_FFF35D6D) [Code_Near_Call]
;   -> 0xFFF1268F (sub_FFF1268F) [Code_Near_Call]
;   -> 0xFFF19765 (sub_FFF19765) [Code_Near_Call]
;   -> 0xFFF1832D (sub_FFF1832D) [Code_Near_Call]
;   -> 0xFFF363A5 (sub_FFF363A5) [Code_Near_Call]
;   -> 0xFFF190F0 (sub_FFF190F0) [Code_Near_Call]
;   -> 0xFFF193E0 (sub_FFF193E0) [Code_Near_Call]
;   -> 0xFFF196CB (sub_FFF196CB) [Code_Near_Call]
;   -> 0xFFF1366C (sub_FFF1366C) [Code_Near_Call]
;   -> 0xFFF24FE3 (sub_FFF24FE3) [Code_Near_Call]
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
;   -> 0xFFF0C168 (sub_FFF0C168) [Code_Near_Call]
;   -> 0xFFF3DA5F (sub_FFF3DA5F) [Code_Near_Call]
;   -> 0xFFF4075B (sub_FFF4075B) [Code_Near_Call]
;   -> 0xFFF03154 (sub_FFF03154) [Code_Near_Call]
;   -> 0xFFF1CC36 (sub_FFF1CC36) [Code_Near_Call]
;   -> 0xFFF17626 (sub_FFF17626) [Code_Near_Call]
;   -> 0xFFF58296 (sub_FFF58296) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Jump]
; ============================================================================

sub_FFF1CD23:
  ; XREF IN: 0xFFF1C15C(Code_Near_Call), 0xFFF1CF40(Code_Near_Call)
  FFF1CD23  6E69              pushm   r6-r9
  FFF1CD25  FB42F9AA0000      mov.l   #byte_AAF9, r4  ; XREF OUT: 0x0000AAF9:byte_AAF9
  FFF1CD2B  5845              movu.b  [r4], r5
  FFF1CD2D  5B18              movu.b  r1, r8
  FFF1CD2F  FB92E4DA0000      mov.l   #byte_DAE4, r9  ; XREF OUT: 0x0000DAE4:byte_DAE4
  FFF1CD35  6105              cmp     #0, r5
  FFF1CD37  3B8B01            bne.w   loc_FFF1CEC2  ; XREF OUT: 0xFFF1CEC2:loc_FFF1CEC2
  FFF1CD3A  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF1CD40  B0CD              movu.b  3[r4], r5
  FFF1CD42  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1CD48  3CB100            mov.b   #0, 11h[r3]
  FFF1CD4B  6105              cmp     #0, r5
  FFF1CD4D  11                beq.s   loc_FFF1CD56  ; XREF OUT: 0xFFF1CD56:loc_FFF1CD56
  FFF1CD4E  6115              cmp     #1, r5
  FFF1CD50  12                beq.s   loc_FFF1CD5A  ; XREF OUT: 0xFFF1CD5A:loc_FFF1CD5A
  FFF1CD51  6125              cmp     #2, r5
  FFF1CD53  12                beq.s   loc_FFF1CD5D  ; XREF OUT: 0xFFF1CD5D:loc_FFF1CD5D
  FFF1CD54  2E0D              bra.b   loc_FFF1CD61  ; XREF OUT: 0xFFF1CD61:loc_FFF1CD61
loc_FFF1CD56:
  ; XREF IN: 0xFFF1CD4D(Code_Near_Jump)
  FFF1CD56  6606              mov.l   #0, r6
  FFF1CD58  2E0C              bra.b   loc_FFF1CD64  ; XREF OUT: 0xFFF1CD64:loc_FFF1CD64
loc_FFF1CD5A:
  ; XREF IN: 0xFFF1CD50(Code_Near_Jump)
  FFF1CD5A  6666              mov.l   #6, r6
  FFF1CD5C  08                bra.s   loc_FFF1CD64  ; XREF OUT: 0xFFF1CD64:loc_FFF1CD64
loc_FFF1CD5D:
  ; XREF IN: 0xFFF1CD53(Code_Near_Jump)
  FFF1CD5D  754626            mov.l   #26h, r6 ; '&'
  FFF1CD60  0C                bra.s   loc_FFF1CD64  ; XREF OUT: 0xFFF1CD64:loc_FFF1CD64
loc_FFF1CD61:
  ; XREF IN: 0xFFF1CD54(Code_Near_Jump)
  FFF1CD61  754696            mov.l   #-6Ah, r6
loc_FFF1CD64:
  ; XREF IN: 0xFFF1CD58(Code_Near_Jump), 0xFFF1CD5C(Code_Near_Jump), 0xFFF1CD60(Code_Near_Jump)
  FFF1CD64  FB4208370000      mov.l   #byte_3708, r4  ; XREF OUT: 0x00003708:byte_3708
  FFF1CD6A  3D4100            mov.w   #0, 2[r4]
  FFF1CD6D  6108              cmp     #0, r8
  FFF1CD6F  201E              beq.b   loc_FFF1CD8D  ; XREF OUT: 0xFFF1CD8D:loc_FFF1CD8D
  FFF1CD71  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF1CD77  F8440B            mov.b   #0Bh, [r4]
  FFF1CD7A  6602              mov.l   #0, r2
  FFF1CD7C  6651              mov.l   #5, r1
  FFF1CD7E  05618100          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF1CD82  FB525DDA0000      mov.l   #byte_DA5D, r5  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF1CD88  3C5200            mov.b   #0, 2[r5]
  FFF1CD8B  2E4D              bra.b   loc_FFF1CDD8  ; XREF OUT: 0xFFF1CDD8:loc_FFF1CDD8
loc_FFF1CD8D:
  ; XREF IN: 0xFFF1CD6F(Code_Near_Jump)
  FFF1CD8D  05A08100          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
  FFF1CD91  05AA4CFF          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF1CD95  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1CD9B  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF1CDA1  B959              movu.w  0Ah[r5], r1
  FFF1CDA3  F84400            mov.b   #0, [r4]
  FFF1CDA6  055CF001          bsr.a   sub_FFF3BE02  ; XREF OUT: 0xFFF3BE02:sub_FFF3BE02
  FFF1CDAA  6101              cmp     #0, r1
  FFF1CDAC  2024              beq.b   loc_FFF1CDD0  ; XREF OUT: 0xFFF1CDD0:loc_FFF1CDD0
  FFF1CDAE  FB42E8050000      mov.l   #byte_5E8, r4  ; XREF OUT: 0x000005E8:byte_5E8
  FFF1CDB4  B44D              movu.b  11h[r4], r5
  FFF1CDB6  6105              cmp     #0, r5
  FFF1CDB8  17                beq.s   loc_FFF1CDBF  ; XREF OUT: 0xFFF1CDBF:loc_FFF1CDBF
  FFF1CDB9  056F98FF          bsr.a   sub_FFF16628  ; XREF OUT: 0xFFF16628:sub_FFF16628
  FFF1CDBD  2E13              bra.b   loc_FFF1CDD0  ; XREF OUT: 0xFFF1CDD0:loc_FFF1CDD0
loc_FFF1CDBF:
  ; XREF IN: 0xFFF1CDB8(Code_Near_Jump)
  FFF1CDBF  5845              movu.b  [r4], r5
  FFF1CDC1  6155              cmp     #5, r5
  FFF1CDC3  12                beq.s   loc_FFF1CDCD  ; XREF OUT: 0xFFF1CDCD:loc_FFF1CDCD
  FFF1CDC4  6125              cmp     #2, r5
  FFF1CDC6  17                beq.s   loc_FFF1CDCD  ; XREF OUT: 0xFFF1CDCD:loc_FFF1CDCD
  FFF1CDC7  6135              cmp     #3, r5
  FFF1CDC9  14                beq.s   loc_FFF1CDCD  ; XREF OUT: 0xFFF1CDCD:loc_FFF1CDCD
  FFF1CDCA  6145              cmp     #4, r5
  FFF1CDCC  1C                bne.s   loc_FFF1CDD0  ; XREF OUT: 0xFFF1CDD0:loc_FFF1CDD0
loc_FFF1CDCD:
  ; XREF IN: 0xFFF1CDC3(Code_Near_Jump), 0xFFF1CDC6(Code_Near_Jump), 0xFFF1CDC9(Code_Near_Jump)
  FFF1CDCD  F84400            mov.b   #0, [r4]
loc_FFF1CDD0:
  ; XREF IN: 0xFFF1CDAC(Code_Near_Jump), 0xFFF1CDBD(Code_Near_Jump), 0xFFF1CDCC(Code_Near_Jump)
  FFF1CDD0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1CDD6  F054              bset    #4, [r5].b
loc_FFF1CDD8:
  ; XREF IN: 0xFFF1CD8B(Code_Near_Jump)
  FFF1CDD8  6601              mov.l   #0, r1
  FFF1CDDA  0560A8FF          bsr.a   sub_FFF1763A  ; XREF OUT: 0xFFF1763A:sub_FFF1763A
  FFF1CDDE  0518BB04          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF1CDE2  05C772FF          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF1CDE6  6605              mov.l   #0, r5
  FFF1CDE8  FB427ADA0000      mov.l   #byte_DA7A, r4  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF1CDEE  D345              mov.w   r5, [r4]
  FFF1CDF0  FB427CDA0000      mov.l   #byte_DA7C, r4  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF1CDF6  D345              mov.w   r5, [r4]
  FFF1CDF8  05DFDE01          bsr.a   sub_FFF3ACD7  ; XREF OUT: 0xFFF3ACD7:sub_FFF3ACD7
  FFF1CDFC  05F81DFF          bsr.a   sub_FFF0EBF4  ; XREF OUT: 0xFFF0EBF4:sub_FFF0EBF4
  FFF1CE00  050B0C02          bsr.a   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
  FFF1CE04  05C0CBFF          bsr.a   sub_FFF199C4  ; XREF OUT: 0xFFF199C4:sub_FFF199C4
  FFF1CE08  FB72F7AA0000      mov.l   #byte_AAF7, r7  ; XREF OUT: 0x0000AAF7:byte_AAF7
loc_FFF1CE0E:
  ; XREF IN: 0xFFF1CE6B(Code_Near_Jump), 0xFFF1CE76(Code_Near_Jump), 0xFFF1CE7E(Code_Near_Jump), 0xFFF1CE95(Code_Near_Jump)
  FFF1CE0E  05CF9401          bsr.a   sub_FFF362DD  ; XREF OUT: 0xFFF362DD:sub_FFF362DD
  FFF1CE12  05394A02          bsr.a   sub_FFF4184B  ; XREF OUT: 0xFFF4184B:sub_FFF4184B
  FFF1CE16  0535C1FF          bsr.a   sub_FFF18F4B  ; XREF OUT: 0xFFF18F4B:sub_FFF18F4B
  FFF1CE1A  05008EFE          bsr.a   loc_FFF05C1A  ; XREF OUT: 0xFFF05C1A:loc_FFF05C1A
  FFF1CE1E  05D70802          bsr.a   sub_FFF3D6F5  ; XREF OUT: 0xFFF3D6F5:sub_FFF3D6F5
  FFF1CE22  0565A1FE          bsr.a   sub_FFF06F87  ; XREF OUT: 0xFFF06F87:sub_FFF06F87
  FFF1CE26  0510C8FF          bsr.a   sub_FFF19636  ; XREF OUT: 0xFFF19636:sub_FFF19636
  FFF1CE2A  0550CAFF          bsr.a   sub_FFF1987A  ; XREF OUT: 0xFFF1987A:sub_FFF1987A
  FFF1CE2E  053F8F01          bsr.a   sub_FFF35D6D  ; XREF OUT: 0xFFF35D6D:sub_FFF35D6D
  FFF1CE32  055D58FF          bsr.a   sub_FFF1268F  ; XREF OUT: 0xFFF1268F:sub_FFF1268F
  FFF1CE36  052FC9FF          bsr.a   sub_FFF19765  ; XREF OUT: 0xFFF19765:sub_FFF19765
  FFF1CE3A  05F3B4FF          bsr.a   sub_FFF1832D  ; XREF OUT: 0xFFF1832D:sub_FFF1832D
  FFF1CE3E  6601              mov.l   #0, r1
  FFF1CE40  05659501          bsr.a   sub_FFF363A5  ; XREF OUT: 0xFFF363A5:sub_FFF363A5
  FFF1CE44  05ACC2FF          bsr.a   sub_FFF190F0  ; XREF OUT: 0xFFF190F0:sub_FFF190F0
  FFF1CE48  0598C5FF          bsr.a   sub_FFF193E0  ; XREF OUT: 0xFFF193E0:sub_FFF193E0
  FFF1CE4C  057FC8FF          bsr.a   sub_FFF196CB  ; XREF OUT: 0xFFF196CB:sub_FFF196CB
  FFF1CE50  051C68FF          bsr.a   sub_FFF1366C  ; XREF OUT: 0xFFF1366C:sub_FFF1366C
  FFF1CE54  5875              movu.b  [r7], r5
  FFF1CE56  6105              cmp     #0, r5
  FFF1CE58  19                bne.s   loc_FFF1CE61  ; XREF OUT: 0xFFF1CE61:loc_FFF1CE61
  FFF1CE59  058A8100          bsr.a   sub_FFF24FE3  ; XREF OUT: 0xFFF24FE3:sub_FFF24FE3
  FFF1CE5D  059E7800          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
loc_FFF1CE61:
  ; XREF IN: 0xFFF1CE58(Code_Near_Jump)
  FFF1CE61  FB2284DA0000      mov.l   #byte_DA84, r2  ; XREF OUT: 0x0000DA84:byte_DA84
  FFF1CE67  5825              movu.b  [r2], r5
  FFF1CE69  6105              cmp     #0, r5
  FFF1CE6B  21A3              bne.b   loc_FFF1CE0E  ; XREF OUT: 0xFFF1CE0E:loc_FFF1CE0E
  FFF1CE6D  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1CE73  453611            cmp     11h[r3], r6
  FFF1CE76  2A98              bgt.b   loc_FFF1CE0E  ; XREF OUT: 0xFFF1CE0E:loc_FFF1CE0E
  FFF1CE78  05F0F2FE          bsr.a   sub_FFF0C168  ; XREF OUT: 0xFFF0C168:sub_FFF0C168
  FFF1CE7C  6101              cmp     #0, r1
  FFF1CE7E  2190              bne.b   loc_FFF1CE0E  ; XREF OUT: 0xFFF1CE0E:loc_FFF1CE0E
  FFF1CE80  05DF0B02          bsr.a   sub_FFF3DA5F  ; XREF OUT: 0xFFF3DA5F:sub_FFF3DA5F
  FFF1CE84  6101              cmp     #0, r1
  FFF1CE86  2012              beq.b   loc_FFF1CE98  ; XREF OUT: 0xFFF1CE98:loc_FFF1CE98
  FFF1CE88  FB4208370000      mov.l   #byte_3708, r4  ; XREF OUT: 0x00003708:byte_3708
  FFF1CE8E  B84D              movu.w  2[r4], r5
  FFF1CE90  75551E            cmp     #1Eh, r5
  FFF1CE93  2205              bgeu.b  loc_FFF1CE98  ; XREF OUT: 0xFFF1CE98:loc_FFF1CE98
  FFF1CE95  3879FF            bra.w   loc_FFF1CE0E  ; XREF OUT: 0xFFF1CE0E:loc_FFF1CE0E
loc_FFF1CE98:
  ; XREF IN: 0xFFF1CE86(Code_Near_Jump), 0xFFF1CE93(Code_Near_Jump)
  FFF1CE98  5875              movu.b  [r7], r5
  FFF1CE9A  6105              cmp     #0, r5
  FFF1CE9C  211E              bne.b   loc_FFF1CEBA  ; XREF OUT: 0xFFF1CEBA:loc_FFF1CEBA
  FFF1CE9E  FB6280B90000      mov.l   #byte_B980, r6  ; XREF OUT: 0x0000B980:byte_B980
  FFF1CEA4  FB72ABD50000      mov.l   #byte_D5AB, r7  ; XREF OUT: 0x0000D5AB:byte_D5AB
loc_FFF1CEAA:
  ; XREF IN: 0xFFF1CEB0(Code_Near_Jump), 0xFFF1CEB4(Code_Near_Jump), 0xFFF1CEB8(Code_Near_Jump)
  FFF1CEAA  05517800          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1CEAE  F464              btst    #4, [r6].b
  FFF1CEB0  21FA              bne.b   loc_FFF1CEAA  ; XREF OUT: 0xFFF1CEAA:loc_FFF1CEAA
  FFF1CEB2  F470              btst    #0, [r7].b
  FFF1CEB4  21F6              bne.b   loc_FFF1CEAA  ; XREF OUT: 0xFFF1CEAA:loc_FFF1CEAA
  FFF1CEB6  F461              btst    #1, [r6].b
  FFF1CEB8  21F2              bne.b   loc_FFF1CEAA  ; XREF OUT: 0xFFF1CEAA:loc_FFF1CEAA
loc_FFF1CEBA:
  ; XREF IN: 0xFFF1CE9C(Code_Near_Jump)
  FFF1CEBA  05A13802          bsr.a   sub_FFF4075B  ; XREF OUT: 0xFFF4075B:sub_FFF4075B
  FFF1CEBE  059662FE          bsr.a   sub_FFF03154  ; XREF OUT: 0xFFF03154:sub_FFF03154
loc_FFF1CEC2:
  ; XREF IN: 0xFFF1CD37(Code_Near_Jump), 0xFFF1CED2(Code_Near_Jump)
  FFF1CEC2  05588DFE          bsr.a   loc_FFF05C1A  ; XREF OUT: 0xFFF05C1A:loc_FFF05C1A
  FFF1CEC6  05C957FF          bsr.a   sub_FFF1268F  ; XREF OUT: 0xFFF1268F:sub_FFF1268F
  FFF1CECA  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF1CED0  F457              btst    #7, [r5].b
  FFF1CED2  21F0              bne.b   loc_FFF1CEC2  ; XREF OUT: 0xFFF1CEC2:loc_FFF1CEC2
  FFF1CED4  3962FD            bsr.w   sub_FFF1CC36  ; XREF OUT: 0xFFF1CC36:sub_FFF1CC36
  FFF1CED7  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1CEDD  5845              movu.b  [r4], r5
  FFF1CEDF  6105              cmp     #0, r5
  FFF1CEE1  1D                bne.s   loc_FFF1CEE6  ; XREF OUT: 0xFFF1CEE6:loc_FFF1CEE6
  FFF1CEE2  0544A7FF          bsr.a   sub_FFF17626  ; XREF OUT: 0xFFF17626:sub_FFF17626
loc_FFF1CEE6:
  ; XREF IN: 0xFFF1CEE1(Code_Near_Jump)
  FFF1CEE6  6108              cmp     #0, r8
  FFF1CEE8  2013              beq.b   loc_FFF1CEFB  ; XREF OUT: 0xFFF1CEFB:loc_FFF1CEFB
  FFF1CEEA  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
loc_FFF1CEF0:
  ; XREF IN: 0xFFF1CEF5(Code_Near_Jump)
  FFF1CEF0  B0C5              movu.b  2[r4], r5
  FFF1CEF2  755546            cmp     #46h, r5 ; 'F'
  FFF1CEF5  29FB              blt.b   loc_FFF1CEF0  ; XREF OUT: 0xFFF1CEF0:loc_FFF1CEF0
  FFF1CEF7  05368000          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF1CEFB:
  ; XREF IN: 0xFFF1CEE8(Code_Near_Jump)
  FFF1CEFB  059BB303          bsr.a   sub_FFF58296  ; XREF OUT: 0xFFF58296:sub_FFF58296
loc_FFF1CEFF:
  ; XREF IN: 0xFFF1CF26(Code_Near_Jump)
  FFF1CEFF  F59701            btst    #7, 1[r9].b
  FFF1CF02  FCDB52            scgeu.l r5
  FFF1CF05  6115              cmp     #1, r5
  FFF1CF07  201B              beq.b   loc_FFF1CF22  ; XREF OUT: 0xFFF1CF22:loc_FFF1CF22
  FFF1CF09  F490              btst    #0, [r9].b
  FFF1CF0B  FCDB52            scgeu.l r5
  FFF1CF0E  6115              cmp     #1, r5
  FFF1CF10  2012              beq.b   loc_FFF1CF22  ; XREF OUT: 0xFFF1CF22:loc_FFF1CF22
  FFF1CF12  F491              btst    #1, [r9].b
  FFF1CF14  FCDB52            scgeu.l r5
  FFF1CF17  6115              cmp     #1, r5
  FFF1CF19  11                beq.s   loc_FFF1CF22  ; XREF OUT: 0xFFF1CF22:loc_FFF1CF22
  FFF1CF1A  F496              btst    #6, [r9].b
  FFF1CF1C  FCDB52            scgeu.l r5
  FFF1CF1F  6115              cmp     #1, r5
  FFF1CF21  1F                bne.s   loc_FFF1CF28  ; XREF OUT: 0xFFF1CF28:loc_FFF1CF28
loc_FFF1CF22:
  ; XREF IN: 0xFFF1CF07(Code_Near_Jump), 0xFFF1CF10(Code_Near_Jump), 0xFFF1CF19(Code_Near_Jump)
  FFF1CF22  05176202          bsr.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF1CF26  2ED9              bra.b   loc_FFF1CEFF  ; XREF OUT: 0xFFF1CEFF:loc_FFF1CEFF
loc_FFF1CF28:
  ; XREF IN: 0xFFF1CF21(Code_Near_Jump)
  FFF1CF28  6F69              popm    r6-r9
  FFF1CF2A  04F46102          bra.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
