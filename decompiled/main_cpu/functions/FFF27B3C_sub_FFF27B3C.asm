; ============================================================================
; Function: sub_FFF27B3C
; Address:  0xFFF27B3C - 0xFFF27CCA (size=398 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF3A94D (sub_FFF3A94D) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF27B3C:
  ; XREF IN: 0xFFF84824(Data_Offset)
  FFF27B3C  6E6C              pushm   r6-r12
  FFF27B3E  FBC2CFC00000      mov.l   #byte_C0CF, r12  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27B44  FB82A2B20000      mov.l   #byte_B2A2, r8  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF27B4A  F5C732            btst    #7, 32h[r12].b
  FFF27B4D  200C              beq.b   loc_FFF27B59  ; XREF OUT: 0xFFF27B59:loc_FFF27B59
  FFF27B4F  0587F200          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF27B53  6101              cmp     #0, r1
  FFF27B55  1C                bne.s   loc_FFF27B59  ; XREF OUT: 0xFFF27B59:loc_FFF27B59
  FFF27B56  6615              mov.l   #1, r5
  FFF27B58  0B                bra.s   loc_FFF27B5B  ; XREF OUT: 0xFFF27B5B:loc_FFF27B5B
loc_FFF27B59:
  ; XREF IN: 0xFFF27B4D(Code_Near_Jump), 0xFFF27B55(Code_Near_Jump)
  FFF27B59  6605              mov.l   #0, r5
loc_FFF27B5B:
  ; XREF IN: 0xFFF27B58(Code_Near_Jump)
  FFF27B5B  EF59              mov.l   r5, r9
  FFF27B5D  EF81              mov.l   r8, r1
  FFF27B5F  754337            mov.l   #37h, r3 ; '7'
  FFF27B62  754220            mov.l   #20h, r2 ; ' '
  FFF27B65  7F88              sstr.b
  FFF27B67  719B00            add     #0, r9, r11
  FFF27B6A  2119              bne.b   loc_FFF27B83  ; XREF OUT: 0xFFF27B83:loc_FFF27B83
  FFF27B6C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF27B72  6614              mov.l   #1, r4
  FFF27B74  F5564A            btst    #6, 4Ah[r5].b
  FFF27B77  2013              beq.b   loc_FFF27B8A  ; XREF OUT: 0xFFF27B8A:loc_FFF27B8A
  FFF27B79  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27B7F  595435            movu.b  35h[r5], r4
  FFF27B82  08                bra.s   loc_FFF27B8A  ; XREF OUT: 0xFFF27B8A:loc_FFF27B8A
loc_FFF27B83:
  ; XREF IN: 0xFFF27B6A(Code_Near_Jump)
  FFF27B83  59C432            movu.b  32h[r12], r4
  FFF27B86  6D94              shll    #19h, r4
  FFF27B88  69C4              shlr    #1Ch, r4
loc_FFF27B8A:
  ; XREF IN: 0xFFF27B77(Code_Near_Jump), 0xFFF27B82(Code_Near_Jump)
  FFF27B8A  EF4A              mov.l   r4, r10
  FFF27B8C  643A              and     #3, r10
  FFF27B8E  610B              cmp     #0, r11
  FFF27B90  200D              beq.b   loc_FFF27B9D  ; XREF OUT: 0xFFF27B9D:loc_FFF27B9D
  FFF27B92  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF27B98  F457              btst    #7, [r5].b
  FFF27B9A  3A8B00            beq.w   loc_FFF27C25  ; XREF OUT: 0xFFF27C25:loc_FFF27C25
loc_FFF27B9D:
  ; XREF IN: 0xFFF27B90(Code_Near_Jump)
  FFF27B9D  5B44              movu.b  r4, r4
  FFF27B9F  FB72E446F8FF      mov.l   #byte_FFF846E4, r7; BE32 data -> 0xFFF9E98F  ; XREF OUT: 0xFFF846E4:byte_FFF846E4
  FFF27BA5  6C24              shll    #2, r4
  FFF27BA7  4B47              add     r4, r7
  FFF27BA9  EC71              mov.l   [r7], r1
  FFF27BAB  6101              cmp     #0, r1
  FFF27BAD  2078              beq.b   loc_FFF27C25  ; XREF OUT: 0xFFF27C25:loc_FFF27C25
  FFF27BAF  6602              mov.l   #0, r2
  FFF27BB1  FB36FF            mov.l   #-1, r3
  FFF27BB4  7F80              suntil.b
  FFF27BB6  FBF6FE            mov.l   #-2, r15
  FFF27BB9  433F              sub     r3, r15
  FFF27BBB  EC72              mov.l   [r7], r2
  FFF27BBD  5BF6              movu.b  r15, r6
  FFF27BBF  EF81              mov.l   r8, r1
  FFF27BC1  EF63              mov.l   r6, r3
  FFF27BC3  7F8F              smovf
  FFF27BC5  6109              cmp     #0, r9
  FFF27BC7  202D              beq.b   loc_FFF27BF4  ; XREF OUT: 0xFFF27BF4:loc_FFF27BF4
  FFF27BC9  754520            mov.l   #20h, r5 ; ' '
  FFF27BCC  FE0685            mov.b   r5, [r6, r8]
  FFF27BCF  FB92DC46F8FF      mov.l   #byte_FFF846DC, r9; BE32 data -> 0xFFF9E98A  ; XREF OUT: 0xFFF846DC:byte_FFF846DC
  FFF27BD5  EC91              mov.l   [r9], r1
  FFF27BD7  6602              mov.l   #0, r2
  FFF27BD9  FB36FF            mov.l   #-1, r3
  FFF27BDC  6216              add     #1, r6
  FFF27BDE  7F80              suntil.b
  FFF27BE0  FBF6FE            mov.l   #-2, r15
  FFF27BE3  433F              sub     r3, r15
  FFF27BE5  5B66              movu.b  r6, r6
  FFF27BE7  EC92              mov.l   [r9], r2
  FFF27BE9  5BF7              movu.b  r15, r7
  FFF27BEB  FF2186            add     r8, r6, r1
  FFF27BEE  EF73              mov.l   r7, r3
  FFF27BF0  7F8F              smovf
  FFF27BF2  4B76              add     r7, r6
loc_FFF27BF4:
  ; XREF IN: 0xFFF27BC7(Code_Near_Jump)
  FFF27BF4  611A              cmp     #1, r10
  FFF27BF6  212F              bne.b   loc_FFF27C25  ; XREF OUT: 0xFFF27C25:loc_FFF27C25
  FFF27BF8  75453A            mov.l   #3Ah, r5 ; ':'
  FFF27BFB  5B66              movu.b  r6, r6
  FFF27BFD  FE0685            mov.b   r5, [r6, r8]
  FFF27C00  6216              add     #1, r6
  FFF27C02  5B66              movu.b  r6, r6
  FFF27C04  754520            mov.l   #20h, r5 ; ' '
  FFF27C07  FE0685            mov.b   r5, [r6, r8]
  FFF27C0A  59C531            movu.b  31h[r12], r5
  FFF27C0D  6216              add     #1, r6
  FFF27C0F  6DD5              shll    #1Dh, r5
  FFF27C11  69E5              shlr    #1Eh, r5
  FFF27C13  5B54              movu.b  r5, r4
  FFF27C15  5B62              movu.b  r6, r2
  FFF27C17  FB32F2BAF9FF      mov.l   #unk_FFF9BAF2, r3  ; XREF OUT: 0xFFF9BAF2:unk_FFF9BAF2
  FFF27C1D  6C14              shll    #1, r4
  FFF27C1F  4B82              add     r8, r2
  FFF27C21  4B43              add     r4, r3
  FFF27C23  D032              mov.w   [r3], [r2]
loc_FFF27C25:
  ; XREF IN: 0xFFF27B9A(Code_Near_Jump), 0xFFF27BAD(Code_Near_Jump), 0xFFF27BF6(Code_Near_Jump)
  FFF27C25  611A              cmp     #1, r10
  FFF27C27  2118              bne.b   loc_FFF27C3F  ; XREF OUT: 0xFFF27C3F:loc_FFF27C3F
  FFF27C29  718122            add     #22h, r8, r1 ; '"'
  FFF27C2C  6602              mov.l   #0, r2
  FFF27C2E  051F2D01          bsr.a   sub_FFF3A94D  ; XREF OUT: 0xFFF3A94D:sub_FFF3A94D
  FFF27C32  71812C            add     #2Ch, r8, r1 ; ','
  FFF27C35  6612              mov.l   #1, r2
  FFF27C37  05162D01          bsr.a   sub_FFF3A94D  ; XREF OUT: 0xFFF3A94D:sub_FFF3A94D
  FFF27C3B  F984362D          mov.b   #2Dh, 36h[r8] ; '-'
loc_FFF27C3F:
  ; XREF IN: 0xFFF27C27(Code_Near_Jump)
  FFF27C3F  610B              cmp     #0, r11
  FFF27C41  2141              bne.b   loc_FFF27C82  ; XREF OUT: 0xFFF27C82:loc_FFF27C82
  FFF27C43  FB42E046F8FF      mov.l   #byte_FFF846E0, r4; BE32 data -> 0xFFF9E98F  ; XREF OUT: 0xFFF846E0:byte_FFF846E0
  FFF27C49  EC41              mov.l   [r4], r1
  FFF27C4B  6602              mov.l   #0, r2
  FFF27C4D  FB36FF            mov.l   #-1, r3
  FFF27C50  7F80              suntil.b
  FFF27C52  FBF6FE            mov.l   #-2, r15
  FFF27C55  433F              sub     r3, r15
  FFF27C57  FB42E046F8FF      mov.l   #byte_FFF846E0, r4; BE32 data -> 0xFFF9E98F  ; XREF OUT: 0xFFF846E0:byte_FFF846E0
  FFF27C5D  EC42              mov.l   [r4], r2
  FFF27C5F  5BF6              movu.b  r15, r6
  FFF27C61  718119            add     #19h, r8, r1
  FFF27C64  EF63              mov.l   r6, r3
  FFF27C66  7F8F              smovf
  FFF27C68  6276              add     #7, r6
  FFF27C6A  5B64              movu.b  r6, r4
  FFF27C6C  718312            add     #12h, r8, r3
  FFF27C6F  75453A            mov.l   #3Ah, r5 ; ':'
  FFF27C72  FE0435            mov.b   r5, [r4, r3]
  FFF27C75  714502            add     #2, r4, r5
  FFF27C78  754412            mov.l   #12h, r4
  FFF27C7B  5B55              movu.b  r5, r5
  FFF27C7D  FE0534            mov.b   r4, [r5, r3]
  FFF27C80  2E31              bra.b   loc_FFF27CB1  ; XREF OUT: 0xFFF27CB1:loc_FFF27CB1
loc_FFF27C82:
  ; XREF IN: 0xFFF27C41(Code_Near_Jump)
  FFF27C82  610A              cmp     #0, r10
  FFF27C84  2143              bne.b   loc_FFF27CC7  ; XREF OUT: 0xFFF27CC7:loc_FFF27CC7
  FFF27C86  6040              sub     #4, sp
  FFF27C88  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF27C8E  718612            add     #12h, r8, r6
  FFF27C91  ABD2              mov.l   38h[r5], r2
  FFF27C93  F80401            mov.b   #1, 4+var_4[sp]
  FFF27C96  EF61              mov.l   r6, r1
  FFF27C98  6614              mov.l   #1, r4
  FFF27C9A  6603              mov.l   #0, r3
  FFF27C9C  3902D4            bsr.w   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF27C9F  6240              add     #4, sp
  FFF27CA1  EF61              mov.l   r6, r1
  FFF27CA3  6694              mov.l   #9, r4
  FFF27CA5  75432E            mov.l   #2Eh, r3 ; '.'
  FFF27CA8  66C2              mov.l   #0Ch, r2
  FFF27CAA  39A903            bsr.w   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF27CAD  F9841D12          mov.b   #12h, 1Dh[r8]
loc_FFF27CB1:
  ; XREF IN: 0xFFF27C80(Code_Near_Jump)
  FFF27CB1  59C531            movu.b  31h[r12], r5
  FFF27CB4  FB42D6BAF9FF      mov.l   #unk_FFF9BAD6, r4  ; XREF OUT: 0xFFF9BAD6:unk_FFF9BAD6
  FFF27CBA  6855              shlr    #5, r5
  FFF27CBC  5B55              movu.b  r5, r5
  FFF27CBE  6C25              shll    #2, r5
  FFF27CC0  71831E            add     #1Eh, r8, r3
  FFF27CC3  4B54              add     r5, r4
  FFF27CC5  E043              mov.l   [r4], [r3]
loc_FFF27CC7:
  ; XREF IN: 0xFFF27C84(Code_Near_Jump)
  FFF27CC7  3F6C07            rtsd    #1Ch, r6-r12
