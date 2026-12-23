; ============================================================================
; Function: sub_FFF50768
; Address:  0xFFF50768 - 0xFFF50928 (size=448 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF58B97 (sub_FFF58AF2) [Code_Near_Call]
;   <- 0xFFF58BD4 (sub_FFF58AF2) [Code_Near_Call]
;   <- 0xFFF58C03 (sub_FFF58AF2) [Code_Near_Call]
;   <- 0xFFF58DAD (sub_FFF58D9A) [Code_Near_Call]
;   <- 0xFFF58E1C (sub_FFF58E07) [Code_Near_Call]
;   <- 0xFFF58E74 (sub_FFF58E4E) [Code_Near_Call]
;   <- 0xFFF58EA0 (sub_FFF58E7A) [Code_Near_Call]
;   <- 0xFFF58F19 (sub_FFF4D1D5) [Code_Near_Call]
;   <- 0xFFF59002 (sub_FFF58FDE) [Code_Near_Call]
;   <- 0xFFF59321 (sub_FFF592AE) [Code_Near_Call]
;   <- 0xFFF595A3 (sub_FFF594E1) [Code_Near_Call]
;   <- 0xFFF596A8 (sub_FFF595CA) [Code_Near_Call]
;   <- 0xFFF5975F (sub_FFF59742) [Code_Near_Call]
;   <- 0xFFF5978D (sub_FFF59771) [Code_Near_Call]
;   <- 0xFFF597AB (sub_FFF59793) [Code_Near_Call]
;   <- 0xFFF597F5 (sub_FFF597E1) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF5071A (sub_FFF5071A) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF506CC (sub_FFF506CC) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
; ============================================================================

sub_FFF50768:
  ; XREF IN: 0xFFF58B97(Code_Near_Call), 0xFFF58BD4(Code_Near_Call), 0xFFF58C03(Code_Near_Call), 0xFFF58DAD(Code_Near_Call), 0xFFF58E1C(Code_Near_Call), 0xFFF58E74(Code_Near_Call), 0xFFF58EA0(Code_Near_Call), 0xFFF58F19(Code_Near_Call), ... (+8)
  FFF50768  6E68              pushm   r6-r8
  FFF5076A  710088            add     #-78h, sp, sp
  FFF5076D  5814              movu.b  [r1], r4
  FFF5076F  EF18              mov.l   r1, r8
  FFF50771  6104              cmp     #0, r4
  FFF50773  FCDB70            sceq.l  r7
  FFF50776  B094              movu.b  2[r1], r4
  FFF50778  B115              movu.b  4[r1], r5
  FFF5077A  6104              cmp     #0, r4
  FFF5077C  3BE300            bne.w   loc_FFF5085F  ; XREF OUT: 0xFFF5085F:loc_FFF5085F
  FFF5077F  6185              cmp     #8, r5
  FFF50781  2505              bleu.b  loc_FFF50786  ; XREF OUT: 0xFFF50786:loc_FFF50786
  FFF50783  389F01            bra.w   loc_FFF50922  ; XREF OUT: 0xFFF50922:loc_FFF50922
loc_FFF50786:
  ; XREF IN: 0xFFF50781(Code_Near_Jump)
  FFF50786  FBE28AFBF9FF      mov.l   #unk_FFF9FB8A, r14  ; XREF OUT: 0xFFF9FB8A:unk_FFF9FB8A
  FFF5078C  FE55EE            mov.w   [r5, r14], r14
  FFF5078F  7F4E              bra.l   r14
  FFF50791  5D8404            movu.w  8[r8], r4
  FFF50794  6603              mov.l   #0, r3
  FFF50796  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF5079C  FE675F            mov.l   [r7, r5], r15
  FFF5079F  751434            mul     #34h, r4 ; '4'
  FFF507A2  7335CBB600        add     #0B6CBh, r3, r5
  FFF507A7  ED8603            mov.l   0Ch[r8], r6
  FFF507AA  FF2154            add     r5, r4, r1
  FFF507AD  EF02              mov.l   sp, r2
  FFF507AF  4331              sub     r3, r1
  FFF507B1  754334            mov.l   #34h, r3 ; '4'
  FFF507B4  7F1F              jsr     r15
  FFF507B6  EF02              mov.l   sp, r2
  FFF507B8  EF61              mov.l   r6, r1
  FFF507BA  3960FF            bsr.w   sub_FFF5071A  ; XREF OUT: 0xFFF5071A:sub_FFF5071A
  FFF507BD  5D8204            movu.w  8[r8], r2
  FFF507C0  FB12D3CE0000      mov.l   #byte_CED3, r1  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF507C6  05C3A2FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF507CA  8269              mov.b   r1, 9[r6]
  FFF507CC  385601            bra.w   loc_FFF50922  ; XREF OUT: 0xFFF50922:loc_FFF50922
  FFF507CF  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF507D5  FE675F            mov.l   [r7, r5], r15
  FFF507D8  6603              mov.l   #0, r3
  FFF507DA  38E300            bra.w   loc_FFF508BD  ; XREF OUT: 0xFFF508BD:loc_FFF508BD
  FFF507DD  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF507E3  FE675F            mov.l   [r7, r5], r15
  FFF507E6  6603              mov.l   #0, r3
  FFF507E8  38F800            bra.w   loc_FFF508E0  ; XREF OUT: 0xFFF508E0:loc_FFF508E0
  FFF507EB  5D8404            movu.w  8[r8], r4
  FFF507EE  6603              mov.l   #0, r3
  FFF507F0  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF507F6  FE675F            mov.l   [r7, r5], r15
  FFF507F9  6374              mul     #7, r4
  FFF507FB  73359B6D01        add     #16D9Bh, r3, r5
  FFF50800  FF2154            add     r5, r4, r1
  FFF50803  710234            add     #78h+var_44, sp, r2
  FFF50806  4331              sub     r3, r1
  FFF50808  6673              mov.l   #7, r3
  FFF5080A  7F1F              jsr     r15
  FFF5080C  ED8103            mov.l   0Ch[r8], r1
  FFF5080F  710234            add     #78h+var_44, sp, r2
  FFF50812  055B7300          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF50816  380C01            bra.w   loc_FFF50922  ; XREF OUT: 0xFFF50922:loc_FFF50922
  FFF50819  5D8404            movu.w  8[r8], r4
  FFF5081C  6603              mov.l   #0, r3
  FFF5081E  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF50824  FE675F            mov.l   [r7, r5], r15
  FFF50827  751434            mul     #34h, r4 ; '4'
  FFF5082A  7335D5B600        add     #0B6D5h, r3, r5
  FFF5082F  FF2154            add     r5, r4, r1
  FFF50832  4331              sub     r3, r1
  FFF50834  6613              mov.l   #1, r3
  FFF50836  ED8203            mov.l   0Ch[r8], r2
  FFF50839  38E700            bra.w   loc_FFF50920  ; XREF OUT: 0xFFF50920:loc_FFF50920
  FFF5083C  5D8404            movu.w  8[r8], r4
  FFF5083F  6603              mov.l   #0, r3
  FFF50841  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF50847  FE675F            mov.l   [r7, r5], r15
  FFF5084A  751434            mul     #34h, r4 ; '4'
  FFF5084D  7335CBB600        add     #0B6CBh, r3, r5
  FFF50852  FF2154            add     r5, r4, r1
  FFF50855  4331              sub     r3, r1
  FFF50857  6643              mov.l   #4, r3
  FFF50859  ED8203            mov.l   0Ch[r8], r2
  FFF5085C  38C400            bra.w   loc_FFF50920  ; XREF OUT: 0xFFF50920:loc_FFF50920
loc_FFF5085F:
  ; XREF IN: 0xFFF5077C(Code_Near_Jump)
  FFF5085F  6105              cmp     #0, r5
  FFF50861  2012              beq.b   loc_FFF50873  ; XREF OUT: 0xFFF50873:loc_FFF50873
  FFF50863  6115              cmp     #1, r5
  FFF50865  204D              beq.b   loc_FFF508B2  ; XREF OUT: 0xFFF508B2:loc_FFF508B2
  FFF50867  6165              cmp     #6, r5
  FFF50869  206C              beq.b   loc_FFF508D5  ; XREF OUT: 0xFFF508D5:loc_FFF508D5
  FFF5086B  6135              cmp     #3, r5
  FFF5086D  3A8A00            beq.w   loc_FFF508F7  ; XREF OUT: 0xFFF508F7:loc_FFF508F7
  FFF50870  38B200            bra.w   loc_FFF50922  ; XREF OUT: 0xFFF50922:loc_FFF50922
loc_FFF50873:
  ; XREF IN: 0xFFF50861(Code_Near_Jump)
  FFF50873  ED8603            mov.l   0Ch[r8], r6
  FFF50876  71013C            add     #78h+var_3C, sp, r1
  FFF50879  EF62              mov.l   r6, r2
  FFF5087B  3951FE            bsr.w   sub_FFF506CC  ; XREF OUT: 0xFFF506CC:sub_FFF506CC
  FFF5087E  5D8404            movu.w  8[r8], r4
  FFF50881  6603              mov.l   #0, r3
  FFF50883  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF50889  FE675F            mov.l   [r7, r5], r15
  FFF5088C  751434            mul     #34h, r4 ; '4'
  FFF5088F  7335CBB600        add     #0B6CBh, r3, r5
  FFF50894  FF2154            add     r5, r4, r1
  FFF50897  71023C            add     #78h+var_3C, sp, r2
  FFF5089A  4331              sub     r3, r1
  FFF5089C  754334            mov.l   #34h, r3 ; '4'
  FFF5089F  7F1F              jsr     r15
  FFF508A1  B26B              movu.b  9[r6], r3
  FFF508A3  5D8204            movu.w  8[r8], r2
  FFF508A6  FB12D3CE0000      mov.l   #byte_CED3, r1  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF508AC  05F4A1FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF508B0  2E72              bra.b   loc_FFF50922  ; XREF OUT: 0xFFF50922:loc_FFF50922
loc_FFF508B2:
  ; XREF IN: 0xFFF50865(Code_Near_Jump)
  FFF508B2  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF508B8  FE675F            mov.l   [r7, r5], r15
  FFF508BB  6603              mov.l   #0, r3
loc_FFF508BD:
  ; XREF IN: 0xFFF507DA(Code_Near_Jump)
  FFF508BD  5D8404            movu.w  8[r8], r4
  FFF508C0  7335DDB600        add     #0B6DDh, r3, r5
  FFF508C5  751434            mul     #34h, r4 ; '4'
  FFF508C8  FF2154            add     r5, r4, r1
  FFF508CB  4331              sub     r3, r1
  FFF508CD  754310            mov.l   #10h, r3
  FFF508D0  ED8203            mov.l   0Ch[r8], r2
  FFF508D3  2E4D              bra.b   loc_FFF50920  ; XREF OUT: 0xFFF50920:loc_FFF50920
loc_FFF508D5:
  ; XREF IN: 0xFFF50869(Code_Near_Jump)
  FFF508D5  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF508DB  FE675F            mov.l   [r7, r5], r15
  FFF508DE  6603              mov.l   #0, r3
loc_FFF508E0:
  ; XREF IN: 0xFFF507E8(Code_Near_Jump)
  FFF508E0  5D8404            movu.w  8[r8], r4
  FFF508E3  7335EDB600        add     #0B6EDh, r3, r5
  FFF508E8  751434            mul     #34h, r4 ; '4'
  FFF508EB  FF2154            add     r5, r4, r1
  FFF508EE  4331              sub     r3, r1
  FFF508F0  6683              mov.l   #8, r3
  FFF508F2  ED8203            mov.l   0Ch[r8], r2
  FFF508F5  2E2B              bra.b   loc_FFF50920  ; XREF OUT: 0xFFF50920:loc_FFF50920
loc_FFF508F7:
  ; XREF IN: 0xFFF5086D(Code_Near_Jump)
  FFF508F7  ED8203            mov.l   0Ch[r8], r2
  FFF508FA  710170            add     #78h+var_8, sp, r1
  FFF508FD  050D7200          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF50901  5D8404            movu.w  8[r8], r4
  FFF50904  6603              mov.l   #0, r3
  FFF50906  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF5090C  FE675F            mov.l   [r7, r5], r15
  FFF5090F  6374              mul     #7, r4
  FFF50911  73359B6D01        add     #16D9Bh, r3, r5
  FFF50916  FF2154            add     r5, r4, r1
  FFF50919  4331              sub     r3, r1
  FFF5091B  6673              mov.l   #7, r3
  FFF5091D  710270            add     #78h+var_8, sp, r2
loc_FFF50920:
  ; XREF IN: 0xFFF50839(Code_Near_Jump), 0xFFF5085C(Code_Near_Jump), 0xFFF508D3(Code_Near_Jump), 0xFFF508F5(Code_Near_Jump)
  FFF50920  7F1F              jsr     r15
loc_FFF50922:
  ; XREF IN: 0xFFF50783(Code_Near_Jump), 0xFFF507CC(Code_Near_Jump), 0xFFF50816(Code_Near_Jump), 0xFFF50870(Code_Near_Jump), 0xFFF508B0(Code_Near_Jump)
  FFF50922  598101            movu.b  1[r8], r1
  FFF50925  3F6821            rtsd    #84h, r6-r8
