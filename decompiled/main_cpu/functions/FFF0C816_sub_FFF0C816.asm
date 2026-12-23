; ============================================================================
; Function: sub_FFF0C816
; Address:  0xFFF0C816 - 0xFFF0C852 (size=566 bytes, chunks=4)
; Callers (1):
;   <- 0xFFF0C921 (sub_FFF0C852) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF0C2E8 (sub_FFF0C2E8) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF1AE9E (sub_FFF1AE9E) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF0CA3F (sub_FFF0CA3F) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF0C33E (sub_FFF0C33E) [Code_Near_Call]
;   -> 0xFFF0CAC9 (sub_FFF0CAC9) [Code_Near_Call]
;   -> 0xFFF0C19B (sub_FFF0C19B) [Code_Near_Call]
;   -> 0xFFF0C2E0 (sub_FFF0C2E0) [Code_Near_Jump]
;   -> 0xFFF0C3B9 (sub_FFF0C3B9) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF98242: 'Icom Inc.\t\t'
; ============================================================================

; --- Chunk 0xFFF0C816..0xFFF0C852 ---
sub_FFF0C816:
  ; XREF IN: 0xFFF0C921(Code_Near_Call)
  FFF0C816  FB42CC8A0000      mov.l   #byte_8ACC, r4  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C81C  B0CD              movu.b  3[r4], r5
  FFF0C81E  7555E0            cmp     #-20h, r5
  FFF0C821  201D              beq.b   loc_FFF0C83E  ; XREF OUT: 0xFFF0C83E:loc_FFF0C83E
  FFF0C823  7555E2            cmp     #-1Eh, r5
  FFF0C826  201B              beq.b   loc_FFF0C841  ; XREF OUT: 0xFFF0C841:loc_FFF0C841
  FFF0C828  7555E3            cmp     #-1Dh, r5
  FFF0C82B  2019              beq.b   loc_FFF0C844  ; XREF OUT: 0xFFF0C844:loc_FFF0C844
  FFF0C82D  7555E4            cmp     #-1Ch, r5
  FFF0C830  2019              beq.b   loc_FFF0C849  ; XREF OUT: 0xFFF0C849:loc_FFF0C849
  FFF0C832  7555E5            cmp     #-1Bh, r5
  FFF0C835  2017              beq.b   loc_FFF0C84C  ; XREF OUT: 0xFFF0C84C:loc_FFF0C84C
  FFF0C837  7555E8            cmp     #-18h, r5
  FFF0C83A  2015              beq.b   loc_FFF0C84F  ; XREF OUT: 0xFFF0C84F:loc_FFF0C84F
  FFF0C83C  2E15              bra.b   loc_FFF0C851  ; XREF OUT: 0xFFF0C851:loc_FFF0C851
loc_FFF0C83E:
  ; XREF IN: 0xFFF0C821(Code_Near_Jump)
  FFF0C83E  3844FB            bra.w   loc_FFF0C382  ; XREF OUT: 0xFFF0C382:loc_FFF0C382
loc_FFF0C841:
  ; XREF IN: 0xFFF0C826(Code_Near_Jump)
  FFF0C841  384BFB            bra.w   loc_FFF0C38C  ; XREF OUT: 0xFFF0C38C:loc_FFF0C38C
loc_FFF0C844:
  ; XREF IN: 0xFFF0C82B(Code_Near_Jump)
  FFF0C844  6611              mov.l   #1, r1
  FFF0C846  3873FB            bra.w   sub_FFF0C3B9  ; XREF OUT: 0xFFF0C3B9:sub_FFF0C3B9
loc_FFF0C849:
  ; XREF IN: 0xFFF0C830(Code_Near_Jump)
  FFF0C849  38DDFD            bra.w   loc_FFF0C626  ; XREF OUT: 0xFFF0C626:loc_FFF0C626
loc_FFF0C84C:
  ; XREF IN: 0xFFF0C835(Code_Near_Jump)
  FFF0C84C  380DFF            bra.w   loc_FFF0C759  ; XREF OUT: 0xFFF0C759:loc_FFF0C759
loc_FFF0C84F:
  ; XREF IN: 0xFFF0C83A(Code_Near_Jump)
  FFF0C84F  2E9C              bra.b   loc_FFF0C7EB  ; XREF OUT: 0xFFF0C7EB:loc_FFF0C7EB
loc_FFF0C851:
  ; XREF IN: 0xFFF0C83C(Code_Near_Jump)
  FFF0C851  02                rts
