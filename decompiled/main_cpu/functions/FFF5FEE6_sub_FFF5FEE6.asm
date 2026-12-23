; ============================================================================
; Function: sub_FFF5FEE6
; Address:  0xFFF5FEE6 - 0xFFF5FEEE (size=398 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF60D89 (sub_FFF60D85) [Code_Near_Jump]
; Callees (9):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF78782 (sub_FFF78782) [Code_Near_Call]
;   -> 0xFFF78326 (sub_FFF78326) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF76E97 (sub_FFF76E97) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF5FEE6..0xFFF5FEEE ---
sub_FFF5FEE6:
  ; XREF IN: 0xFFF876C0(Data_Offset)
  FFF5FEE6  A902              mov.l   arg_C[sp], r2
  FFF5FEE8  A889              mov.l   arg_8[sp], r1
  FFF5FEEA  04309001          bra.a   loc_FFF78F1A  ; XREF OUT: 0xFFF78F1A:loc_FFF78F1A
; --- Chunk 0xFFF78F1A..0xFFF790A0 ---
loc_FFF78F1A:
  ; XREF IN: 0xFFF5FEEA(Code_Near_Jump), 0xFFF60D89(Code_Near_Jump)
  FFF78F1A  6E67              pushm   r6-r7
  FFF78F1C  72000CFF          add     #-0F4h, sp, sp
  FFF78F20  E301              mov.l   r1, 0FCh+var_FC[sp]
  FFF78F22  A00A              mov.l   r2, 0FCh+var_F8[sp]
  FFF78F24  6605              mov.l   #0, r5
  FFF78F26  EC02              mov.l   0FCh+var_FC[sp], r2
  FFF78F28  E7052F            mov.l   r5, 0FCh+var_40[sp]
  FFF78F2B  E70537            mov.l   r5, 0FCh+var_20[sp]
  FFF78F2E  A78D              mov.l   r5, 0FCh+var_80[sp]
  FFF78F30  E70536            mov.l   r5, 0FCh+var_24[sp]
  FFF78F33  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF78F39  F9062000          mov.l   #0, 0FCh+var_7C[sp]
  FFF78F3D  710108            add     #0FCh+var_F4, sp, r1
  FFF78F40  754337            mov.l   #37h, r3 ; '7'
  FFF78F43  EC57              mov.l   [r5], r7
  FFF78F45  05431600          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF78F49  711600            add     #0, r1, r6
  FFF78F4C  3B4F01            bne.w   loc_FFF7909B  ; XREF OUT: 0xFFF7909B:loc_FFF7909B
  FFF78F4F  710508            add     #0FCh+var_F4, sp, r5
  FFF78F52  A80A              mov.l   0FCh+var_F8[sp], r2
  FFF78F54  E305              mov.l   r5, 0FCh+var_FC[sp]
  FFF78F56  710140            add     #0FCh+var_BC, sp, r1
  FFF78F59  754337            mov.l   #37h, r3 ; '7'
  FFF78F5C  052C1600          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF78F60  711600            add     #0, r1, r6
  FFF78F63  3B3801            bne.w   loc_FFF7909B  ; XREF OUT: 0xFFF7909B:loc_FFF7909B
  FFF78F66  710240            add     #0FCh+var_BC, sp, r2
  FFF78F69  A00A              mov.l   r2, 0FCh+var_F8[sp]
  FFF78F6B  EC71              mov.l   [r7], r1
  FFF78F6D  05C81500          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF78F71  6601              mov.l   #0, r1
  FFF78F73  39F5F0            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF78F76  710578            add     #0FCh+var_84, sp, r5
  FFF78F79  7EA5              push.l  r5
  FFF78F7B  72048000          add     #100h+var_80, sp, r4
  FFF78F7F  72038400          add     #100h+var_7C, sp, r3
  FFF78F83  710104            add     #100h+var_FC, sp, r1
  FFF78F86  6602              mov.l   #0, r2
  FFF78F88  39FAF7            bsr.w   sub_FFF78782  ; XREF OUT: 0xFFF78782:sub_FFF78782
  FFF78F8B  6240              add     #4, sp
  FFF78F8D  711600            add     #0, r1, r6
  FFF78F90  3BCF00            bne.w   loc_FFF7905F  ; XREF OUT: 0xFFF7905F:loc_FFF7905F
  FFF78F93  AF8C              mov.l   0FCh+var_80[sp], r4
  FFF78F95  72018400          add     #0FCh+var_78, sp, r1
  FFF78F99  A8C5              mov.l   8[r4], r5
  FFF78F9B  754338            mov.l   #38h, r3 ; '8'
  FFF78F9E  6215              add     #1, r5
  FFF78FA0  A0C5              mov.l   r5, 8[r4]
  FFF78FA2  6602              mov.l   #0, r2
  FFF78FA4  7F88              sstr.b
  FFF78FA6  72058400          add     #0FCh+var_78, sp, r5
  FFF78FAA  7EA5              push.l  r5
  FFF78FAC  7205C000          add     #100h+var_40, sp, r5
  FFF78FB0  7EA5              push.l  r5
  FFF78FB2  7205C800          add     #104h+var_3C, sp, r5
  FFF78FB6  7EA5              push.l  r5
  FFF78FB8  ED0221            mov.l   108h+var_84[sp], r2
  FFF78FBB  71030C            add     #108h+var_FC, sp, r3
  FFF78FBE  72018800          add     #108h+var_80, sp, r1
  FFF78FC2  FB4A0210          mov.l   #1002h, r4
  FFF78FC6  3960F3            bsr.w   sub_FFF78326  ; XREF OUT: 0xFFF78326:sub_FFF78326
  FFF78FC9  62C0              add     #0Ch, sp
  FFF78FCB  711600            add     #0, r1, r6
  FFF78FCE  3B9100            bne.w   loc_FFF7905F  ; XREF OUT: 0xFFF7905F:loc_FFF7905F
  FFF78FD1  ED012F            mov.l   0FCh+var_40[sp], r1
  FFF78FD4  3947E4            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF78FD7  7205D400          add     #0FCh+var_28, sp, r5
  FFF78FDB  7EA5              push.l  r5
  FFF78FDD  7204DC00          add     #100h+var_24, sp, r4
  FFF78FE1  72038400          add     #100h+var_7C, sp, r3
  FFF78FE5  710108            add     #100h+var_F8, sp, r1
  FFF78FE8  6602              mov.l   #0, r2
  FFF78FEA  3998F7            bsr.w   sub_FFF78782  ; XREF OUT: 0xFFF78782:sub_FFF78782
  FFF78FED  6240              add     #4, sp
  FFF78FEF  711600            add     #0, r1, r6
  FFF78FF2  216D              bne.b   loc_FFF7905F  ; XREF OUT: 0xFFF7905F:loc_FFF7905F
  FFF78FF4  ED0436            mov.l   0FCh+var_24[sp], r4
  FFF78FF7  72018400          add     #0FCh+var_78, sp, r1
  FFF78FFB  A8C5              mov.l   8[r4], r5
  FFF78FFD  754338            mov.l   #38h, r3 ; '8'
  FFF79000  6215              add     #1, r5
  FFF79002  A0C5              mov.l   r5, 8[r4]
  FFF79004  6602              mov.l   #0, r2
  FFF79006  7F88              sstr.b
  FFF79008  72058400          add     #0FCh+var_78, sp, r5
  FFF7900C  7EA5              push.l  r5
  FFF7900E  7205E000          add     #100h+var_20, sp, r5
  FFF79012  7EA5              push.l  r5
  FFF79014  7205E800          add     #104h+var_1C, sp, r5
  FFF79018  7EA5              push.l  r5
  FFF7901A  ED0238            mov.l   108h+var_28[sp], r2
  FFF7901D  710310            add     #108h+var_F8, sp, r3
  FFF79020  7201E400          add     #108h+var_24, sp, r1
  FFF79024  FB4A0210          mov.l   #1002h, r4
  FFF79028  39FEF2            bsr.w   sub_FFF78326  ; XREF OUT: 0xFFF78326:sub_FFF78326
  FFF7902B  62C0              add     #0Ch, sp
  FFF7902D  711600            add     #0, r1, r6
  FFF79030  212F              bne.b   loc_FFF7905F  ; XREF OUT: 0xFFF7905F:loc_FFF7905F
  FFF79032  ED0137            mov.l   0FCh+var_20[sp], r1
  FFF79035  FB6AEBB9          mov.l   #-4615h, r6
  FFF79039  39E2E3            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF7903C  AF89              mov.l   0FCh+var_80[sp], r1
  FFF7903E  06850136          cmp     0FCh+var_24[sp].l, r1
  FFF79042  211D              bne.b   loc_FFF7905F  ; XREF OUT: 0xFFF7905F:loc_FFF7905F
  FFF79044  A915              mov.l   10h[r1], r5
  FFF79046  ED5F09            mov.l   24h[r5], r15
  FFF79049  7205E000          add     #0FCh+var_1C, sp, r5
  FFF7904D  7EA5              push.l  r5
  FFF7904F  ED0230            mov.l   100h+var_40[sp], r2
  FFF79052  ED0438            mov.l   100h+var_20[sp], r4
  FFF79055  7203C400          add     #100h+var_3C, sp, r3
  FFF79059  7F1F              jsr     r15
  FFF7905B  6240              add     #4, sp
  FFF7905D  EF16              mov.l   r1, r6
loc_FFF7905F:
  ; XREF IN: 0xFFF78F90(Code_Near_Jump), 0xFFF78FCE(Code_Near_Jump), 0xFFF78FF2(Code_Near_Jump), 0xFFF79030(Code_Near_Jump), 0xFFF79042(Code_Near_Jump)
  FFF7905F  ED012F            mov.l   0FCh+var_40[sp], r1
  FFF79062  6101              cmp     #0, r1
  FFF79064  16                beq.s   loc_FFF7906A  ; XREF OUT: 0xFFF7906A:loc_FFF7906A
  FFF79065  6602              mov.l   #0, r2
  FFF79067  39C1E5            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF7906A:
  ; XREF IN: 0xFFF79064(Code_Near_Jump)
  FFF7906A  ED0137            mov.l   0FCh+var_20[sp], r1
  FFF7906D  6101              cmp     #0, r1
  FFF7906F  16                beq.s   locret_FFF79075  ; XREF OUT: 0xFFF79075:locret_FFF79075
  FFF79070  6602              mov.l   #0, r2
  FFF79072  39B6E5            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
locret_FFF79075:
  ; XREF IN: 0xFFF7906F(Code_Near_Jump)
  FFF79075  AF8C              mov.l   0FCh+var_80[sp], r4
  FFF79077  6104              cmp     #0, r4
  FFF79079  17                beq.s   loc_FFF79080  ; XREF OUT: 0xFFF79080:loc_FFF79080
  FFF7907A  A8C5              mov.l   8[r4], r5
  FFF7907C  6015              sub     #1, r5
  FFF7907E  A0C5              mov.l   r5, 8[r4]
loc_FFF79080:
  ; XREF IN: 0xFFF79079(Code_Near_Jump)
  FFF79080  ED0436            mov.l   0FCh+var_24[sp], r4
  FFF79083  6104              cmp     #0, r4
  FFF79085  17                beq.s   loc_FFF7908C  ; XREF OUT: 0xFFF7908C:loc_FFF7908C
  FFF79086  A8C5              mov.l   8[r4], r5
  FFF79088  6015              sub     #1, r5
  FFF7908A  A0C5              mov.l   r5, 8[r4]
loc_FFF7908C:
  ; XREF IN: 0xFFF79085(Code_Near_Jump)
  FFF7908C  ED0120            mov.l   0FCh+var_7C[sp], r1
  FFF7908F  6101              cmp     #0, r1
  FFF79091  14                beq.s   loc_FFF79095  ; XREF OUT: 0xFFF79095:loc_FFF79095
  FFF79092  3905DE            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
loc_FFF79095:
  ; XREF IN: 0xFFF79091(Code_Near_Jump)
  FFF79095  EC71              mov.l   [r7], r1
  FFF79097  05B41400          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF7909B:
  ; XREF IN: 0xFFF78F4C(Code_Near_Jump), 0xFFF78F63(Code_Near_Jump)
  FFF7909B  EF61              mov.l   r6, r1
  FFF7909D  3F673F            rtsd    #0FCh, r6-r7
