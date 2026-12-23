; ============================================================================
; Function: sub_FFF670A6
; Address:  0xFFF670A6 - 0xFFF67337 (size=657 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67462 (sub_FFF67380) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF6690C (sub_FFF6690C) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF6306C (sub_FFF6306C) [Code_Near_Call]
;   -> 0xFFF66AC4 (sub_FFF66AC4) [Code_Near_Call]
; ============================================================================

sub_FFF670A6:
  ; XREF IN: 0xFFF67462(Code_Near_Call)
  FFF670A6  6E6D              pushm   r6-r13
  FFF670A8  60C0              sub     #0Ch, sp
  FFF670AA  FB42AD1B0100      mov.l   #byte_11BAD, r4  ; XREF OUT: 0x00011BAD:byte_11BAD
  FFF670B0  5845              movu.b  [r4], r5
  FFF670B2  9101              mov.w   r1, 0Ch+var_4[sp]
  FFF670B4  660B              mov.l   #0, r11
  FFF670B6  6115              cmp     #1, r5
  FFF670B8  2123              bne.b   loc_FFF670DB  ; XREF OUT: 0xFFF670DB:loc_FFF670DB
  FFF670BA  FB22D01A0100      mov.l   #byte_11AD0, r2  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF670C0  B0A9              movu.b  3[r2], r1
  FFF670C2  F84400            mov.b   #0, [r4]
  FFF670C5  452101            cmp     1[r2], r1
  FFF670C8  210E              bne.b   loc_FFF670D6  ; XREF OUT: 0xFFF670D6:loc_FFF670D6
  FFF670CA  3942F8            bsr.w   sub_FFF6690C  ; XREF OUT: 0xFFF6690C:sub_FFF6690C
  FFF670CD  FB421D1C0100      mov.l   #byte_11C1D, r4  ; XREF OUT: 0x00011C1D:byte_11C1D
  FFF670D3  F84401            mov.b   #1, [r4]
loc_FFF670D6:
  ; XREF IN: 0xFFF670C8(Code_Near_Jump)
  FFF670D6  661B              mov.l   #1, r11
  FFF670D8  385A02            bra.w   loc_FFF67332  ; XREF OUT: 0xFFF67332:loc_FFF67332
loc_FFF670DB:
  ; XREF IN: 0xFFF670B8(Code_Near_Jump)
  FFF670DB  FB42411C0100      mov.l   #byte_11C41, r4  ; XREF OUT: 0x00011C41:byte_11C41
  FFF670E1  B0C5              movu.b  2[r4], r5
  FFF670E3  6105              cmp     #0, r5
  FFF670E5  10                beq.s   loc_FFF670ED  ; XREF OUT: 0xFFF670ED:loc_FFF670ED
  FFF670E6  5845              movu.b  [r4], r5
  FFF670E8  6105              cmp     #0, r5
  FFF670EA  3A4802            beq.w   loc_FFF67332  ; XREF OUT: 0xFFF67332:loc_FFF67332
loc_FFF670ED:
  ; XREF IN: 0xFFF670E5(Code_Near_Jump)
  FFF670ED  053CC0FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF670F1  6101              cmp     #0, r1
  FFF670F3  2B05              ble.b   loc_FFF670F8  ; XREF OUT: 0xFFF670F8:loc_FFF670F8
  FFF670F5  383D02            bra.w   loc_FFF67332  ; XREF OUT: 0xFFF67332:loc_FFF67332
loc_FFF670F8:
  ; XREF IN: 0xFFF670F3(Code_Near_Jump)
  FFF670F8  FB5226EE0307      mov.l   #703EE26h, r5
  FFF670FE  FB42801E0000      mov.l   #byte_1E80, r4  ; XREF OUT: 0x00001E80:byte_1E80
  FFF67104  5C5F              movu.w  [r5], r15
  FFF67106  B545              movu.b  14h[r4], r5
  FFF67108  6608              mov.l   #0, r8
  FFF6710A  EF87              mov.l   r8, r7
  FFF6710C  FB3A0010          mov.l   #1000h, r3
  FFF67110  6105              cmp     #0, r5
  FFF67112  15                beq.s   loc_FFF67117  ; XREF OUT: 0xFFF67117:loc_FFF67117
  FFF67113  FB3AD40F          mov.l   #0FD4h, r3
loc_FFF67117:
  ; XREF IN: 0xFFF67112(Code_Near_Jump)
  FFF67117  6606              mov.l   #0, r6
  FFF67119  FB22D01A0100      mov.l   #byte_11AD0, r2  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF6711F  EF6D              mov.l   r6, r13
  FFF67121  592903            movu.b  3[r2], r9
  FFF67124  5D0C04            movu.w  0Ch+var_4[sp], r12
loc_FFF67127:
  ; XREF IN: 0xFFF671C7(Code_Near_Jump)
  FFF67127  5F88              movu.w  r8, r8
  FFF67129  EF8A              mov.l   r8, r10
  FFF6712B  47CF              cmp     r12, r15
  FFF6712D  3AA100            beq.w   loc_FFF671CE  ; XREF OUT: 0xFFF671CE:loc_FFF671CE
  FFF67130  EFF5              mov.l   r15, r5
  FFF67132  7615A400          mul     #0A4h, r5
  FFF67136  FBE2BAEB0107      mov.l   #701EBBAh, r14
  FFF6713C  4BE5              add     r14, r5
  FFF6713E  6601              mov.l   #0, r1
  FFF67140  455901            cmp     1[r5], r9
  FFF67143  15                beq.s   loc_FFF67148  ; XREF OUT: 0xFFF67148:loc_FFF67148
  FFF67144  661B              mov.l   #1, r11
  FFF67146  2E67              bra.b   loc_FFF671AD  ; XREF OUT: 0xFFF671AD:loc_FFF671AD
loc_FFF67148:
  ; XREF IN: 0xFFF67143(Code_Near_Jump)
  FFF67148  EFF4              mov.l   r15, r4
  FFF6714A  FB22BAEB0107      mov.l   #701EBBAh, r2
  FFF67150  7614A400          mul     #0A4h, r4
  FFF67154  FEC425            movu.b  [r4, r2], r5
  FFF67157  7C15              btst    #1, r5
  FFF67159  2010              beq.b   loc_FFF67169  ; XREF OUT: 0xFFF67169:loc_FFF67169
  FFF6715B  7265A000          add     #0A0h, r6, r5
  FFF6715F  4735              cmp     r3, r5
  FFF67161  2408              bgtu.b  loc_FFF67169  ; XREF OUT: 0xFFF67169:loc_FFF67169
  FFF67163  661B              mov.l   #1, r11
  FFF67165  EFB1              mov.l   r11, r1
  FFF67167  EFB7              mov.l   r11, r7
loc_FFF67169:
  ; XREF IN: 0xFFF67159(Code_Near_Jump), 0xFFF67161(Code_Near_Jump)
  FFF67169  610A              cmp     #0, r10
  FFF6716B  2113              bne.b   loc_FFF6717E  ; XREF OUT: 0xFFF6717E:loc_FFF6717E
  FFF6716D  FBE2801E0000      mov.l   #byte_1E80, r14  ; XREF OUT: 0x00001E80:byte_1E80
  FFF67173  EDE504            mov.l   10h[r14], r5
  FFF67176  6105              cmp     #0, r5
  FFF67178  16                beq.s   loc_FFF6717E  ; XREF OUT: 0xFFF6717E:loc_FFF6717E
  FFF67179  0689E604          add     10h[r14].l, r6
  FFF6717D  0D                bra.s   loc_FFF67182  ; XREF OUT: 0xFFF67182:loc_FFF67182
loc_FFF6717E:
  ; XREF IN: 0xFFF6716B(Code_Near_Jump), 0xFFF67178(Code_Near_Jump)
  FFF6717E  7266A000          add     #0A0h, r6, r6
loc_FFF67182:
  ; XREF IN: 0xFFF6717D(Code_Near_Jump)
  FFF67182  4736              cmp     r3, r6
  FFF67184  252D              bleu.b  loc_FFF671B1  ; XREF OUT: 0xFFF671B1:loc_FFF671B1
  FFF67186  FBE2D61A0100      mov.l   #byte_11AD6, r14  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF6718C  58E5              movu.b  [r14], r5
  FFF6718E  6105              cmp     #0, r5
  FFF67190  2119              bne.b   loc_FFF671A9  ; XREF OUT: 0xFFF671A9:loc_FFF671A9
  FFF67192  FBE2F01A0100      mov.l   #byte_11AF0, r14  ; XREF OUT: 0x00011AF0:byte_11AF0
  FFF67198  58E5              movu.b  [r14], r5
  FFF6719A  6105              cmp     #0, r5
  FFF6719C  210D              bne.b   loc_FFF671A9  ; XREF OUT: 0xFFF671A9:loc_FFF671A9
  FFF6719E  6617              mov.l   #1, r7
  FFF671A0  FF0D36            sub     r3, r6, r13
  FFF671A3  EF36              mov.l   r3, r6
  FFF671A5  EF71              mov.l   r7, r1
  FFF671A7  2E11              bra.b   loc_FFF671B8  ; XREF OUT: 0xFFF671B8:loc_FFF671B8
loc_FFF671A9:
  ; XREF IN: 0xFFF67190(Code_Near_Jump), 0xFFF6719C(Code_Near_Jump)
  FFF671A9  726660FF          add     #-0A0h, r6, r6
loc_FFF671AD:
  ; XREF IN: 0xFFF67146(Code_Near_Jump)
  FFF671AD  6617              mov.l   #1, r7
  FFF671AF  2E1F              bra.b   loc_FFF671CE  ; XREF OUT: 0xFFF671CE:loc_FFF671CE
loc_FFF671B1:
  ; XREF IN: 0xFFF67184(Code_Near_Jump)
  FFF671B1  4736              cmp     r3, r6
  FFF671B3  1D                bne.s   loc_FFF671B8  ; XREF OUT: 0xFFF671B8:loc_FFF671B8
  FFF671B4  6611              mov.l   #1, r1
  FFF671B6  EF17              mov.l   r1, r7
loc_FFF671B8:
  ; XREF IN: 0xFFF671A7(Code_Near_Jump), 0xFFF671B3(Code_Near_Jump)
  FFF671B8  621F              add     #1, r15
  FFF671BA  5FFF              movu.w  r15, r15
  FFF671BC  6218              add     #1, r8
  FFF671BE  760F2303          cmp     #323h, r15
  FFF671C2  1B                bne.s   loc_FFF671C5  ; XREF OUT: 0xFFF671C5:loc_FFF671C5
  FFF671C3  660F              mov.l   #0, r15
loc_FFF671C5:
  ; XREF IN: 0xFFF671C2(Code_Near_Jump)
  FFF671C5  6101              cmp     #0, r1
  FFF671C7  3A60FF            beq.w   loc_FFF67127  ; XREF OUT: 0xFFF67127:loc_FFF67127
  FFF671CA  5F88              movu.w  r8, r8
  FFF671CC  EF8A              mov.l   r8, r10
loc_FFF671CE:
  ; XREF IN: 0xFFF6712D(Code_Near_Jump), 0xFFF671AF(Code_Near_Jump)
  FFF671CE  610A              cmp     #0, r10
  FFF671D0  2053              beq.b   loc_FFF67223  ; XREF OUT: 0xFFF67223:loc_FFF67223
  FFF671D2  FBE2D61A0100      mov.l   #byte_11AD6, r14  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF671D8  58E5              movu.b  [r14], r5
  FFF671DA  6105              cmp     #0, r5
  FFF671DC  2047              beq.b   loc_FFF67223  ; XREF OUT: 0xFFF67223:loc_FFF67223
  FFF671DE  FBE2801E0000      mov.l   #byte_1E80, r14  ; XREF OUT: 0x00001E80:byte_1E80
  FFF671E4  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF671EA  EDE202            mov.l   8[r14], r2
  FFF671ED  B94D              movu.w  0Ah[r4], r5
  FFF671EF  FF2382            add     r8, r2, r3
  FFF671F2  75553C            cmp     #3Ch, r5 ; '<'
  FFF671F5  1C                bne.s   loc_FFF671F9  ; XREF OUT: 0xFFF671F9:loc_FFF671F9
  FFF671F6  6615              mov.l   #1, r5
  FFF671F8  0B                bra.s   loc_FFF671FB  ; XREF OUT: 0xFFF671FB:loc_FFF671FB
loc_FFF671F9:
  ; XREF IN: 0xFFF671F5(Code_Near_Jump)
  FFF671F9  6625              mov.l   #2, r5
loc_FFF671FB:
  ; XREF IN: 0xFFF671F8(Code_Near_Jump)
  FFF671FB  6115              cmp     #1, r5
  FFF671FD  2110              bne.b   loc_FFF6720D  ; XREF OUT: 0xFFF6720D:loc_FFF6720D
  FFF671FF  7603E803          cmp     #3E8h, r3
  FFF67203  251A              bleu.b  loc_FFF6721D  ; XREF OUT: 0xFFF6721D:loc_FFF6721D
  FFF67205  661B              mov.l   #1, r11
  FFF67207  FB4AE803          mov.l   #3E8h, r4
  FFF6720B  2E0E              bra.b   loc_FFF67219  ; XREF OUT: 0xFFF67219:loc_FFF67219
loc_FFF6720D:
  ; XREF IN: 0xFFF671FD(Code_Near_Jump)
  FFF6720D  76032823          cmp     #2328h, r3
  FFF67211  250C              bleu.b  loc_FFF6721D  ; XREF OUT: 0xFFF6721D:loc_FFF6721D
  FFF67213  661B              mov.l   #1, r11
  FFF67215  FB4A2823          mov.l   #2328h, r4
loc_FFF67219:
  ; XREF IN: 0xFFF6720B(Code_Near_Jump)
  FFF67219  4324              sub     r2, r4
  FFF6721B  5B4A              movu.b  r4, r10
loc_FFF6721D:
  ; XREF IN: 0xFFF67203(Code_Near_Jump), 0xFFF67211(Code_Near_Jump)
  FFF6721D  EFA6              mov.l   r10, r6
  FFF6721F  7616A000          mul     #0A0h, r6
loc_FFF67223:
  ; XREF IN: 0xFFF671D0(Code_Near_Jump), 0xFFF671DC(Code_Near_Jump)
  FFF67223  6107              cmp     #0, r7
  FFF67225  211B              bne.b   loc_FFF67240  ; XREF OUT: 0xFFF67240:loc_FFF67240
  FFF67227  FB421B1C0100      mov.l   #byte_11C1B, r4  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF6722D  5845              movu.b  [r4], r5
  FFF6722F  6105              cmp     #0, r5
  FFF67231  200F              beq.b   loc_FFF67240  ; XREF OUT: 0xFFF67240:loc_FFF67240
  FFF67233  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF67239  5845              movu.b  [r4], r5
  FFF6723B  6105              cmp     #0, r5
  FFF6723D  3AF500            beq.w   loc_FFF67332  ; XREF OUT: 0xFFF67332:loc_FFF67332
loc_FFF67240:
  ; XREF IN: 0xFFF67225(Code_Near_Jump), 0xFFF67231(Code_Near_Jump)
  FFF67240  6106              cmp     #0, r6
  FFF67242  3AF000            beq.w   loc_FFF67332  ; XREF OUT: 0xFFF67332:loc_FFF67332
  FFF67245  754FA0            mov.l   #-60h, r15
  FFF67248  43DF              sub     r13, r15
  FFF6724A  E306              mov.l   r6, 0Ch+var_C[sp]
  FFF6724C  EFF6              mov.l   r15, r6
  FFF6724E  E70F01            mov.l   r15, 0Ch+var_8[sp]
  FFF67251  FB922BEE0307      mov.l   #703EE2Bh, r9
  FFF67257  6605              mov.l   #0, r5
  FFF67259  389800            bra.w   loc_FFF672F1  ; XREF OUT: 0xFFF672F1:loc_FFF672F1
loc_FFF6725C:
  ; XREF IN: 0xFFF672F5(Code_Near_Jump)
  FFF6725C  7547A0            mov.l   #-60h, r7
  FFF6725F  6603              mov.l   #0, r3
  FFF67261  6618              mov.l   #1, r8
  FFF67263  715C01            add     #1, r5, r12
  FFF67266  6105              cmp     #0, r5
  FFF67268  2117              bne.b   loc_FFF6727F  ; XREF OUT: 0xFFF6727F:loc_FFF6727F
  FFF6726A  FBE2801E0000      mov.l   #byte_1E80, r14  ; XREF OUT: 0x00001E80:byte_1E80
  FFF67270  EDE504            mov.l   10h[r14], r5
  FFF67273  6105              cmp     #0, r5
  FFF67275  12                beq.s   loc_FFF6727F  ; XREF OUT: 0xFFF6727F:loc_FFF6727F
  FFF67276  7543A0            mov.l   #-60h, r3
  FFF67279  4353              sub     r5, r3
  FFF6727B  EF57              mov.l   r5, r7
  FFF6727D  2E0C              bra.b   loc_FFF67289  ; XREF OUT: 0xFFF67289:loc_FFF67289
loc_FFF6727F:
  ; XREF IN: 0xFFF67268(Code_Near_Jump), 0xFFF67275(Code_Near_Jump)
  FFF6727F  47AC              cmp     r10, r12
  FFF67281  18                bne.s   loc_FFF67289  ; XREF OUT: 0xFFF67289:loc_FFF67289
  FFF67282  610D              cmp     #0, r13
  FFF67284  15                beq.s   loc_FFF67289  ; XREF OUT: 0xFFF67289:loc_FFF67289
  FFF67285  EF67              mov.l   r6, r7
  FFF67287  6608              mov.l   #0, r8
loc_FFF67289:
  ; XREF IN: 0xFFF6727D(Code_Near_Jump), 0xFFF67281(Code_Near_Jump), 0xFFF67284(Code_Near_Jump)
  FFF67289  FB4226EE0307      mov.l   #703EE26h, r4
  FFF6728F  5C44              movu.w  [r4], r4
  FFF67291  5B33              movu.b  r3, r3
  FFF67293  7614A400          mul     #0A4h, r4
  FFF67297  6243              add     #4, r3
  FFF67299  FB22BAEB0107      mov.l   #701EBBAh, r2
  FFF6729F  4B43              add     r4, r3
  FFF672A1  4B32              add     r3, r2
  FFF672A3  EF91              mov.l   r9, r1
  FFF672A5  EF73              mov.l   r7, r3
  FFF672A7  7F8F              smovf
  FFF672A9  FBE2D61A0100      mov.l   #byte_11AD6, r14  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF672AF  58E5              movu.b  [r14], r5
  FFF672B1  4B79              add     r7, r9
  FFF672B3  6105              cmp     #0, r5
  FFF672B5  210E              bne.b   loc_FFF672C3  ; XREF OUT: 0xFFF672C3:loc_FFF672C3
  FFF672B7  FBE2F01A0100      mov.l   #byte_11AF0, r14  ; XREF OUT: 0x00011AF0:byte_11AF0
  FFF672BD  58E5              movu.b  [r14], r5
  FFF672BF  6105              cmp     #0, r5
  FFF672C1  200E              beq.b   loc_FFF672CF  ; XREF OUT: 0xFFF672CF:loc_FFF672CF
loc_FFF672C3:
  ; XREF IN: 0xFFF672B5(Code_Near_Jump)
  FFF672C3  FB12801E0000      mov.l   #byte_1E80, r1  ; XREF OUT: 0x00001E80:byte_1E80
  FFF672C9  A895              mov.l   8[r1], r5
  FFF672CB  6215              add     #1, r5
  FFF672CD  A095              mov.l   r5, 8[r1]
loc_FFF672CF:
  ; XREF IN: 0xFFF672C1(Code_Near_Jump)
  FFF672CF  6108              cmp     #0, r8
  FFF672D1  201E              beq.b   loc_FFF672EF  ; XREF OUT: 0xFFF672EF:loc_FFF672EF
  FFF672D3  FB7226EE0307      mov.l   #703EE26h, r7
  FFF672D9  5C75              movu.w  [r7], r5
  FFF672DB  6215              add     #1, r5
  FFF672DD  D375              mov.w   r5, [r7]
  FFF672DF  5F55              movu.w  r5, r5
  FFF672E1  76052303          cmp     #323h, r5
  FFF672E5  1A                bne.s   loc_FFF672EF  ; XREF OUT: 0xFFF672EF:loc_FFF672EF
  FFF672E6  FB4226EE0307      mov.l   #703EE26h, r4
  FFF672EC  F84500            mov.w   #0, [r4]
loc_FFF672EF:
  ; XREF IN: 0xFFF672D1(Code_Near_Jump), 0xFFF672E5(Code_Near_Jump)
  FFF672EF  EFC5              mov.l   r12, r5
loc_FFF672F1:
  ; XREF IN: 0xFFF67259(Code_Near_Jump)
  FFF672F1  47A5              cmp     r10, r5
  FFF672F3  2805              bge.b   loc_FFF672F8  ; XREF OUT: 0xFFF672F8:loc_FFF672F8
  FFF672F5  3867FF            bra.w   loc_FFF6725C  ; XREF OUT: 0xFFF6725C:loc_FFF6725C
loc_FFF672F8:
  ; XREF IN: 0xFFF672F3(Code_Near_Jump)
  FFF672F8  EC02              mov.l   0Ch+var_C[sp], r2
  FFF672FA  FB122BEE0307      mov.l   #703EE2Bh, r1
  FFF67300  056CBDFF          bsr.a   sub_FFF6306C  ; XREF OUT: 0xFFF6306C:sub_FFF6306C
  FFF67304  FB42411C0100      mov.l   #byte_11C41, r4  ; XREF OUT: 0x00011C41:byte_11C41
  FFF6730A  B04D              movu.b  1[r4], r5
  FFF6730C  FB32801E0000      mov.l   #byte_1E80, r3  ; XREF OUT: 0x00001E80:byte_1E80
  FFF67312  3CB400            mov.b   #0, 14h[r3]
  FFF67315  E73D04            mov.l   r13, 10h[r3]
  FFF67318  6105              cmp     #0, r5
  FFF6731A  2013              beq.b   loc_FFF6732D  ; XREF OUT: 0xFFF6732D:loc_FFF6732D
  FFF6731C  6015              sub     #1, r5
  FFF6731E  804D              mov.b   r5, 1[r4]
  FFF67320  5B55              movu.b  r5, r5
  FFF67322  6105              cmp     #0, r5
  FFF67324  19                bne.s   loc_FFF6732D  ; XREF OUT: 0xFFF6732D:loc_FFF6732D
  FFF67325  B0C5              movu.b  2[r4], r5
  FFF67327  6105              cmp     #0, r5
  FFF67329  14                beq.s   loc_FFF6732D  ; XREF OUT: 0xFFF6732D:loc_FFF6732D
  FFF6732A  F84400            mov.b   #0, [r4]
loc_FFF6732D:
  ; XREF IN: 0xFFF6731A(Code_Near_Jump), 0xFFF67324(Code_Near_Jump), 0xFFF67329(Code_Near_Jump)
  FFF6732D  B901              movu.w  0Ch+var_4[sp], r1
  FFF6732F  3995F7            bsr.w   sub_FFF66AC4  ; XREF OUT: 0xFFF66AC4:sub_FFF66AC4
loc_FFF67332:
  ; XREF IN: 0xFFF670D8(Code_Near_Jump), 0xFFF670EA(Code_Near_Jump), 0xFFF670F5(Code_Near_Jump), 0xFFF6723D(Code_Near_Jump), 0xFFF67242(Code_Near_Jump)
  FFF67332  EFB1              mov.l   r11, r1
  FFF67334  3F6D0B            rtsd    #2Ch, r6-r13