; --- Chunk 0xFFF0C382..0xFFF0C3B9 ---
loc_FFF0C382:
  ; XREF IN: 0xFFF0C83E(Code_Near_Jump)
  FFF0C382  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C388  F15713            bset    #7, 13h[r5].b
  FFF0C38B  02                rts
loc_FFF0C38C:
  ; XREF IN: 0xFFF0C841(Code_Near_Jump)
  FFF0C38C  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0C392  5845              movu.b  [r4], r5
  FFF0C394  6155              cmp     #5, r5
  FFF0C396  2022              beq.b   loc_FFF0C3B8  ; XREF OUT: 0xFFF0C3B8:loc_FFF0C3B8
  FFF0C398  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C39E  6611              mov.l   #1, r1
  FFF0C3A0  F15911            bclr    #1, 11h[r5].b
  FFF0C3A3  3945FF            bsr.w   sub_FFF0C2E8  ; XREF OUT: 0xFFF0C2E8:sub_FFF0C2E8
  FFF0C3A6  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C3AC  F15613            bset    #6, 13h[r5].b
  FFF0C3AF  F15F13            bclr    #7, 13h[r5].b
  FFF0C3B2  F15D13            bclr    #5, 13h[r5].b
  FFF0C3B5  3C5EE3            mov.b   #-1Dh, 0Eh[r5]
loc_FFF0C3B8:
  ; XREF IN: 0xFFF0C396(Code_Near_Jump)
  FFF0C3B8  02                rts
; --- Chunk 0xFFF0C626..0xFFF0C7BE ---
loc_FFF0C626:
  ; XREF IN: 0xFFF0C849(Code_Near_Jump)
  FFF0C626  6E68              pushm   r6-r8
  FFF0C628  7100D8            add     #-28h, sp, sp
  FFF0C62B  FBF2F8030000      mov.l   #byte_3F8, r15  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0C631  ECF4              mov.l   [r15], r4
  FFF0C633  6607              mov.l   #0, r7
  FFF0C635  EF45              mov.l   r4, r5
  FFF0C637  6415              and     #1, r5
  FFF0C639  1B                bne.s   loc_FFF0C63C  ; XREF OUT: 0xFFF0C63C:loc_FFF0C63C
  FFF0C63A  6617              mov.l   #1, r7
loc_FFF0C63C:
  ; XREF IN: 0xFFF0C639(Code_Near_Jump)
  FFF0C63C  7143FB            add     #-5, r4, r3
  FFF0C63F  FB22D08A0000      mov.l   #byte_8AD0, r2  ; XREF OUT: 0x00008AD0:byte_8AD0
  FFF0C645  EF01              mov.l   sp, r1
  FFF0C647  0573E800          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF0C64B  6101              cmp     #0, r1
  FFF0C64D  13                beq.s   loc_FFF0C650  ; XREF OUT: 0xFFF0C650:loc_FFF0C650
  FFF0C64E  6617              mov.l   #1, r7
loc_FFF0C650:
  ; XREF IN: 0xFFF0C64D(Code_Near_Jump)
  FFF0C650  B104              movu.b  34h+var_30[sp], r4
  FFF0C652  755420            cmp     #20h, r4 ; ' '
  FFF0C655  2504              bleu.b  loc_FFF0C659  ; XREF OUT: 0xFFF0C659:loc_FFF0C659
  FFF0C657  6617              mov.l   #1, r7
loc_FFF0C659:
  ; XREF IN: 0xFFF0C655(Code_Near_Jump)
  FFF0C659  710305            add     #34h+var_2F, sp, r3
  FFF0C65C  FEC436            movu.b  [r4, r3], r6
  FFF0C65F  714205            add     #5, r4, r2
  FFF0C662  EF01              mov.l   sp, r1
  FFF0C664  053AE800          bsr.a   sub_FFF1AE9E  ; XREF OUT: 0xFFF1AE9E:sub_FFF1AE9E
  FFF0C668  4716              cmp     r1, r6
  FFF0C66A  13                beq.s   loc_FFF0C66D  ; XREF OUT: 0xFFF0C66D:loc_FFF0C66D
  FFF0C66B  6617              mov.l   #1, r7
