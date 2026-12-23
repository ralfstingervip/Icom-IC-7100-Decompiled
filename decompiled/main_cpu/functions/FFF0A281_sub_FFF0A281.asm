; ============================================================================
; Function: sub_FFF0A281
; Address:  0xFFF0A281 - 0xFFF0A3BA (size=313 bytes, chunks=1)
; Callees (11):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1AAED (sub_FFF1AAED) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF4E48E (sub_FFF4E48E) [Code_Near_Call]
;   -> 0xFFF4E4FC (sub_FFF4E4FC) [Code_Near_Call]
;   -> 0xFFF4E4AB (sub_FFF4E4AB) [Code_Near_Call]
;   -> 0xFFF3C51B (sub_FFF3C51B) [Code_Near_Call]
; ============================================================================

sub_FFF0A281:
  ; XREF IN: 0xFFF7DCE4(Data_Offset)
  FFF0A281  6E69              pushm   r6-r9
  FFF0A283  7100D0            add     #-30h, sp, sp
  FFF0A286  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0A28C  EF16              mov.l   r1, r6
  FFF0A28E  6628              mov.l   #2, r8
  FFF0A290  FB72C6890000      mov.l   #byte_89C6, r7  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0A296  F457              btst    #7, [r5].b
  FFF0A298  3B1D01            bne.w   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
  FFF0A29B  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A2A1  5845              movu.b  [r4], r5
  FFF0A2A3  6105              cmp     #0, r5
  FFF0A2A5  3A1001            beq.w   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
  FFF0A2A8  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0A2AE  5A45B105          movu.b  5B1h[r4], r5
  FFF0A2B2  6105              cmp     #0, r5
  FFF0A2B4  3B0101            bne.w   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
  FFF0A2B7  05F39203          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A2BB  6101              cmp     #0, r1
  FFF0A2BD  3BF800            bne.w   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
  FFF0A2C0  5B63              movu.b  r6, r3
  FFF0A2C2  FB12B180F9FF      mov.l   #unk_FFF980B1, r1  ; XREF OUT: 0xFFF980B1:unk_FFF980B1
  FFF0A2C8  EF72              mov.l   r7, r2
  FFF0A2CA  05230801          bsr.a   sub_FFF1AAED  ; XREF OUT: 0xFFF1AAED:sub_FFF1AAED
  FFF0A2CE  6101              cmp     #0, r1
  FFF0A2D0  3AE500            beq.w   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
  FFF0A2D3  FB92ADD50000      mov.l   #byte_D5AD, r9  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF0A2D9  5895              movu.b  [r9], r5
  FFF0A2DB  FB62BFD30000      mov.l   #byte_D3BF, r6  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF0A2E1  751524            mul     #24h, r5 ; '$'
  FFF0A2E4  71620F            add     #0Fh, r6, r2
  FFF0A2E7  4B52              add     r5, r2
  FFF0A2E9  EF01              mov.l   sp, r1
  FFF0A2EB  0582D804          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF0A2EF  5895              movu.b  [r9], r5
  FFF0A2F1  716216            add     #16h, r6, r2
  FFF0A2F4  751524            mul     #24h, r5 ; '$'
  FFF0A2F7  4B52              add     r5, r2
  FFF0A2F9  710108            add     #30h+var_28, sp, r1
  FFF0A2FC  0571D804          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF0A300  5895              movu.b  [r9], r5
  FFF0A302  71621D            add     #1Dh, r6, r2
  FFF0A305  751524            mul     #24h, r5 ; '$'
  FFF0A308  4B52              add     r5, r2
  FFF0A30A  710110            add     #30h+var_20, sp, r1
  FFF0A30D  0560D804          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF0A311  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0A317  F457              btst    #7, [r5].b
  FFF0A319  2039              beq.b   loc_FFF0A352  ; XREF OUT: 0xFFF0A352:loc_FFF0A352
  FFF0A31B  05C23301          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF0A31F  6151              cmp     #5, r1
  FFF0A321  2131              bne.b   loc_FFF0A352  ; XREF OUT: 0xFFF0A352:loc_FFF0A352
  FFF0A323  EF01              mov.l   sp, r1
  FFF0A325  6683              mov.l   #8, r3
  FFF0A327  EF72              mov.l   r7, r2
  FFF0A329  05D21207          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0A32D  6101              cmp     #0, r1
  FFF0A32F  3B8600            bne.w   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
  FFF0A332  717208            add     #8, r7, r2
  FFF0A335  710108            add     #30h+var_28, sp, r1
  FFF0A338  6683              mov.l   #8, r3
  FFF0A33A  05C11207          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0A33E  6101              cmp     #0, r1
  FFF0A340  2175              bne.b   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
  FFF0A342  717210            add     #10h, r7, r2
  FFF0A345  710110            add     #30h+var_20, sp, r1
  FFF0A348  6683              mov.l   #8, r3
  FFF0A34A  05B11207          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0A34E  6101              cmp     #0, r1
  FFF0A350  2165              bne.b   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
