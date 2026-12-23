; ============================================================================
; Function: sub_FFF0A0F0
; Address:  0xFFF0A0F0 - 0xFFF0A1FA (size=266 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
;   -> 0xFFF1ABEE (sub_FFF1ABEE) [Code_Near_Call]
;   -> 0xFFF07324 (sub_FFF07324) [Code_Near_Call]
;   -> 0xFFF295CD (sub_FFF295CD) [Code_Near_Call]
;   -> 0xFFF0E548 (sub_FFF0E548) [Code_Near_Call]
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
; ============================================================================

sub_FFF0A0F0:
  ; XREF IN: 0xFFF7DCC4(Data_Offset)
  FFF0A0F0  6E6B              pushm   r6-r11
  FFF0A0F2  7100F0            add     #-10h, sp, sp
  FFF0A0F5  FB92C3890000      mov.l   #byte_89C3, r9  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A0FB  EF16              mov.l   r1, r6
  FFF0A0FD  599103            movu.b  3[r9], r1
  FFF0A100  662B              mov.l   #2, r11
  FFF0A102  39E5E1            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF0A105  711A00            add     #0, r1, r10
  FFF0A108  3AE500            beq.w   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A10B  75511E            cmp     #1Eh, r1
  FFF0A10E  2B05              ble.b   loc_FFF0A113  ; XREF OUT: 0xFFF0A113:loc_FFF0A113
  FFF0A110  38DD00            bra.w   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
loc_FFF0A113:
  ; XREF IN: 0xFFF0A10E(Code_Near_Jump)
  FFF0A113  5B65              movu.b  r6, r5
  FFF0A115  61C5              cmp     #0Ch, r5
  FFF0A117  3B9100            bne.w   loc_FFF0A1A8  ; XREF OUT: 0xFFF0A1A8:loc_FFF0A1A8
  FFF0A11A  719204            add     #4, r9, r2
  FFF0A11D  710104            add     #10h+var_C, sp, r1
  FFF0A120  6653              mov.l   #5, r3
  FFF0A122  05CC0A01          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF0A126  EF01              mov.l   sp, r1
  FFF0A128  39FCD1            bsr.w   sub_FFF07324  ; XREF OUT: 0xFFF07324:sub_FFF07324
  FFF0A12B  EF18              mov.l   r1, r8
  FFF0A12D  71920A            add     #0Ah, r9, r2
  FFF0A130  710104            add     #10h+var_C, sp, r1
  FFF0A133  6653              mov.l   #5, r3
  FFF0A135  05B90A01          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF0A139  EF01              mov.l   sp, r1
  FFF0A13B  39E9D1            bsr.w   sub_FFF07324  ; XREF OUT: 0xFFF07324:sub_FFF07324
  FFF0A13E  599509            movu.b  9[r9], r5
  FFF0A141  EF17              mov.l   r1, r7
  FFF0A143  75552D            cmp     #2Dh, r5 ; '-'
  FFF0A146  3BA700            bne.w   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A149  6108              cmp     #0, r8
  FFF0A14B  3AA200            beq.w   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A14E  6107              cmp     #0, r7
  FFF0A150  3A9D00            beq.w   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A153  4778              cmp     r7, r8
  FFF0A155  2505              bleu.b  loc_FFF0A15A  ; XREF OUT: 0xFFF0A15A:loc_FFF0A15A
  FFF0A157  389600            bra.w   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
loc_FFF0A15A:
  ; XREF IN: 0xFFF0A155(Code_Near_Jump)
  FFF0A15A  601A              sub     #1, r10
  FFF0A15C  5BA9              movu.b  r10, r9
  FFF0A15E  710208            add     #10h+var_8, sp, r2
  FFF0A161  71010C            add     #10h+var_4, sp, r1
  FFF0A164  EF93              mov.l   r9, r3
  FFF0A166  0567F401          bsr.a   sub_FFF295CD  ; XREF OUT: 0xFFF295CD:sub_FFF295CD
  FFF0A16A  A88D              mov.l   10h+var_4[sp], r5
  FFF0A16C  6105              cmp     #0, r5
  FFF0A16E  15                beq.s   loc_FFF0A173  ; XREF OUT: 0xFFF0A173:loc_FFF0A173
  FFF0A16F  4758              cmp     r5, r8
  FFF0A171  257C              bleu.b  loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
loc_FFF0A173:
  ; XREF IN: 0xFFF0A16E(Code_Near_Jump)
  FFF0A173  A885              mov.l   10h+var_8[sp], r5
  FFF0A175  6105              cmp     #0, r5
  FFF0A177  15                beq.s   loc_FFF0A17C  ; XREF OUT: 0xFFF0A17C:loc_FFF0A17C
  FFF0A178  4757              cmp     r5, r7
  FFF0A17A  2273              bgeu.b  loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
loc_FFF0A17C:
  ; XREF IN: 0xFFF0A177(Code_Near_Jump)
  FFF0A17C  6602              mov.l   #0, r2
  FFF0A17E  EF81              mov.l   r8, r1
  FFF0A180  05C84300          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF0A184  EF16              mov.l   r1, r6
  FFF0A186  7C71              btst    #7, r1
  FFF0A188  2165              bne.b   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A18A  6602              mov.l   #0, r2
  FFF0A18C  EF71              mov.l   r7, r1
  FFF0A18E  05BA4300          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF0A192  4761              cmp     r6, r1
  FFF0A194  2159              bne.b   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A196  6C19              shll    #1, r9
  FFF0A198  FB42C0C10000      mov.l   #byte_C1C0, r4  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF0A19E  6C29              shll    #2, r9
  FFF0A1A0  4B94              add     r9, r4
  FFF0A1A2  E348              mov.l   r8, [r4]
  FFF0A1A4  A04F              mov.l   r7, 4[r4]
  FFF0A1A6  2E25              bra.b   loc_FFF0A1CB  ; XREF OUT: 0xFFF0A1CB:loc_FFF0A1CB
loc_FFF0A1A8:
  ; XREF IN: 0xFFF0A117(Code_Near_Jump)
  FFF0A1A8  6125              cmp     #2, r5
  FFF0A1AA  2143              bne.b   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A1AC  599504            movu.b  4[r9], r5
  FFF0A1AF  71A6FF            add     #-1, r10, r6
  FFF0A1B2  7555FF            cmp     #-1, r5
  FFF0A1B5  2138              bne.b   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A1B7  5B66              movu.b  r6, r6
  FFF0A1B9  6C16              shll    #1, r6
  FFF0A1BB  FB42C0C10000      mov.l   #byte_C1C0, r4  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF0A1C1  6C26              shll    #2, r6
  FFF0A1C3  4B64              add     r6, r4
  FFF0A1C5  F84600            mov.l   #0, [r4]
  FFF0A1C8  3E4100            mov.l   #0, 4[r4]
loc_FFF0A1CB:
  ; XREF IN: 0xFFF0A1A6(Code_Near_Jump)
  FFF0A1CB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0A1D1  F054              bset    #4, [r5].b
  FFF0A1D3  75416C            mov.l   #6Ch, r1 ; 'l'
  FFF0A1D6  05852103          bsr.a   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF0A1DA  660B              mov.l   #0, r11
  FFF0A1DC  6101              cmp     #0, r1
  FFF0A1DE  200F              beq.b   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
  FFF0A1E0  056E6E00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0A1E4  754141            mov.l   #41h, r1 ; 'A'
  FFF0A1E7  05192103          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF0A1EB  2E02              bra.b   loc_FFF0A1ED  ; XREF OUT: 0xFFF0A1ED:loc_FFF0A1ED
loc_FFF0A1ED:
  ; XREF IN: 0xFFF0A108(Code_Near_Jump), 0xFFF0A110(Code_Near_Jump), 0xFFF0A146(Code_Near_Jump), 0xFFF0A14B(Code_Near_Jump), 0xFFF0A150(Code_Near_Jump), 0xFFF0A157(Code_Near_Jump), 0xFFF0A171(Code_Near_Jump), 0xFFF0A17A(Code_Near_Jump), ... (+6)
  FFF0A1ED  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0A1F3  F057              bset    #7, [r5].b
  FFF0A1F5  EFB1              mov.l   r11, r1
  FFF0A1F7  3F6B0A            rtsd    #28h, r6-r11