loc_FFF0C66D:
  ; XREF IN: 0xFFF0C66A(Code_Near_Jump)
  FFF0C66D  FBF2F8030000      mov.l   #byte_3F8, r15  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0C673  ECF4              mov.l   [r15], r4
  FFF0C675  B101              movu.b  34h+var_30[sp], r1
  FFF0C677  6054              sub     #5, r4
  FFF0C679  6814              shlr    #1, r4
  FFF0C67B  6064              sub     #6, r4
  FFF0C67D  EF18              mov.l   r1, r8
  FFF0C67F  4714              cmp     r1, r4
  FFF0C681  13                beq.s   loc_FFF0C684  ; XREF OUT: 0xFFF0C684:loc_FFF0C684
  FFF0C682  6617              mov.l   #1, r7
loc_FFF0C684:
  ; XREF IN: 0xFFF0C681(Code_Near_Jump)
  FFF0C684  5804              movu.b  34h+var_34[sp], r4
  FFF0C686  B00D              movu.b  34h+var_33[sp], r5
  FFF0C688  6D84              shll    #18h, r4
  FFF0C68A  6D05              shll    #10h, r5
  FFF0C68C  FF2245            add     r4, r5, r2
  FFF0C68F  B085              movu.b  34h+var_32[sp], r5
  FFF0C691  6606              mov.l   #0, r6
  FFF0C693  6C85              shll    #8, r5
  FFF0C695  4B52              add     r5, r2
  FFF0C697  490203            add     34h+var_31[sp], r2
  FFF0C69A  FF0566            sub     r6, r6, r5
  FFF0C69D  4725              cmp     r2, r5
  FFF0C69F  2505              bleu.b  loc_FFF0C6A4  ; XREF OUT: 0xFFF0C6A4:loc_FFF0C6A4
  FFF0C6A1  38A800            bra.w   loc_FFF0C749  ; XREF OUT: 0xFFF0C749:loc_FFF0C749
loc_FFF0C6A4:
  ; XREF IN: 0xFFF0C69F(Code_Near_Jump)
  FFF0C6A4  6604              mov.l   #0, r4
  FFF0C6A6  734420DF01        add     #1DF20h, r4, r4
  FFF0C6AB  4B21              add     r2, r1
  FFF0C6AD  4364              sub     r6, r4
  FFF0C6AF  6011              sub     #1, r1
  FFF0C6B1  71451F            add     #1Fh, r4, r5
  FFF0C6B4  4751              cmp     r5, r1
  FFF0C6B6  2505              bleu.b  loc_FFF0C6BB  ; XREF OUT: 0xFFF0C6BB:loc_FFF0C6BB
  FFF0C6B8  389100            bra.w   loc_FFF0C749  ; XREF OUT: 0xFFF0C749:loc_FFF0C749
loc_FFF0C6BB:
  ; XREF IN: 0xFFF0C6B6(Code_Near_Jump)
  FFF0C6BB  6117              cmp     #1, r7
  FFF0C6BD  3A8C00            beq.w   loc_FFF0C749  ; XREF OUT: 0xFFF0C749:loc_FFF0C749
  FFF0C6C0  6605              mov.l   #0, r5
  FFF0C6C2  735580DE01        add     #1DE80h, r5, r5
  FFF0C6C7  FB7274030000      mov.l   #byte_374, r7  ; XREF OUT: 0x00000374:byte_374
  FFF0C6CD  4365              sub     r6, r5
  FFF0C6CF  EF2F              mov.l   r2, r15
  FFF0C6D1  A0F2              mov.l   r2, 8[r7]
  FFF0C6D3  4752              cmp     r5, r2
  FFF0C6D5  2356              bltu.b  loc_FFF0C72B  ; XREF OUT: 0xFFF0C72B:loc_FFF0C72B
  FFF0C6D7  6604              mov.l   #0, r4
  FFF0C6D9  734520DF01        add     #1DF20h, r4, r5
  FFF0C6DE  4365              sub     r6, r5
  FFF0C6E0  475F              cmp     r5, r15
  FFF0C6E2  2225              bgeu.b  loc_FFF0C707  ; XREF OUT: 0xFFF0C707:loc_FFF0C707
  FFF0C6E4  FB52FFA80000      mov.l   #byte_A8FF, r5  ; XREF OUT: 0x0000A8FF:byte_A8FF
  FFF0C6EA  5855              movu.b  [r5], r5
  FFF0C6EC  FB3E80DE01        mov.l   #byte_1DE80, r3  ; XREF OUT: 0x0001DE80:byte_1DE80
  FFF0C6F1  7615A000          mul     #0A0h, r5
  FFF0C6F5  FF2163            add     r6, r3, r1
  FFF0C6F8  4B51              add     r5, r1
  FFF0C6FA  6605              mov.l   #0, r5
  FFF0C6FC  4B35              add     r3, r5
  FFF0C6FE  4365              sub     r6, r5
  FFF0C700  FF055F            sub     r5, r15, r5
  FFF0C703  4B51              add     r5, r1
  FFF0C705  2E20              bra.b   loc_FFF0C725  ; XREF OUT: 0xFFF0C725:loc_FFF0C725
