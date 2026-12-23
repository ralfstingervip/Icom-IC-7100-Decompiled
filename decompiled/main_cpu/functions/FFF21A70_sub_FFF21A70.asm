; ============================================================================
; Function: sub_FFF21A70
; Address:  0xFFF21A70 - 0xFFF21BD0 (size=352 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF21A6A (sub_FFF21A61) [Code_Near_Call]
;   <- 0xFFF24382 (sub_FFF2433E) [Code_Near_Jump]
; Callees (40):
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF1EC80 (sub_FFF1EC80) [Code_Near_Call]
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Call]
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3743C (sub_FFF3743C) [Code_Near_Call]
;   -> 0xFFF11097 (sub_FFF11097) [Code_Near_Call]
;   -> 0xFFF3C51B (sub_FFF3C51B) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
;   -> 0xFFF05D70 (sub_FFF05D70) [Code_Near_Call]
;   -> 0xFFF43768 (sub_FFF43768) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF0589B (sub_FFF0589B) [Code_Near_Call]
;   -> 0xFFF34AA5 (sub_FFF34AA5) [Code_Near_Call]
;   -> 0xFFF3BE81 (sub_FFF3BE81) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
;   -> 0xFFF4C9CA (sub_FFF4C9CA) [Code_Near_Call]
;   -> 0xFFF4D633 (sub_FFF4D633) [Code_Near_Call]
;   -> 0xFFF3E8D8 (sub_FFF3E8D8) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF3BE33 (sub_FFF3BE33) [Code_Near_Call]
;   -> 0xFFF68CB4 (sub_FFF68CB4) [Code_Near_Call]
;   -> 0xFFF3C31E (sub_FFF3C31E) [Code_Near_Call]
;   -> 0xFFF1F5D7 (sub_FFF1F5D7) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
;   -> 0xFFF3F28A (sub_FFF3F28A) [Code_Near_Call]
;   -> 0xFFF3F511 (sub_FFF3F511) [Code_Near_Call]
; ============================================================================

sub_FFF21A70:
  ; XREF IN: 0xFFF21A6A(Code_Near_Call), 0xFFF24382(Code_Near_Jump)
  FFF21A70  6E68              pushm   r6-r8
  FFF21A72  FB8233BF0000      mov.l   #byte_BF33, r8  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF21A78  5885              movu.b  [r8], r5
  FFF21A7A  6607              mov.l   #0, r7
  FFF21A7C  6105              cmp     #0, r5
  FFF21A7E  17                beq.s   loc_FFF21A85  ; XREF OUT: 0xFFF21A85:loc_FFF21A85
  FFF21A7F  05A8B002          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF21A83  EF17              mov.l   r1, r7
loc_FFF21A85:
  ; XREF IN: 0xFFF21A7E(Code_Near_Jump)
  FFF21A85  6611              mov.l   #1, r1
  FFF21A87  39F9D1            bsr.w   sub_FFF1EC80  ; XREF OUT: 0xFFF1EC80:sub_FFF1EC80
  FFF21A8A  396E1E            bsr.w   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
  FFF21A8D  39D40B            bsr.w   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF21A90  395A0C            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF21A93  05100902          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF21A97  0539BF01          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
  FFF21A9B  055B6E04          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF21A9F  050A26FF          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF21AA3  6601              mov.l   #0, r1
  FFF21AA5  05975901          bsr.a   sub_FFF3743C  ; XREF OUT: 0xFFF3743C:sub_FFF3743C
  FFF21AA9  6611              mov.l   #1, r1
  FFF21AAB  05ECF5FE          bsr.a   sub_FFF11097  ; XREF OUT: 0xFFF11097:sub_FFF11097
  FFF21AAF  056CAA01          bsr.a   sub_FFF3C51B  ; XREF OUT: 0xFFF3C51B:sub_FFF3C51B
  FFF21AB3  05B3AA01          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF21AB7  05CBAA01          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF21ABB  05EDAA01          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
  FFF21ABF  05B142FE          bsr.a   sub_FFF05D70  ; XREF OUT: 0xFFF05D70:sub_FFF05D70
  FFF21AC3  05A51C02          bsr.a   sub_FFF43768  ; XREF OUT: 0xFFF43768:sub_FFF43768
  FFF21AC7  056E02FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF21ACB  6121              cmp     #2, r1
  FFF21ACD  1D                bne.s   loc_FFF21AD2  ; XREF OUT: 0xFFF21AD2:loc_FFF21AD2
  FFF21ACE  056DFFFE          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF21AD2:
  ; XREF IN: 0xFFF21ACD(Code_Near_Jump)
  FFF21AD2  05C93DFE          bsr.a   sub_FFF0589B  ; XREF OUT: 0xFFF0589B:sub_FFF0589B
  FFF21AD6  05CF2F01          bsr.a   sub_FFF34AA5  ; XREF OUT: 0xFFF34AA5:sub_FFF34AA5
  FFF21ADA  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21AE0  B94D              movu.w  0Ah[r4], r5
  FFF21AE2  755524            cmp     #24h, r5 ; '$'
  FFF21AE5  2B2A              ble.b   loc_FFF21B0F  ; XREF OUT: 0xFFF21B0F:loc_FFF21B0F
  FFF21AE7  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21AED  B959              movu.w  0Ah[r5], r1
  FFF21AEF  0592A301          bsr.a   sub_FFF3BE81  ; XREF OUT: 0xFFF3BE81:sub_FFF3BE81
  FFF21AF3  6111              cmp     #1, r1
  FFF21AF5  1F                bne.s   loc_FFF21AFC  ; XREF OUT: 0xFFF21AFC:loc_FFF21AFC
  FFF21AF6  0579A401          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF21AFA  2E15              bra.b   loc_FFF21B0F  ; XREF OUT: 0xFFF21B0F:loc_FFF21B0F
