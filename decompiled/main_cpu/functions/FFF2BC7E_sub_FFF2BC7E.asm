; ============================================================================
; Function: sub_FFF2BC7E
; Address:  0xFFF2BC7E - 0xFFF2BE00 (size=386 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0BD42 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF2E5FC (sub_FFF38DB3) [Code_Near_Call]
;   <- 0xFFF3BBDC (sub_FFF3BBBE) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4B21E (sub_FFF4B21E) [Code_Near_Call]
;   -> 0xFFF2BEA3 (sub_FFF2BEA3) [Code_Near_Call]
;   -> 0xFFF2CB80 (sub_FFF2CB80) [Code_Near_Call]
;   -> 0xFFF55D37 (sub_FFF55D37) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF2BC7E:
  ; XREF IN: 0xFFF0BD42(Code_Near_Call), 0xFFF2E5FC(Code_Near_Call), 0xFFF3BBDC(Code_Near_Call)
  FFF2BC7E  6E6D              pushm   r6-r13
  FFF2BC80  6040              sub     #4, sp
  FFF2BC82  FB721E340000      mov.l   #byte_341E, r7  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BC88  5B16              movu.b  r1, r6
  FFF2BC8A  5C71              movu.w  [r7], r1
  FFF2BC8C  FB821C1DF8FF      mov.l   #unk_FFF81D1C, r8  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2BC92  FDC515            shll    #5, r1, r5
  FFF2BC95  4B58              add     r5, r8
  FFF2BC97  59851A            movu.b  1Ah[r8], r5
  FFF2BC9A  5B22              movu.b  r2, r2
  FFF2BC9C  6075              sub     #7, r5
  FFF2BC9E  E302              mov.l   r2, 4+var_4[sp]
  FFF2BCA0  61A5              cmp     #0Ah, r5
  FFF2BCA2  2505              bleu.b  loc_FFF2BCA7  ; XREF OUT: 0xFFF2BCA7:loc_FFF2BCA7
  FFF2BCA4  383001            bra.w   loc_FFF2BDD4  ; XREF OUT: 0xFFF2BDD4:loc_FFF2BDD4
loc_FFF2BCA7:
  ; XREF IN: 0xFFF2BCA2(Code_Near_Jump)
  FFF2BCA7  FBE240FBF9FF      mov.l   #unk_FFF9FB40, r14  ; XREF OUT: 0xFFF9FB40:unk_FFF9FB40
  FFF2BCAD  FE55EE            mov.w   [r5, r14], r14
  FFF2BCB0  7F4E              bra.l   r14
  FFF2BCB2  660A              mov.l   #0, r10
  FFF2BCB4  EFAB              mov.l   r10, r11
  FFF2BCB6  7551A8            cmp     #-58h, r1
  FFF2BCB9  200F              beq.b   loc_FFF2BCC8  ; XREF OUT: 0xFFF2BCC8:loc_FFF2BCC8
  FFF2BCBB  7551A9            cmp     #-57h, r1
  FFF2BCBE  12                beq.s   loc_FFF2BCC8  ; XREF OUT: 0xFFF2BCC8:loc_FFF2BCC8
  FFF2BCBF  7551AA            cmp     #-56h, r1
  FFF2BCC2  16                beq.s   loc_FFF2BCC8  ; XREF OUT: 0xFFF2BCC8:loc_FFF2BCC8
  FFF2BCC3  7551AB            cmp     #-55h, r1
  FFF2BCC6  212C              bne.b   loc_FFF2BCF2  ; XREF OUT: 0xFFF2BCF2:loc_FFF2BCF2
loc_FFF2BCC8:
  ; XREF IN: 0xFFF2BCB9(Code_Near_Jump), 0xFFF2BCBE(Code_Near_Jump), 0xFFF2BCC2(Code_Near_Jump)
  FFF2BCC8  FB4252B10000      mov.l   #byte_B152, r4  ; XREF OUT: 0x0000B152:byte_B152
  FFF2BCCE  5845              movu.b  [r4], r5
  FFF2BCD0  FB12ABC30000      mov.l   #byte_C3AB, r1  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF2BCD6  6C15              shll    #1, r5
  FFF2BCD8  4B51              add     r5, r1
  FFF2BCDA  0544F501          bsr.a   sub_FFF4B21E  ; XREF OUT: 0xFFF4B21E:sub_FFF4B21E
  FFF2BCDE  6106              cmp     #0, r6
  FFF2BCE0  2016              beq.b   loc_FFF2BCF6  ; XREF OUT: 0xFFF2BCF6:loc_FFF2BCF6
  FFF2BCE2  FB4252B10000      mov.l   #byte_B152, r4  ; XREF OUT: 0x0000B152:byte_B152
  FFF2BCE8  B04D              movu.b  1[r4], r5
  FFF2BCEA  661B              mov.l   #1, r11
  FFF2BCEC  FDA25A            shar    #2, r5, r10
  FFF2BCEF  6C2A              shll    #2, r10
  FFF2BCF1  0D                bra.s   loc_FFF2BCF6  ; XREF OUT: 0xFFF2BCF6:loc_FFF2BCF6
loc_FFF2BCF2:
  ; XREF IN: 0xFFF2BCC6(Code_Near_Jump)
  FFF2BCF2  EC85              mov.l   [r8], r5
  FFF2BCF4  5851              movu.b  [r5], r1
loc_FFF2BCF6:
  ; XREF IN: 0xFFF2BCE0(Code_Near_Jump), 0xFFF2BCF1(Code_Near_Jump)
  FFF2BCF6  FB228AAF0000      mov.l   #byte_AF8A, r2  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2BCFC  EF24              mov.l   r2, r4
  FFF2BCFE  59870C            movu.b  0Ch[r8], r7
  FFF2BD01  598610            movu.b  10h[r8], r6
  FFF2BD04  754398            mov.l   #-68h, r3
loc_FFF2BD07:
  ; XREF IN: 0xFFF2BD15(Code_Near_Jump)
  FFF2BD07  714501            add     #1, r4, r5
  FFF2BD0A  F84400            mov.b   #0, [r4]
  FFF2BD0D  F859FFFF          mov.w   #-1, [r5]
  FFF2BD11  6234              add     #3, r4
  FFF2BD13  6013              sub     #1, r3
  FFF2BD15  21F2              bne.b   loc_FFF2BD07  ; XREF OUT: 0xFFF2BD07:loc_FFF2BD07
  FFF2BD17  6608              mov.l   #0, r8
  FFF2BD19  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2BD1F  D338              mov.w   r8, [r3]
  FFF2BD21  EF1D              mov.l   r1, r13
  FFF2BD23  712C01            add     #1, r2, r12
  FFF2BD26  2E41              bra.b   loc_FFF2BD67  ; XREF OUT: 0xFFF2BD67:loc_FFF2BD67
loc_FFF2BD28:
  ; XREF IN: 0xFFF2BD73(Code_Near_Jump)
  FFF2BD28  755412            cmp     #12h, r4
  FFF2BD2B  2114              bne.b   loc_FFF2BD3F  ; XREF OUT: 0xFFF2BD3F:loc_FFF2BD3F
  FFF2BD2D  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF2BD33  F55002            btst    #0, 2[r5].b
  FFF2BD36  11                beq.s   loc_FFF2BD3F  ; XREF OUT: 0xFFF2BD3F:loc_FFF2BD3F
  FFF2BD37  F55703            btst    #7, 3[r5].b
  FFF2BD3A  15                beq.s   loc_FFF2BD3F  ; XREF OUT: 0xFFF2BD3F:loc_FFF2BD3F
  FFF2BD3B  6117              cmp     #1, r7
  FFF2BD3D  2028              beq.b   loc_FFF2BD65  ; XREF OUT: 0xFFF2BD65:loc_FFF2BD65
loc_FFF2BD3F:
  ; XREF IN: 0xFFF2BD2B(Code_Near_Jump), 0xFFF2BD36(Code_Near_Jump), 0xFFF2BD3A(Code_Near_Jump)
  FFF2BD3F  755492            cmp     #-6Eh, r4
  FFF2BD42  210C              bne.b   loc_FFF2BD4E  ; XREF OUT: 0xFFF2BD4E:loc_FFF2BD4E
  FFF2BD44  6117              cmp     #1, r7
  FFF2BD46  18                bne.s   loc_FFF2BD4E  ; XREF OUT: 0xFFF2BD4E:loc_FFF2BD4E
  FFF2BD47  395C01            bsr.w   sub_FFF2BEA3  ; XREF OUT: 0xFFF2BEA3:sub_FFF2BEA3
  FFF2BD4A  6101              cmp     #0, r1
  FFF2BD4C  2119              bne.b   loc_FFF2BD65  ; XREF OUT: 0xFFF2BD65:loc_FFF2BD65
loc_FFF2BD4E:
  ; XREF IN: 0xFFF2BD42(Code_Near_Jump), 0xFFF2BD46(Code_Near_Jump)
  FFF2BD4E  5B88              movu.b  r8, r8
  FFF2BD50  EF84              mov.l   r8, r4
  FFF2BD52  6334              mul     #3, r4
  FFF2BD54  4BC4              add     r12, r4
  FFF2BD56  D347              mov.w   r7, [r4]
  FFF2BD58  47D7              cmp     r13, r7
  FFF2BD5A  19                bne.s   loc_FFF2BD63  ; XREF OUT: 0xFFF2BD63:loc_FFF2BD63
  FFF2BD5B  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2BD61  D338              mov.w   r8, [r3]
loc_FFF2BD63:
  ; XREF IN: 0xFFF2BD5A(Code_Near_Jump)
  FFF2BD63  6218              add     #1, r8
loc_FFF2BD65:
  ; XREF IN: 0xFFF2BD3D(Code_Near_Jump), 0xFFF2BD4C(Code_Near_Jump)
  FFF2BD65  6217              add     #1, r7
loc_FFF2BD67:
  ; XREF IN: 0xFFF2BD26(Code_Near_Jump)
  FFF2BD67  FB921E340000      mov.l   #byte_341E, r9  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BD6D  5B77              movu.b  r7, r7
  FFF2BD6F  5C94              movu.w  [r9], r4
  FFF2BD71  4767              cmp     r6, r7
  FFF2BD73  2BB5              ble.b   loc_FFF2BD28  ; XREF OUT: 0xFFF2BD28:loc_FFF2BD28
  FFF2BD75  EC0F              mov.l   4+var_4[sp], r15
  FFF2BD77  610F              cmp     #0, r15
  FFF2BD79  211D              bne.b   loc_FFF2BD96  ; XREF OUT: 0xFFF2BD96:loc_FFF2BD96
  FFF2BD7B  610B              cmp     #0, r11
  FFF2BD7D  210F              bne.b   loc_FFF2BD8C  ; XREF OUT: 0xFFF2BD8C:loc_FFF2BD8C
  FFF2BD7F  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2BD85  5C34              movu.w  [r3], r4
  FFF2BD87  FDA24A            shar    #2, r4, r10
  FFF2BD8A  6C2A              shll    #2, r10
loc_FFF2BD8C:
  ; XREF IN: 0xFFF2BD7D(Code_Near_Jump)
  FFF2BD8C  5BAA              movu.b  r10, r10
  FFF2BD8E  FB3222340000      mov.l   #byte_3422, r3  ; XREF OUT: 0x00003422:byte_3422
  FFF2BD94  D33A              mov.w   r10, [r3]
loc_FFF2BD96:
  ; XREF IN: 0xFFF2BD79(Code_Near_Jump)
  FFF2BD96  6018              sub     #1, r8
  FFF2BD98  5B85              movu.b  r8, r5
  FFF2BD9A  FB4224340000      mov.l   #byte_3424, r4  ; XREF OUT: 0x00003424:byte_3424
  FFF2BDA0  D345              mov.w   r5, [r4]
  FFF2BDA2  715401            add     #1, r5, r4
  FFF2BDA5  FB5226340000      mov.l   #byte_3426, r5  ; XREF OUT: 0x00003426:byte_3426
  FFF2BDAB  D354              mov.w   r4, [r5]
  FFF2BDAD  2E27              bra.b   loc_FFF2BDD4  ; XREF OUT: 0xFFF2BDD4:loc_FFF2BDD4
  FFF2BDAF  6106              cmp     #0, r6
  FFF2BDB1  2123              bne.b   loc_FFF2BDD4  ; XREF OUT: 0xFFF2BDD4:loc_FFF2BDD4
  FFF2BDB3  6102              cmp     #0, r2
  FFF2BDB5  211F              bne.b   loc_FFF2BDD4  ; XREF OUT: 0xFFF2BDD4:loc_FFF2BDD4
  FFF2BDB7  6605              mov.l   #0, r5
  FFF2BDB9  FB3220340000      mov.l   #byte_3420, r3  ; XREF OUT: 0x00003420:byte_3420
  FFF2BDBF  D335              mov.w   r5, [r3]
  FFF2BDC1  FB3222340000      mov.l   #byte_3422, r3  ; XREF OUT: 0x00003422:byte_3422
  FFF2BDC7  D335              mov.w   r5, [r3]
  FFF2BDC9  75517B            cmp     #7Bh, r1 ; '{'
  FFF2BDCC  15                beq.s   loc_FFF2BDD1  ; XREF OUT: 0xFFF2BDD1:loc_FFF2BDD1
  FFF2BDCD  75517E            cmp     #7Eh, r1 ; '~'
  FFF2BDD0  1C                bne.s   loc_FFF2BDD4  ; XREF OUT: 0xFFF2BDD4:loc_FFF2BDD4
loc_FFF2BDD1:
  ; XREF IN: 0xFFF2BDCC(Code_Near_Jump)
  FFF2BDD1  39AF0D            bsr.w   sub_FFF2CB80  ; XREF OUT: 0xFFF2CB80:sub_FFF2CB80
loc_FFF2BDD4:
  ; XREF IN: 0xFFF2BCA4(Code_Near_Jump), 0xFFF2BDAD(Code_Near_Jump), 0xFFF2BDB1(Code_Near_Jump), 0xFFF2BDB5(Code_Near_Jump), 0xFFF2BDD0(Code_Near_Jump)
  FFF2BDD4  FB921E340000      mov.l   #byte_341E, r9  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BDDA  5C95              movu.w  [r9], r5
  FFF2BDDC  7555FF            cmp     #-1, r5
  FFF2BDDF  2110              bne.b   loc_FFF2BDEF  ; XREF OUT: 0xFFF2BDEF:loc_FFF2BDEF
  FFF2BDE1  FB3222340000      mov.l   #byte_3422, r3  ; XREF OUT: 0x00003422:byte_3422
  FFF2BDE7  5C35              movu.w  [r3], r5
  FFF2BDE9  5B51              movu.b  r5, r1
  FFF2BDEB  054C9F02          bsr.a   sub_FFF55D37  ; XREF OUT: 0xFFF55D37:sub_FFF55D37
loc_FFF2BDEF:
  ; XREF IN: 0xFFF2BDDF(Code_Near_Jump)
  FFF2BDEF  EC0F              mov.l   4+var_4[sp], r15
  FFF2BDF1  610F              cmp     #0, r15
  FFF2BDF3  1A                bne.s   loc_FFF2BDFD  ; XREF OUT: 0xFFF2BDFD:loc_FFF2BDFD
  FFF2BDF4  6601              mov.l   #0, r1
  FFF2BDF6  0563C9FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF2BDFA  3F6D09            rtsd    #24h, r6-r13 ; '$'
loc_FFF2BDFD:
  ; XREF IN: 0xFFF2BDF3(Code_Near_Jump)
  FFF2BDFD  3F6D09            rtsd    #24h, r6-r13