loc_FFF0C707:
  ; XREF IN: 0xFFF0C6E2(Code_Near_Jump)
  FFF0C707  6605              mov.l   #0, r5
  FFF0C709  735520DF01        add     #1DF20h, r5, r5
  FFF0C70E  4365              sub     r6, r5
  FFF0C710  715410            add     #10h, r5, r4
  FFF0C713  6605              mov.l   #0, r5
  FFF0C715  735190E301        add     #1E390h, r5, r1
  FFF0C71A  474F              cmp     r4, r15
  FFF0C71C  2207              bgeu.b  loc_FFF0C723  ; XREF OUT: 0xFFF0C723:loc_FFF0C723
  FFF0C71E  735180E301        add     #1E380h, r5, r1
loc_FFF0C723:
  ; XREF IN: 0xFFF0C71C(Code_Near_Jump)
  FFF0C723  4361              sub     r6, r1
loc_FFF0C725:
  ; XREF IN: 0xFFF0C705(Code_Near_Jump)
  FFF0C725  710205            add     #34h+var_2F, sp, r2
  FFF0C728  EF83              mov.l   r8, r3
  FFF0C72A  08                bra.s   loc_FFF0C732  ; XREF OUT: 0xFFF0C732:loc_FFF0C732
loc_FFF0C72B:
  ; XREF IN: 0xFFF0C6D5(Code_Near_Jump)
  FFF0C72B  710205            add     #34h+var_2F, sp, r2
  FFF0C72E  EF83              mov.l   r8, r3
  FFF0C730  EFF1              mov.l   r15, r1
loc_FFF0C732:
  ; XREF IN: 0xFFF0C72A(Code_Near_Jump)
  FFF0C732  051BAE00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0C736  B375              movu.b  0Ch[r7], r5
  FFF0C738  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF0C73E  6215              add     #1, r5
  FFF0C740  8375              mov.b   r5, 0Ch[r7]
  FFF0C742  5C45              movu.w  [r4], r5
  FFF0C744  6215              add     #1, r5
  FFF0C746  D345              mov.w   r5, [r4]
  FFF0C748  0E                bra.s   loc_FFF0C74E  ; XREF OUT: 0xFFF0C74E:loc_FFF0C74E
loc_FFF0C749:
  ; XREF IN: 0xFFF0C6A1(Code_Near_Jump), 0xFFF0C6B8(Code_Near_Jump), 0xFFF0C6BD(Code_Near_Jump)
  FFF0C749  6611              mov.l   #1, r1
  FFF0C74B  39F402            bsr.w   sub_FFF0CA3F  ; XREF OUT: 0xFFF0CA3F:sub_FFF0CA3F
loc_FFF0C74E:
  ; XREF IN: 0xFFF0C748(Code_Near_Jump)
  FFF0C74E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0C754  F054              bset    #4, [r5].b
  FFF0C756  3F680D            rtsd    #34h, r6-r8 ; '4'
loc_FFF0C759:
  ; XREF IN: 0xFFF0C84C(Code_Near_Jump)
  FFF0C759  7EA6              push.l  r6
  FFF0C75B  6040              sub     #4, sp
  FFF0C75D  FB224282F9FF      mov.l   #aIcomInc_0, r2; "Icom Inc.\t\t"  ; XREF OUT: 0xFFF98242:aIcomInc_0
  FFF0C763  FB12D08A0000      mov.l   #byte_8AD0, r1  ; XREF OUT: 0x00008AD0:byte_8AD0
  FFF0C769  6693              mov.l   #9, r3
  FFF0C76B  0590EE06          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0C76F  6606              mov.l   #0, r6
  FFF0C771  6101              cmp     #0, r1
  FFF0C773  13                beq.s   loc_FFF0C776  ; XREF OUT: 0xFFF0C776:loc_FFF0C776
  FFF0C774  6616              mov.l   #1, r6