loc_FFF21AFC:
  ; XREF IN: 0xFFF21AF5(Code_Near_Jump)
  FFF21AFC  6121              cmp     #2, r1
  FFF21AFE  2111              bne.b   loc_FFF21B0F  ; XREF OUT: 0xFFF21B0F:loc_FFF21B0F
  FFF21B00  05DE5801          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF21B04  054AF5FE          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF21B08  754183            mov.l   #-7Dh, r1
  FFF21B0B  05F5A701          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
loc_FFF21B0F:
  ; XREF IN: 0xFFF21AE5(Code_Near_Jump), 0xFFF21AFA(Code_Near_Jump), 0xFFF21AFE(Code_Near_Jump)
  FFF21B0F  5885              movu.b  [r8], r5
  FFF21B11  6105              cmp     #0, r5
  FFF21B13  201E              beq.b   loc_FFF21B31  ; XREF OUT: 0xFFF21B31:loc_FFF21B31
  FFF21B15  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21B1B  F456              btst    #6, [r5].b
  FFF21B1D  2114              bne.b   loc_FFF21B31  ; XREF OUT: 0xFFF21B31:loc_FFF21B31
  FFF21B1F  FB3219D60000      mov.l   #byte_D619, r3  ; XREF OUT: 0x0000D619:byte_D619
  FFF21B25  C337              mov.b   r7, [r3]
  FFF21B27  6601              mov.l   #0, r1
  FFF21B29  05A1AE02          bsr.a   sub_FFF4C9CA  ; XREF OUT: 0xFFF4C9CA:sub_FFF4C9CA
  FFF21B2D  0506BB02          bsr.a   sub_FFF4D633  ; XREF OUT: 0xFFF4D633:sub_FFF4D633
loc_FFF21B31:
  ; XREF IN: 0xFFF21B13(Code_Near_Jump), 0xFFF21B1D(Code_Near_Jump)
  FFF21B31  FB62A8D50000      mov.l   #byte_D5A8, r6  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21B37  FCF86F            bnot    #6, [r6].b
  FFF21B3A  059ECD01          bsr.a   sub_FFF3E8D8  ; XREF OUT: 0xFFF3E8D8:sub_FFF3E8D8
  FFF21B3E  05F6CD01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21B42  05D0CE01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21B46  05E6D101          bsr.a   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF21B4A  F466              btst    #6, [r6].b
  FFF21B4C  2024              beq.b   loc_FFF21B70  ; XREF OUT: 0xFFF21B70:loc_FFF21B70
  FFF21B4E  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21B54  B949              movu.w  0Ah[r4], r1
  FFF21B56  755124            cmp     #24h, r1 ; '$'
  FFF21B59  2B0A              ble.b   loc_FFF21B63  ; XREF OUT: 0xFFF21B63:loc_FFF21B63
  FFF21B5B  05D8A201          bsr.a   sub_FFF3BE33  ; XREF OUT: 0xFFF3BE33:sub_FFF3BE33
  FFF21B5F  6101              cmp     #0, r1
  FFF21B61  2018              beq.b   loc_FFF21B79  ; XREF OUT: 0xFFF21B79:loc_FFF21B79
