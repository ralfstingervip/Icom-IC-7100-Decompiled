; ============================================================================
; Function: sub_FFF3698E
; Address:  0xFFF3698E - 0xFFF36BFD (size=623 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D4D (sub_FFF28C7C) [Code_Near_Call]
; Callees (22):
;   -> 0xFFF1ECF1 (sub_FFF1ECF1) [Code_Near_Call]
;   -> 0xFFF10EC9 (sub_FFF10EC9) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF368DF (sub_FFF368DF) [Code_Near_Call]
;   -> 0xFFF3DBD5 (sub_FFF3DBD5) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF3A8D3 (sub_FFF3A8D3) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF36CB5 (sub_FFF36CB5) [Code_Near_Call]
;   -> 0xFFF407CE (sub_FFF407CE) [Code_Near_Call]
;   -> 0xFFF18C80 (sub_FFF18C80) [Code_Near_Call]
;   -> 0xFFF18C93 (sub_FFF18C93) [Code_Near_Call]
;   -> 0xFFF407DA (sub_FFF407DA) [Code_Near_Call]
;   -> 0xFFF407D6 (sub_FFF407D6) [Code_Near_Call]
;   -> 0xFFF407D2 (sub_FFF407D2) [Code_Near_Call]
;   -> 0xFFF18C84 (sub_FFF18C84) [Code_Near_Call]
;   -> 0xFFF18CA3 (sub_FFF18CA3) [Code_Near_Call]
;   -> 0xFFF368D7 (sub_FFF368D7) [Code_Near_Call]
;   -> 0xFFF448A2 (sub_FFF448A2) [Code_Near_Call]
;   -> 0xFFF36E42 (sub_FFF36E42) [Code_Near_Call]
;   -> 0xFFF36E6F (sub_FFF36E6F) [Code_Near_Call]
;   -> 0xFFF36BFD (sub_FFF36BFD) [Code_Near_Call]
; ============================================================================

sub_FFF3698E:
  ; XREF IN: 0xFFF28D4D(Code_Near_Call)
  FFF3698E  6E6B              pushm   r6-r11
  FFF36990  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36996  594534            movu.b  34h[r4], r5
  FFF36999  FD78C5C000        tst     #0C0h, r5
  FFF3699E  3A5C02            beq.w   loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
  FFF369A1  055083FE          bsr.a   sub_FFF1ECF1  ; XREF OUT: 0xFFF1ECF1:sub_FFF1ECF1
  FFF369A5  6101              cmp     #0, r1
  FFF369A7  3B5302            bne.w   loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
  FFF369AA  051FA5FD          bsr.a   sub_FFF10EC9  ; XREF OUT: 0xFFF10EC9:sub_FFF10EC9
  FFF369AE  6101              cmp     #0, r1
  FFF369B0  3B4A02            bne.w   loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
  FFF369B3  FBA2CFB10000      mov.l   #byte_B1CF, r10  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF369B9  F4A7              btst    #7, [r10].b
  FFF369BB  2012              beq.b   loc_FFF369CD  ; XREF OUT: 0xFFF369CD:loc_FFF369CD
  FFF369BD  F4A6              btst    #6, [r10].b
  FFF369BF  210E              bne.b   loc_FFF369CD  ; XREF OUT: 0xFFF369CD:loc_FFF369CD
  FFF369C1  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF369C7  F456              btst    #6, [r5].b
  FFF369C9  14                beq.s   loc_FFF369CD  ; XREF OUT: 0xFFF369CD:loc_FFF369CD
  FFF369CA  394603            bsr.w   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
loc_FFF369CD:
  ; XREF IN: 0xFFF369BB(Code_Near_Jump), 0xFFF369BF(Code_Near_Jump), 0xFFF369C9(Code_Near_Jump)
  FFF369CD  3912FF            bsr.w   sub_FFF368DF  ; XREF OUT: 0xFFF368DF:sub_FFF368DF
  FFF369D0  6101              cmp     #0, r1
  FFF369D2  2013              beq.b   loc_FFF369E5  ; XREF OUT: 0xFFF369E5:loc_FFF369E5
  FFF369D4  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF369DA  6604              mov.l   #0, r4
  FFF369DC  80D4              mov.b   r4, 2[r5]
  FFF369DE  8154              mov.b   r4, 4[r5]
  FFF369E0  80DC              mov.b   r4, 3[r5]
  FFF369E2  3F6B06            rtsd    #18h, r6-r11
loc_FFF369E5:
  ; XREF IN: 0xFFF369D2(Code_Near_Jump)
  FFF369E5  05F07100          bsr.a   sub_FFF3DBD5  ; XREF OUT: 0xFFF3DBD5:sub_FFF3DBD5
  FFF369E9  6101              cmp     #0, r1
  FFF369EB  3BFC01            bne.w   loc_FFF36BE7  ; XREF OUT: 0xFFF36BE7:loc_FFF36BE7
  FFF369EE  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF369F4  F456              btst    #6, [r5].b
  FFF369F6  3BF101            bne.w   loc_FFF36BE7  ; XREF OUT: 0xFFF36BE7:loc_FFF36BE7
  FFF369F9  0530F1FC          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF369FD  6101              cmp     #0, r1
  FFF369FF  3BE801            bne.w   loc_FFF36BE7  ; XREF OUT: 0xFFF36BE7:loc_FFF36BE7
  FFF36A02  05D13E00          bsr.a   sub_FFF3A8D3  ; XREF OUT: 0xFFF3A8D3:sub_FFF3A8D3
  FFF36A06  6101              cmp     #0, r1
  FFF36A08  3BDF01            bne.w   loc_FFF36BE7  ; XREF OUT: 0xFFF36BE7:loc_FFF36BE7
  FFF36A0B  6611              mov.l   #1, r1
  FFF36A0D  051DCE00          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF36A11  6101              cmp     #0, r1
  FFF36A13  3BD401            bne.w   loc_FFF36BE7  ; XREF OUT: 0xFFF36BE7:loc_FFF36BE7
  FFF36A16  F4A7              btst    #7, [r10].b
  FFF36A18  2115              bne.b   loc_FFF36A2D  ; XREF OUT: 0xFFF36A2D:loc_FFF36A2D
  FFF36A1A  FB426FDA0000      mov.l   #byte_DA6F, r4  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF36A20  B0C5              movu.b  2[r4], r5
  FFF36A22  755532            cmp     #32h, r5 ; '2'
  FFF36A25  2305              bltu.b  loc_FFF36A2A  ; XREF OUT: 0xFFF36A2A:loc_FFF36A2A
  FFF36A27  38BB01            bra.w   loc_FFF36BE2  ; XREF OUT: 0xFFF36BE2:loc_FFF36BE2
loc_FFF36A2A:
  ; XREF IN: 0xFFF36A25(Code_Near_Jump)
  FFF36A2A  38D001            bra.w   loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
loc_FFF36A2D:
  ; XREF IN: 0xFFF36A18(Code_Near_Jump)
  FFF36A2D  F4A6              btst    #6, [r10].b
  FFF36A2F  3B5001            bne.w   loc_FFF36B7F  ; XREF OUT: 0xFFF36B7F:loc_FFF36B7F
  FFF36A32  6609              mov.l   #0, r9
  FFF36A34  F4A5              btst    #5, [r10].b
  FFF36A36  2172              bne.b   loc_FFF36AA8  ; XREF OUT: 0xFFF36AA8:loc_FFF36AA8
  FFF36A38  FB4224DA0000      mov.l   #byte_DA24, r4  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF36A3E  B0C5              movu.b  2[r4], r5
  FFF36A40  755519            cmp     #19h, r5
  FFF36A43  2205              bgeu.b  loc_FFF36A48  ; XREF OUT: 0xFFF36A48:loc_FFF36A48
  FFF36A45  381501            bra.w   loc_FFF36B5A  ; XREF OUT: 0xFFF36B5A:loc_FFF36B5A
loc_FFF36A48:
  ; XREF IN: 0xFFF36A43(Code_Near_Jump)
  FFF36A48  396D02            bsr.w   sub_FFF36CB5  ; XREF OUT: 0xFFF36CB5:sub_FFF36CB5
  FFF36A4B  6101              cmp     #0, r1
  FFF36A4D  2056              beq.b   loc_FFF36AA3  ; XREF OUT: 0xFFF36AA3:loc_FFF36AA3
  FFF36A4F  057F9D00          bsr.a   sub_FFF407CE  ; XREF OUT: 0xFFF407CE:sub_FFF407CE
  FFF36A53  EF16              mov.l   r1, r6
  FFF36A55  052B22FE          bsr.a   sub_FFF18C80  ; XREF OUT: 0xFFF18C80:sub_FFF18C80
  FFF36A59  EF18              mov.l   r1, r8
  FFF36A5B  053822FE          bsr.a   sub_FFF18C93  ; XREF OUT: 0xFFF18C93:sub_FFF18C93
  FFF36A5F  EF17              mov.l   r1, r7
  FFF36A61  6106              cmp     #0, r6
  FFF36A63  210C              bne.b   loc_FFF36A6F  ; XREF OUT: 0xFFF36A6F:loc_FFF36A6F
  FFF36A65  6108              cmp     #0, r8
  FFF36A67  18                bne.s   loc_FFF36A6F  ; XREF OUT: 0xFFF36A6F:loc_FFF36A6F
  FFF36A68  6107              cmp     #0, r7
  FFF36A6A  1D                bne.s   loc_FFF36A6F  ; XREF OUT: 0xFFF36A6F:loc_FFF36A6F
  FFF36A6B  6619              mov.l   #1, r9
  FFF36A6D  2E23              bra.b   loc_FFF36A90  ; XREF OUT: 0xFFF36A90:loc_FFF36A90
loc_FFF36A6F:
  ; XREF IN: 0xFFF36A63(Code_Near_Jump), 0xFFF36A67(Code_Near_Jump), 0xFFF36A6A(Code_Near_Jump)
  FFF36A6F  FB525DDA0000      mov.l   #byte_DA5D, r5  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF36A75  F0A5              bset    #5, [r10].b
  FFF36A77  3C5100            mov.b   #0, 1[r5]
  FFF36A7A  6116              cmp     #1, r6
  FFF36A7C  1D                bne.s   loc_FFF36A81  ; XREF OUT: 0xFFF36A81:loc_FFF36A81
  FFF36A7D  055D9D00          bsr.a   sub_FFF407DA  ; XREF OUT: 0xFFF407DA:sub_FFF407DA
loc_FFF36A81:
  ; XREF IN: 0xFFF36A7C(Code_Near_Jump)
  FFF36A81  FBB2A4070000      mov.l   #byte_7A4, r11  ; XREF OUT: 0x000007A4:byte_7A4
  FFF36A87  C7B601            mov.b   r6, 1[r11]
  FFF36A8A  C7B802            mov.b   r8, 2[r11]
  FFF36A8D  C7B703            mov.b   r7, 3[r11]
loc_FFF36A90:
  ; XREF IN: 0xFFF36A6D(Code_Near_Jump)
  FFF36A90  FB521FD90000      mov.l   #byte_D91F, r5  ; XREF OUT: 0x0000D91F:byte_D91F
  FFF36A96  F05F              bclr    #7, [r5].b
  FFF36A98  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF36A9E  F056              bset    #6, [r5].b
  FFF36AA0  38BA00            bra.w   loc_FFF36B5A  ; XREF OUT: 0xFFF36B5A:loc_FFF36B5A
loc_FFF36AA3:
  ; XREF IN: 0xFFF36A4D(Code_Near_Jump)
  FFF36AA3  6625              mov.l   #2, r5
  FFF36AA5  38D300            bra.w   loc_FFF36B78  ; XREF OUT: 0xFFF36B78:loc_FFF36B78
loc_FFF36AA8:
  ; XREF IN: 0xFFF36A36(Code_Near_Jump)
  FFF36AA8  05269D00          bsr.a   sub_FFF407CE  ; XREF OUT: 0xFFF407CE:sub_FFF407CE
  FFF36AAC  EF16              mov.l   r1, r6
  FFF36AAE  05D221FE          bsr.a   sub_FFF18C80  ; XREF OUT: 0xFFF18C80:sub_FFF18C80
  FFF36AB2  EF17              mov.l   r1, r7
  FFF36AB4  05DF21FE          bsr.a   sub_FFF18C93  ; XREF OUT: 0xFFF18C93:sub_FFF18C93
  FFF36AB8  EF18              mov.l   r1, r8
  FFF36ABA  39FB01            bsr.w   sub_FFF36CB5  ; XREF OUT: 0xFFF36CB5:sub_FFF36CB5
  FFF36ABD  FBB2A4070000      mov.l   #byte_7A4, r11  ; XREF OUT: 0x000007A4:byte_7A4
  FFF36AC3  59B501            movu.b  1[r11], r5
  FFF36AC6  6115              cmp     #1, r5
  FFF36AC8  2110              bne.b   loc_FFF36AD8  ; XREF OUT: 0xFFF36AD8:loc_FFF36AD8
  FFF36ACA  6116              cmp     #1, r6
  FFF36ACC  212B              bne.b   loc_FFF36AF7  ; XREF OUT: 0xFFF36AF7:loc_FFF36AF7
  FFF36ACE  05089D00          bsr.a   sub_FFF407D6  ; XREF OUT: 0xFFF407D6:sub_FFF407D6
  FFF36AD2  6181              cmp     #8, r1
  FFF36AD4  2819              bge.b   loc_FFF36AED  ; XREF OUT: 0xFFF36AED:loc_FFF36AED
  FFF36AD6  2E25              bra.b   loc_FFF36AFB  ; XREF OUT: 0xFFF36AFB:loc_FFF36AFB
loc_FFF36AD8:
  ; XREF IN: 0xFFF36AC8(Code_Near_Jump)
  FFF36AD8  6125              cmp     #2, r5
  FFF36ADA  2121              bne.b   loc_FFF36AFB  ; XREF OUT: 0xFFF36AFB:loc_FFF36AFB
  FFF36ADC  6126              cmp     #2, r6
  FFF36ADE  2119              bne.b   loc_FFF36AF7  ; XREF OUT: 0xFFF36AF7:loc_FFF36AF7
  FFF36AE0  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF36AE6  B04D              movu.b  1[r4], r5
  FFF36AE8  755522            cmp     #22h, r5 ; '"'
  FFF36AEB  2310              bltu.b  loc_FFF36AFB  ; XREF OUT: 0xFFF36AFB:loc_FFF36AFB
loc_FFF36AED:
  ; XREF IN: 0xFFF36AD4(Code_Near_Jump)
  FFF36AED  05E59C00          bsr.a   sub_FFF407D2  ; XREF OUT: 0xFFF407D2:sub_FFF407D2
  FFF36AF1  6101              cmp     #0, r1
  FFF36AF3  1C                bne.s   loc_FFF36AF7  ; XREF OUT: 0xFFF36AF7:loc_FFF36AF7
  FFF36AF4  6629              mov.l   #2, r9
  FFF36AF6  0D                bra.s   loc_FFF36AFB  ; XREF OUT: 0xFFF36AFB:loc_FFF36AFB
loc_FFF36AF7:
  ; XREF IN: 0xFFF36ACC(Code_Near_Jump), 0xFFF36ADE(Code_Near_Jump), 0xFFF36AF3(Code_Near_Jump)
  FFF36AF7  F9B40100          mov.b   #0, 1[r11]
loc_FFF36AFB:
  ; XREF IN: 0xFFF36AD6(Code_Near_Jump), 0xFFF36ADA(Code_Near_Jump), 0xFFF36AEB(Code_Near_Jump), 0xFFF36AF6(Code_Near_Jump)
  FFF36AFB  59B502            movu.b  2[r11], r5
  FFF36AFE  6105              cmp     #0, r5
  FFF36B00  2021              beq.b   loc_FFF36B21  ; XREF OUT: 0xFFF36B21:loc_FFF36B21
  FFF36B02  6107              cmp     #0, r7
  FFF36B04  2019              beq.b   loc_FFF36B1D  ; XREF OUT: 0xFFF36B1D:loc_FFF36B1D
  FFF36B06  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF36B0C  B04D              movu.b  1[r4], r5
  FFF36B0E  755564            cmp     #64h, r5 ; 'd'
  FFF36B11  2310              bltu.b  loc_FFF36B21  ; XREF OUT: 0xFFF36B21:loc_FFF36B21
  FFF36B13  057121FE          bsr.a   sub_FFF18C84  ; XREF OUT: 0xFFF18C84:sub_FFF18C84
  FFF36B17  6101              cmp     #0, r1
  FFF36B19  1C                bne.s   loc_FFF36B1D  ; XREF OUT: 0xFFF36B1D:loc_FFF36B1D
  FFF36B1A  6629              mov.l   #2, r9
  FFF36B1C  0D                bra.s   loc_FFF36B21  ; XREF OUT: 0xFFF36B21:loc_FFF36B21
loc_FFF36B1D:
  ; XREF IN: 0xFFF36B04(Code_Near_Jump), 0xFFF36B19(Code_Near_Jump)
  FFF36B1D  F9B40200          mov.b   #0, 2[r11]
loc_FFF36B21:
  ; XREF IN: 0xFFF36B00(Code_Near_Jump), 0xFFF36B11(Code_Near_Jump), 0xFFF36B1C(Code_Near_Jump)
  FFF36B21  59B503            movu.b  3[r11], r5
  FFF36B24  6105              cmp     #0, r5
  FFF36B26  2021              beq.b   loc_FFF36B47  ; XREF OUT: 0xFFF36B47:loc_FFF36B47
  FFF36B28  6108              cmp     #0, r8
  FFF36B2A  2019              beq.b   loc_FFF36B43  ; XREF OUT: 0xFFF36B43:loc_FFF36B43
  FFF36B2C  FB425DDA0000      mov.l   #byte_DA5D, r4  ; XREF OUT: 0x0000DA5D:byte_DA5D
  FFF36B32  B04D              movu.b  1[r4], r5
  FFF36B34  755564            cmp     #64h, r5 ; 'd'
  FFF36B37  2310              bltu.b  loc_FFF36B47  ; XREF OUT: 0xFFF36B47:loc_FFF36B47
  FFF36B39  056A21FE          bsr.a   sub_FFF18CA3  ; XREF OUT: 0xFFF18CA3:sub_FFF18CA3
  FFF36B3D  6101              cmp     #0, r1
  FFF36B3F  1C                bne.s   loc_FFF36B43  ; XREF OUT: 0xFFF36B43:loc_FFF36B43
  FFF36B40  6629              mov.l   #2, r9
  FFF36B42  0D                bra.s   loc_FFF36B47  ; XREF OUT: 0xFFF36B47:loc_FFF36B47
loc_FFF36B43:
  ; XREF IN: 0xFFF36B2A(Code_Near_Jump), 0xFFF36B3F(Code_Near_Jump)
  FFF36B43  F9B40300          mov.b   #0, 3[r11]
loc_FFF36B47:
  ; XREF IN: 0xFFF36B26(Code_Near_Jump), 0xFFF36B37(Code_Near_Jump), 0xFFF36B42(Code_Near_Jump)
  FFF36B47  59B501            movu.b  1[r11], r5
  FFF36B4A  6105              cmp     #0, r5
  FFF36B4C  210E              bne.b   loc_FFF36B5A  ; XREF OUT: 0xFFF36B5A:loc_FFF36B5A
  FFF36B4E  59B502            movu.b  2[r11], r5
  FFF36B51  6105              cmp     #0, r5
  FFF36B53  1F                bne.s   loc_FFF36B5A  ; XREF OUT: 0xFFF36B5A:loc_FFF36B5A
  FFF36B54  59B503            movu.b  3[r11], r5
  FFF36B57  6105              cmp     #0, r5
  FFF36B59  17                beq.s   loc_FFF36B60  ; XREF OUT: 0xFFF36B60:loc_FFF36B60
loc_FFF36B5A:
  ; XREF IN: 0xFFF36A45(Code_Near_Jump), 0xFFF36AA0(Code_Near_Jump), 0xFFF36B4C(Code_Near_Jump), 0xFFF36B53(Code_Near_Jump)
  FFF36B5A  EF95              mov.l   r9, r5
  FFF36B5C  6119              cmp     #1, r9
  FFF36B5E  211A              bne.b   loc_FFF36B78  ; XREF OUT: 0xFFF36B78:loc_FFF36B78
loc_FFF36B60:
  ; XREF IN: 0xFFF36B59(Code_Near_Jump)
  FFF36B60  F0A6              bset    #6, [r10].b
  FFF36B62  3975FD            bsr.w   sub_FFF368D7  ; XREF OUT: 0xFFF368D7:sub_FFF368D7
  FFF36B65  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF36B6B  3C5400            mov.b   #0, 4[r5]
  FFF36B6E  3C5300            mov.b   #0, 3[r5]
  FFF36B71  0531DD00          bsr.a   sub_FFF448A2  ; XREF OUT: 0xFFF448A2:sub_FFF448A2
  FFF36B75  3F6B06            rtsd    #18h, r6-r11
loc_FFF36B78:
  ; XREF IN: 0xFFF36AA5(Code_Near_Jump), 0xFFF36B5E(Code_Near_Jump)
  FFF36B78  6125              cmp     #2, r5
  FFF36B7A  2068              beq.b   loc_FFF36BE2  ; XREF OUT: 0xFFF36BE2:loc_FFF36BE2
  FFF36B7C  387E00            bra.w   loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
loc_FFF36B7F:
  ; XREF IN: 0xFFF36A2F(Code_Near_Jump)
  FFF36B7F  393601            bsr.w   sub_FFF36CB5  ; XREF OUT: 0xFFF36CB5:sub_FFF36CB5
  FFF36B82  39C002            bsr.w   sub_FFF36E42  ; XREF OUT: 0xFFF36E42:sub_FFF36E42
  FFF36B85  6606              mov.l   #0, r6
  FFF36B87  6101              cmp     #0, r1
  FFF36B89  214B              bne.b   loc_FFF36BD4  ; XREF OUT: 0xFFF36BD4:loc_FFF36BD4
  FFF36B8B  FBB2A4070000      mov.l   #byte_7A4, r11  ; XREF OUT: 0x000007A4:byte_7A4
  FFF36B91  58B5              movu.b  [r11], r5
  FFF36B93  6105              cmp     #0, r5
  FFF36B95  2039              beq.b   loc_FFF36BCE  ; XREF OUT: 0xFFF36BCE:loc_FFF36BCE
  FFF36B97  05379C00          bsr.a   sub_FFF407CE  ; XREF OUT: 0xFFF407CE:sub_FFF407CE
  FFF36B9B  6101              cmp     #0, r1
  FFF36B9D  11                beq.s   loc_FFF36BA6  ; XREF OUT: 0xFFF36BA6:loc_FFF36BA6
  FFF36B9E  05349C00          bsr.a   sub_FFF407D2  ; XREF OUT: 0xFFF407D2:sub_FFF407D2
  FFF36BA2  6101              cmp     #0, r1
  FFF36BA4  202A              beq.b   loc_FFF36BCE  ; XREF OUT: 0xFFF36BCE:loc_FFF36BCE
loc_FFF36BA6:
  ; XREF IN: 0xFFF36B9D(Code_Near_Jump)
  FFF36BA6  05DA20FE          bsr.a   sub_FFF18C80  ; XREF OUT: 0xFFF18C80:sub_FFF18C80
  FFF36BAA  6101              cmp     #0, r1
  FFF36BAC  11                beq.s   loc_FFF36BB5  ; XREF OUT: 0xFFF36BB5:loc_FFF36BB5
  FFF36BAD  05D720FE          bsr.a   sub_FFF18C84  ; XREF OUT: 0xFFF18C84:sub_FFF18C84
  FFF36BB1  6101              cmp     #0, r1
  FFF36BB3  201B              beq.b   loc_FFF36BCE  ; XREF OUT: 0xFFF36BCE:loc_FFF36BCE
loc_FFF36BB5:
  ; XREF IN: 0xFFF36BAC(Code_Near_Jump)
  FFF36BB5  05DE20FE          bsr.a   sub_FFF18C93  ; XREF OUT: 0xFFF18C93:sub_FFF18C93
  FFF36BB9  6101              cmp     #0, r1
  FFF36BBB  11                beq.s   loc_FFF36BC4  ; XREF OUT: 0xFFF36BC4:loc_FFF36BC4
  FFF36BBC  05E720FE          bsr.a   sub_FFF18CA3  ; XREF OUT: 0xFFF18CA3:sub_FFF18CA3
  FFF36BC0  6101              cmp     #0, r1
  FFF36BC2  200C              beq.b   loc_FFF36BCE  ; XREF OUT: 0xFFF36BCE:loc_FFF36BCE
loc_FFF36BC4:
  ; XREF IN: 0xFFF36BBB(Code_Near_Jump)
  FFF36BC4  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF36BCA  3C5300            mov.b   #0, 3[r5]
  FFF36BCD  09                bra.s   loc_FFF36BD6  ; XREF OUT: 0xFFF36BD6:loc_FFF36BD6
loc_FFF36BCE:
  ; XREF IN: 0xFFF36B95(Code_Near_Jump), 0xFFF36BA4(Code_Near_Jump), 0xFFF36BB3(Code_Near_Jump), 0xFFF36BC2(Code_Near_Jump)
  FFF36BCE  39A102            bsr.w   sub_FFF36E6F  ; XREF OUT: 0xFFF36E6F:sub_FFF36E6F
  FFF36BD1  6101              cmp     #0, r1
  FFF36BD3  13                beq.s   loc_FFF36BD6  ; XREF OUT: 0xFFF36BD6:loc_FFF36BD6
loc_FFF36BD4:
  ; XREF IN: 0xFFF36B89(Code_Near_Jump)
  FFF36BD4  6616              mov.l   #1, r6
loc_FFF36BD6:
  ; XREF IN: 0xFFF36BCD(Code_Near_Jump), 0xFFF36BD3(Code_Near_Jump)
  FFF36BD6  6106              cmp     #0, r6
  FFF36BD8  2022              beq.b   loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
  FFF36BDA  05FB6F00          bsr.a   sub_FFF3DBD5  ; XREF OUT: 0xFFF3DBD5:sub_FFF3DBD5
  FFF36BDE  6101              cmp     #0, r1
  FFF36BE0  211A              bne.b   loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
loc_FFF36BE2:
  ; XREF IN: 0xFFF36A27(Code_Near_Jump), 0xFFF36B7A(Code_Near_Jump)
  FFF36BE2  391B00            bsr.w   sub_FFF36BFD  ; XREF OUT: 0xFFF36BFD:sub_FFF36BFD
  FFF36BE5  2E15              bra.b   loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
loc_FFF36BE7:
  ; XREF IN: 0xFFF369EB(Code_Near_Jump), 0xFFF369F6(Code_Near_Jump), 0xFFF369FF(Code_Near_Jump), 0xFFF36A08(Code_Near_Jump), 0xFFF36A13(Code_Near_Jump)
  FFF36BE7  FB426FDA0000      mov.l   #byte_DA6F, r4  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF36BED  B0C5              movu.b  2[r4], r5
  FFF36BEF  755532            cmp     #32h, r5 ; '2'
  FFF36BF2  2308              bltu.b  loc_FFF36BFA  ; XREF OUT: 0xFFF36BFA:loc_FFF36BFA
  FFF36BF4  3C4232            mov.b   #32h, 2[r4] ; '2'
  FFF36BF7  3F6B06            rtsd    #18h, r6-r11
loc_FFF36BFA:
  ; XREF IN: 0xFFF3699E(Code_Near_Jump), 0xFFF369A7(Code_Near_Jump), 0xFFF369B0(Code_Near_Jump), 0xFFF36A2A(Code_Near_Jump), 0xFFF36B7C(Code_Near_Jump), 0xFFF36BD8(Code_Near_Jump), 0xFFF36BE0(Code_Near_Jump), 0xFFF36BE5(Code_Near_Jump), ... (+1)
  FFF36BFA  3F6B06            rtsd    #18h, r6-r11