loc_FFF0C776:
  ; XREF IN: 0xFFF0C773(Code_Near_Jump)
  FFF0C776  FB22D98A0000      mov.l   #byte_8AD9, r2  ; XREF OUT: 0x00008AD9:byte_8AD9
  FFF0C77C  EF01              mov.l   sp, r1
  FFF0C77E  6623              mov.l   #2, r3
  FFF0C780  053AE700          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF0C784  6101              cmp     #0, r1
  FFF0C786  13                beq.s   loc_FFF0C789  ; XREF OUT: 0xFFF0C789:loc_FFF0C789
  FFF0C787  6616              mov.l   #1, r6
loc_FFF0C789:
  ; XREF IN: 0xFFF0C786(Code_Near_Jump)
  FFF0C789  5804              movu.b  3Ch+var_3C[sp], r4
  FFF0C78B  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0C791  45340C            cmp     0Ch[r3], r4
  FFF0C794  13                beq.s   loc_FFF0C797  ; XREF OUT: 0xFFF0C797:loc_FFF0C797
  FFF0C795  6616              mov.l   #1, r6
loc_FFF0C797:
  ; XREF IN: 0xFFF0C794(Code_Near_Jump)
  FFF0C797  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C79D  F15113            bset    #1, 13h[r5].b
  FFF0C7A0  6611              mov.l   #1, r1
  FFF0C7A2  6106              cmp     #0, r6
  FFF0C7A4  15                beq.s   loc_FFF0C7A9  ; XREF OUT: 0xFFF0C7A9:loc_FFF0C7A9
  FFF0C7A5  399A02            bsr.w   sub_FFF0CA3F  ; XREF OUT: 0xFFF0CA3F:sub_FFF0CA3F
  FFF0C7A8  0C                bra.s   loc_FFF0C7AC  ; XREF OUT: 0xFFF0C7AC:loc_FFF0C7AC
loc_FFF0C7A9:
  ; XREF IN: 0xFFF0C7A4(Code_Near_Jump)
  FFF0C7A9  3995FB            bsr.w   sub_FFF0C33E  ; XREF OUT: 0xFFF0C33E:sub_FFF0C33E
loc_FFF0C7AC:
  ; XREF IN: 0xFFF0C7A8(Code_Near_Jump)
  FFF0C7AC  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C7B2  F15513            bset    #5, 13h[r5].b
  FFF0C7B5  391403            bsr.w   sub_FFF0CAC9  ; XREF OUT: 0xFFF0CAC9:sub_FFF0CAC9
  FFF0C7B8  39E3F9            bsr.w   sub_FFF0C19B  ; XREF OUT: 0xFFF0C19B:sub_FFF0C19B
  FFF0C7BB  3F6602            rtsd    #8, r6-r6
; --- Chunk 0xFFF0C7EB..0xFFF0C816 ---
loc_FFF0C7EB:
  ; XREF IN: 0xFFF0C84F(Code_Near_Jump)
  FFF0C7EB  FB42CC8A0000      mov.l   #byte_8ACC, r4  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C7F1  B245              movu.b  8[r4], r5
  FFF0C7F3  6105              cmp     #0, r5
  FFF0C7F5  2120              bne.b   loc_FFF0C815  ; XREF OUT: 0xFFF0C815:loc_FFF0C815
  FFF0C7F7  B24D              movu.b  9[r4], r5
  FFF0C7F9  6105              cmp     #0, r5
  FFF0C7FB  211A              bne.b   loc_FFF0C815  ; XREF OUT: 0xFFF0C815:loc_FFF0C815
  FFF0C7FD  B2C5              movu.b  0Ah[r4], r5
  FFF0C7FF  6125              cmp     #2, r5
  FFF0C801  2114              bne.b   loc_FFF0C815  ; XREF OUT: 0xFFF0C815:loc_FFF0C815
  FFF0C803  B2CD              movu.b  0Bh[r4], r5
  FFF0C805  6115              cmp     #1, r5
  FFF0C807  240E              bgtu.b  loc_FFF0C815  ; XREF OUT: 0xFFF0C815:loc_FFF0C815
  FFF0C809  FB426682F9FF      mov.l   #unk_FFF98266, r4  ; XREF OUT: 0xFFF98266:unk_FFF98266
  FFF0C80F  FEC541            movu.b  [r5, r4], r1
  FFF0C812  38CEFA            bra.w   sub_FFF0C2E0  ; XREF OUT: 0xFFF0C2E0:sub_FFF0C2E0
loc_FFF0C815:
  ; XREF IN: 0xFFF0C7F5(Code_Near_Jump), 0xFFF0C7FB(Code_Near_Jump), 0xFFF0C801(Code_Near_Jump), 0xFFF0C807(Code_Near_Jump)
  FFF0C815  02                rts