loc_FFF21B63:
  ; XREF IN: 0xFFF21B59(Code_Near_Jump)
  FFF21B63  05517104          bsr.a   sub_FFF68CB4  ; XREF OUT: 0xFFF68CB4:sub_FFF68CB4
  FFF21B67  6101              cmp     #0, r1
  FFF21B69  2110              bne.b   loc_FFF21B79  ; XREF OUT: 0xFFF21B79:loc_FFF21B79
  FFF21B6B  05B3A701          bsr.a   sub_FFF3C31E  ; XREF OUT: 0xFFF3C31E:sub_FFF3C31E
  FFF21B6F  0A                bra.s   loc_FFF21B79  ; XREF OUT: 0xFFF21B79:loc_FFF21B79
loc_FFF21B70:
  ; XREF IN: 0xFFF21B4C(Code_Near_Jump)
  FFF21B70  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21B76  F456              btst    #6, [r5].b
  FFF21B78  14                beq.s   loc_FFF21B7C  ; XREF OUT: 0xFFF21B7C:loc_FFF21B7C
loc_FFF21B79:
  ; XREF IN: 0xFFF21B61(Code_Near_Jump), 0xFFF21B69(Code_Near_Jump), 0xFFF21B6F(Code_Near_Jump)
  FFF21B79  395EDA            bsr.w   sub_FFF1F5D7  ; XREF OUT: 0xFFF1F5D7:sub_FFF1F5D7
loc_FFF21B7C:
  ; XREF IN: 0xFFF21B78(Code_Near_Jump)
  FFF21B7C  5885              movu.b  [r8], r5
  FFF21B7E  6105              cmp     #0, r5
  FFF21B80  2035              beq.b   loc_FFF21BB5  ; XREF OUT: 0xFFF21BB5:loc_FFF21BB5
  FFF21B82  F466              btst    #6, [r6].b
  FFF21B84  2124              bne.b   loc_FFF21BA8  ; XREF OUT: 0xFFF21BA8:loc_FFF21BA8
  FFF21B86  05A58C03          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF21B8A  6101              cmp     #0, r1
  FFF21B8C  15                beq.s   loc_FFF21B91  ; XREF OUT: 0xFFF21B91:loc_FFF21B91
  FFF21B8D  6611              mov.l   #1, r1
  FFF21B8F  2E1E              bra.b   loc_FFF21BAD  ; XREF OUT: 0xFFF21BAD:loc_FFF21BAD
loc_FFF21B91:
  ; XREF IN: 0xFFF21B8C(Code_Near_Jump)
  FFF21B91  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21B97  F55732            btst    #7, 32h[r5].b
  FFF21B9A  2111              bne.b   loc_FFF21BAB  ; XREF OUT: 0xFFF21BAB:loc_FFF21BAB
  FFF21B9C  FB3219D60000      mov.l   #byte_D619, r3  ; XREF OUT: 0x0000D619:byte_D619
  FFF21BA2  5831              movu.b  [r3], r1
  FFF21BA4  4717              cmp     r1, r7
  FFF21BA6  1F                bne.s   loc_FFF21BAD  ; XREF OUT: 0xFFF21BAD:loc_FFF21BAD
  FFF21BA7  0A                bra.s   loc_FFF21BB1  ; XREF OUT: 0xFFF21BB1:loc_FFF21BB1
loc_FFF21BA8:
  ; XREF IN: 0xFFF21B84(Code_Near_Jump)
  FFF21BA8  6107              cmp     #0, r7
  FFF21BAA  17                beq.s   loc_FFF21BB1  ; XREF OUT: 0xFFF21BB1:loc_FFF21BB1
loc_FFF21BAB:
  ; XREF IN: 0xFFF21B9A(Code_Near_Jump)
  FFF21BAB  6601              mov.l   #0, r1
loc_FFF21BAD:
  ; XREF IN: 0xFFF21B8F(Code_Near_Jump), 0xFFF21BA6(Code_Near_Jump)
  FFF21BAD  057EAF02          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
loc_FFF21BB1:
  ; XREF IN: 0xFFF21BA7(Code_Near_Jump), 0xFFF21BAA(Code_Near_Jump)
  FFF21BB1  0582BA02          bsr.a   sub_FFF4D633  ; XREF OUT: 0xFFF4D633:sub_FFF4D633
loc_FFF21BB5:
  ; XREF IN: 0xFFF21B80(Code_Near_Jump)
  FFF21BB5  6601              mov.l   #0, r1
  FFF21BB7  05D3D601          bsr.a   sub_FFF3F28A  ; XREF OUT: 0xFFF3F28A:sub_FFF3F28A
  FFF21BBB  0556D901          bsr.a   sub_FFF3F511  ; XREF OUT: 0xFFF3F511:sub_FFF3F511
  FFF21BBF  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF21BC5  5845              movu.b  [r4], r5
  FFF21BC7  7635F000          or      #0F0h, r5
  FFF21BCB  C345              mov.b   r5, [r4]
  FFF21BCD  3F6803            rtsd    #0Ch, r6-r8