loc_FFF0A352:
  ; XREF IN: 0xFFF0A319(Code_Near_Jump), 0xFFF0A321(Code_Near_Jump)
  FFF0A352  B3FD              movu.b  0Fh[r7], r5
  FFF0A354  755547            cmp     #47h, r5 ; 'G'
  FFF0A357  2115              bne.b   loc_FFF0A36C  ; XREF OUT: 0xFFF0A36C:loc_FFF0A36C
  FFF0A359  FB223482F9FF      mov.l   #unk_FFF98234, r2  ; XREF OUT: 0xFFF98234:unk_FFF98234
  FFF0A35F  717110            add     #10h, r7, r1
  FFF0A362  6683              mov.l   #8, r3
  FFF0A364  05971207          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0A368  6101              cmp     #0, r1
  FFF0A36A  214B              bne.b   loc_FFF0A3B5  ; XREF OUT: 0xFFF0A3B5:loc_FFF0A3B5
loc_FFF0A36C:
  ; XREF IN: 0xFFF0A357(Code_Near_Jump)
  FFF0A36C  05FA2103          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF0A370  05122203          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF0A374  710118            add     #30h+var_18, sp, r1
  FFF0A377  6683              mov.l   #8, r3
  FFF0A379  EF72              mov.l   r7, r2
  FFF0A37B  7F8F              smovf
  FFF0A37D  710118            add     #30h+var_18, sp, r1
  FFF0A380  6287              add     #8, r7
  FFF0A382  050C4104          bsr.a   sub_FFF4E48E  ; XREF OUT: 0xFFF4E48E:sub_FFF4E48E
  FFF0A386  710120            add     #30h+var_10, sp, r1
  FFF0A389  6683              mov.l   #8, r3
  FFF0A38B  EF72              mov.l   r7, r2
  FFF0A38D  7F8F              smovf
  FFF0A38F  710128            add     #30h+var_8, sp, r1
  FFF0A392  717208            add     #8, r7, r2
  FFF0A395  6683              mov.l   #8, r3
  FFF0A397  7F8F              smovf
  FFF0A399  710128            add     #30h+var_8, sp, r1
  FFF0A39C  05604104          bsr.a   sub_FFF4E4FC  ; XREF OUT: 0xFFF4E4FC:sub_FFF4E4FC
  FFF0A3A0  710120            add     #30h+var_10, sp, r1
  FFF0A3A3  05084104          bsr.a   sub_FFF4E4AB  ; XREF OUT: 0xFFF4E4AB:sub_FFF4E4AB
  FFF0A3A7  05742103          bsr.a   sub_FFF3C51B  ; XREF OUT: 0xFFF3C51B:sub_FFF3C51B
  FFF0A3AB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0A3B1  F054              bset    #4, [r5].b
  FFF0A3B3  6608              mov.l   #0, r8
loc_FFF0A3B5:
  ; XREF IN: 0xFFF0A298(Code_Near_Jump), 0xFFF0A2A5(Code_Near_Jump), 0xFFF0A2B4(Code_Near_Jump), 0xFFF0A2BD(Code_Near_Jump), 0xFFF0A2D0(Code_Near_Jump), 0xFFF0A32F(Code_Near_Jump), 0xFFF0A340(Code_Near_Jump), 0xFFF0A350(Code_Near_Jump), ... (+1)
  FFF0A3B5  EF81              mov.l   r8, r1
  FFF0A3B7  3F6910            rtsd    #40h, r6-r9
