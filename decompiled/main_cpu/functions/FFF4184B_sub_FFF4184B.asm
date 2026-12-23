; ============================================================================
; Function: sub_FFF4184B
; Address:  0xFFF4184B - 0xFFF41CF0 (size=1385 bytes, chunks=2)
; Callers (4):
;   <- 0xFFF1CE12 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28D45 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F06 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2906B (sub_FFF28FBC) [Code_Near_Call]
; Callees (53):
;   -> 0xFFF421AC (sub_FFF421AC) [Code_Near_Call]
;   -> 0xFFF421E2 (sub_FFF421E2) [Code_Near_Call]
;   -> 0xFFF36573 (sub_FFF36573) [Code_Near_Call]
;   -> 0xFFF4050A (sub_FFF4050A) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF41DD8 (sub_FFF41DD8) [Code_Near_Call]
;   -> 0xFFF36740 (sub_FFF36740) [Code_Near_Call]
;   -> 0xFFF3653D (sub_FFF3653D) [Code_Near_Call]
;   -> 0xFFF356B7 (sub_FFF356B7) [Code_Near_Call]
;   -> 0xFFF0A053 (sub_FFF0A053) [Code_Near_Call]
;   -> 0xFFF1EC80 (sub_FFF1EC80) [Code_Near_Call]
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Call]
;   -> 0xFFF1F5D7 (sub_FFF1F5D7) [Code_Near_Call]
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
;   -> 0xFFF3ACD7 (sub_FFF3ACD7) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Call]
;   -> 0xFFF3D9DE (sub_FFF3D9DE) [Code_Near_Call]
;   -> 0xFFF0589B (sub_FFF0589B) [Code_Near_Call]
;   -> 0xFFF34AA5 (sub_FFF34AA5) [Code_Near_Call]
;   -> 0xFFF3BE33 (sub_FFF3BE33) [Code_Near_Call]
;   -> 0xFFF68CB4 (sub_FFF68CB4) [Code_Near_Call]
;   -> 0xFFF3C31E (sub_FFF3C31E) [Code_Near_Call]
;   -> 0xFFF3C51B (sub_FFF3C51B) [Code_Near_Call]
;   -> 0xFFF4C9CA (sub_FFF4C9CA) [Code_Near_Call]
;   -> 0xFFF4D633 (sub_FFF4D633) [Code_Near_Call]
;   -> 0xFFF6BEEC (sub_FFF6BEEC) [Code_Near_Call]
;   -> 0xFFF4F318 (sub_FFF4F318) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF05D70 (sub_FFF05D70) [Code_Near_Call]
;   -> 0xFFF43768 (sub_FFF43768) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF3743C (sub_FFF3743C) [Code_Near_Call]
;   -> 0xFFF3BE6C (sub_FFF3BE6C) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3E8D8 (sub_FFF3E8D8) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF06F2D (sub_FFF06F2D) [Code_Near_Call]
;   -> 0xFFF3F28A (sub_FFF3F28A) [Code_Near_Call]
;   -> 0xFFF3F511 (sub_FFF3F511) [Code_Near_Call]
;   -> 0xFFF505CB (sub_FFF505CB) [Code_Near_Call]
;   -> 0xFFF44688 (sub_FFF44688) [Code_Near_Call]
;   -> 0xFFF3F694 (sub_FFF3F694) [Code_Near_Call]
;   -> 0xFFF41E05 (sub_FFF41E05) [Code_Near_Call]
;   -> 0xFFF43A28 (sub_FFF43A28) [Code_Near_Call]
;   ... (3 more callees)
; ============================================================================

; --- Chunk 0xFFF4184B..0xFFF41CF0 ---
sub_FFF4184B:
  ; XREF IN: 0xFFF1CE12(Code_Near_Call), 0xFFF28D45(Code_Near_Call), 0xFFF28F06(Code_Near_Call), 0xFFF2906B(Code_Near_Call)
  FFF4184B  6E68              pushm   r6-r8
  FFF4184D  7100EC            add     #-14h, sp, sp
  FFF41850  FB727CDA0000      mov.l   #byte_DA7C, r7  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF41856  D070              mov.w   [r7], 14h+var_14[sp]
  FFF41858  5C05              movu.w  14h+var_14[sp], r5
  FFF4185A  6606              mov.l   #0, r6
  FFF4185C  6105              cmp     #0, r5
  FFF4185E  16                beq.s   loc_FFF41864  ; XREF OUT: 0xFFF41864:loc_FFF41864
  FFF4185F  F403              btst    #3, [sp].b
  FFF41861  1B                bne.s   loc_FFF41864  ; XREF OUT: 0xFFF41864:loc_FFF41864
  FFF41862  6616              mov.l   #1, r6
loc_FFF41864:
  ; XREF IN: 0xFFF4185E(Code_Near_Jump), 0xFFF41861(Code_Near_Jump)
  FFF41864  FB82E8D50000      mov.l   #byte_D5E8, r8  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF4186A  5881              movu.b  [r8], r1
  FFF4186C  394009            bsr.w   sub_FFF421AC  ; XREF OUT: 0xFFF421AC:sub_FFF421AC
  FFF4186F  4716              cmp     r1, r6
  FFF41871  2045              beq.b   loc_FFF418B6  ; XREF OUT: 0xFFF418B6:loc_FFF418B6
  FFF41873  5881              movu.b  [r8], r1
  FFF41875  393709            bsr.w   sub_FFF421AC  ; XREF OUT: 0xFFF421AC:sub_FFF421AC
  FFF41878  6101              cmp     #0, r1
  FFF4187A  FCDB20            sceq.l  r2
  FFF4187D  5881              movu.b  [r8], r1
  FFF4187F  396309            bsr.w   sub_FFF421E2  ; XREF OUT: 0xFFF421E2:sub_FFF421E2
  FFF41882  FB5284070000      mov.l   #byte_784, r5  ; XREF OUT: 0x00000784:byte_784
  FFF41888  B951              movu.w  8[r5], r1
  FFF4188A  05E94CFF          bsr.a   sub_FFF36573  ; XREF OUT: 0xFFF36573:sub_FFF36573
  FFF4188E  6106              cmp     #0, r6
  FFF41890  2126              bne.b   loc_FFF418B6  ; XREF OUT: 0xFFF418B6:loc_FFF418B6
  FFF41892  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF41898  F451              btst    #1, [r5].b
  FFF4189A  2112              bne.b   loc_FFF418AC  ; XREF OUT: 0xFFF418AC:loc_FFF418AC
  FFF4189C  F450              btst    #0, [r5].b
  FFF4189E  210E              bne.b   loc_FFF418AC  ; XREF OUT: 0xFFF418AC:loc_FFF418AC
  FFF418A0  F55601            btst    #6, 1[r5].b
  FFF418A3  19                bne.s   loc_FFF418AC  ; XREF OUT: 0xFFF418AC:loc_FFF418AC
  FFF418A4  FB2A3301          mov.l   #133h, r2
  FFF418A8  F55301            btst    #3, 1[r5].b
  FFF418AB  15                beq.s   loc_FFF418B0  ; XREF OUT: 0xFFF418B0:loc_FFF418B0
loc_FFF418AC:
  ; XREF IN: 0xFFF4189A(Code_Near_Jump), 0xFFF4189E(Code_Near_Jump), 0xFFF418A3(Code_Near_Jump)
  FFF418AC  FB2A9909          mov.l   #999h, r2
loc_FFF418B0:
  ; XREF IN: 0xFFF418AB(Code_Near_Jump)
  FFF418B0  6601              mov.l   #0, r1
  FFF418B2  0558ECFF          bsr.a   sub_FFF4050A  ; XREF OUT: 0xFFF4050A:sub_FFF4050A
loc_FFF418B6:
  ; XREF IN: 0xFFF41871(Code_Near_Jump), 0xFFF41890(Code_Near_Jump)
  FFF418B6  D47002            mov.w   [r7], 14h+var_10[sp]
  FFF418B9  B885              movu.w  14h+var_10[sp], r5
  FFF418BB  6606              mov.l   #0, r6
  FFF418BD  6105              cmp     #0, r5
  FFF418BF  17                beq.s   loc_FFF418C6  ; XREF OUT: 0xFFF418C6:loc_FFF418C6
  FFF418C0  F50204            btst    #2, 14h+var_10[sp].b
  FFF418C3  1B                bne.s   loc_FFF418C6  ; XREF OUT: 0xFFF418C6:loc_FFF418C6
  FFF418C4  6616              mov.l   #1, r6
loc_FFF418C6:
  ; XREF IN: 0xFFF418BF(Code_Near_Jump), 0xFFF418C3(Code_Near_Jump)
  FFF418C6  FB329C070000      mov.l   #byte_79C, r3  ; XREF OUT: 0x0000079C:byte_79C
  FFF418CC  F432              btst    #2, [r3].b
  FFF418CE  FCDB52            scgeu.l r5
  FFF418D1  FD74D501          xor     #1, r5
  FFF418D5  4756              cmp     r5, r6
  FFF418D7  204C              beq.b   loc_FFF41923  ; XREF OUT: 0xFFF41923:loc_FFF41923
  FFF418D9  F432              btst    #2, [r3].b
  FFF418DB  FCDB52            scgeu.l r5
  FFF418DE  FD74D501          xor     #1, r5
  FFF418E2  FB428C070000      mov.l   #byte_78C, r4  ; XREF OUT: 0x0000078C:byte_78C
  FFF418E8  7E05              not     r5
  FFF418EA  7C05              btst    #0, r5
  FFF418EC  FCE843            bmltu   #2, [r4].b
  FFF418EF  FB5284070000      mov.l   #byte_784, r5  ; XREF OUT: 0x00000784:byte_784
  FFF418F5  B951              movu.w  8[r5], r1
  FFF418F7  057C4CFF          bsr.a   sub_FFF36573  ; XREF OUT: 0xFFF36573:sub_FFF36573
  FFF418FB  6106              cmp     #0, r6
  FFF418FD  2126              bne.b   loc_FFF41923  ; XREF OUT: 0xFFF41923:loc_FFF41923
  FFF418FF  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF41905  F451              btst    #1, [r5].b
  FFF41907  2112              bne.b   loc_FFF41919  ; XREF OUT: 0xFFF41919:loc_FFF41919
  FFF41909  F450              btst    #0, [r5].b
  FFF4190B  210E              bne.b   loc_FFF41919  ; XREF OUT: 0xFFF41919:loc_FFF41919
  FFF4190D  F55601            btst    #6, 1[r5].b
  FFF41910  19                bne.s   loc_FFF41919  ; XREF OUT: 0xFFF41919:loc_FFF41919
  FFF41911  FB2A8F01          mov.l   #18Fh, r2
  FFF41915  F55301            btst    #3, 1[r5].b
  FFF41918  15                beq.s   loc_FFF4191D  ; XREF OUT: 0xFFF4191D:loc_FFF4191D
loc_FFF41919:
  ; XREF IN: 0xFFF41907(Code_Near_Jump), 0xFFF4190B(Code_Near_Jump), 0xFFF41910(Code_Near_Jump)
  FFF41919  FB2A9909          mov.l   #999h, r2
loc_FFF4191D:
  ; XREF IN: 0xFFF41918(Code_Near_Jump)
  FFF4191D  6611              mov.l   #1, r1
  FFF4191F  05EBEBFF          bsr.a   sub_FFF4050A  ; XREF OUT: 0xFFF4050A:sub_FFF4050A
loc_FFF41923:
  ; XREF IN: 0xFFF418D7(Code_Near_Jump), 0xFFF418FD(Code_Near_Jump)
  FFF41923  D47004            mov.w   [r7], 14h+var_C[sp]
  FFF41926  B905              movu.w  14h+var_C[sp], r5
  FFF41928  6602              mov.l   #0, r2
  FFF4192A  6105              cmp     #0, r5
  FFF4192C  17                beq.s   loc_FFF41933  ; XREF OUT: 0xFFF41933:loc_FFF41933
  FFF4192D  F50409            btst    #4, 14h+var_B[sp].b
  FFF41930  1B                bne.s   loc_FFF41933  ; XREF OUT: 0xFFF41933:loc_FFF41933
  FFF41931  6612              mov.l   #1, r2
loc_FFF41933:
  ; XREF IN: 0xFFF4192C(Code_Near_Jump), 0xFFF41930(Code_Near_Jump)
  FFF41933  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF41939  F54202            btst    #2, 2[r4].b
  FFF4193C  FCDB32            scgeu.l r3
  FFF4193F  FD74D301          xor     #1, r3
  FFF41943  4732              cmp     r3, r2
  FFF41945  201F              beq.b   loc_FFF41964  ; XREF OUT: 0xFFF41964:loc_FFF41964
  FFF41947  FC3B35            not     r3, r5
  FFF4194A  7C05              btst    #0, r5
  FFF4194C  FCE94302          bmltu   #2, 2[r4].b
  FFF41950  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF41956  F054              bset    #4, [r5].b
  FFF41958  6103              cmp     #0, r3
  FFF4195A  12                beq.s   loc_FFF41964  ; XREF OUT: 0xFFF41964:loc_FFF41964
  FFF4195B  FB4215DA0000      mov.l   #byte_DA15, r4  ; XREF OUT: 0x0000DA15:byte_DA15
  FFF41961  F8441E            mov.b   #1Eh, [r4]
loc_FFF41964:
  ; XREF IN: 0xFFF41945(Code_Near_Jump), 0xFFF4195A(Code_Near_Jump)
  FFF41964  05D51700          bsr.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF41968  FB327EDA0000      mov.l   #byte_DA7E, r3  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF4196E  FB527CDA0000      mov.l   #byte_DA7C, r5  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF41974  5C34              movu.w  [r3], r4
  FFF41976  5C52              movu.w  [r5], r2
  FFF41978  4742              cmp     r4, r2
  FFF4197A  2024              beq.b   loc_FFF4199E  ; XREF OUT: 0xFFF4199E:loc_FFF4199E
  FFF4197C  6104              cmp     #0, r4
  FFF4197E  19                bne.s   loc_FFF41987  ; XREF OUT: 0xFFF41987:loc_FFF41987
  FFF4197F  FB4282DA0000      mov.l   #byte_DA82, r4  ; XREF OUT: 0x0000DA82:byte_DA82
  FFF41985  D342              mov.w   r2, [r4]
loc_FFF41987:
  ; XREF IN: 0xFFF4197E(Code_Near_Jump)
  FFF41987  D332              mov.w   r2, [r3]
  FFF41989  6102              cmp     #0, r2
  FFF4198B  11                beq.s   loc_FFF41994  ; XREF OUT: 0xFFF41994:loc_FFF41994
  FFF4198C  FB4280DA0000      mov.l   #byte_DA80, r4  ; XREF OUT: 0x0000DA80:byte_DA80
  FFF41992  D342              mov.w   r2, [r4]
loc_FFF41994:
  ; XREF IN: 0xFFF4198B(Code_Near_Jump)
  FFF41994  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4199A  F056              bset    #6, [r5].b
  FFF4199C  F055              bset    #5, [r5].b
loc_FFF4199E:
  ; XREF IN: 0xFFF4197A(Code_Near_Jump)
  FFF4199E  FB427ADA0000      mov.l   #byte_DA7A, r4  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF419A4  FB528EDA0000      mov.l   #byte_DA8E, r5  ; XREF OUT: 0x0000DA8E:byte_DA8E
  FFF419AA  D045              mov.w   [r4], [r5]
  FFF419AC  F451              btst    #1, [r5].b
  FFF419AE  FCDB32            scgeu.l r3
  FFF419B1  F471              btst    #1, [r7].b
  FFF419B3  FCDB42            scgeu.l r4
  FFF419B6  5743              or      r4, r3
  FFF419B8  7C03              btst    #0, r3
  FFF419BA  FCE452            bmgeu   #1, [r5].b
  FFF419BD  F55601            btst    #6, 1[r5].b
  FFF419C0  FCDB42            scgeu.l r4
  FFF419C3  F57601            btst    #6, 1[r7].b
  FFF419C6  FCDB32            scgeu.l r3
  FFF419C9  5734              or      r3, r4
  FFF419CB  7C04              btst    #0, r4
  FFF419CD  FCF95201          bmgeu   #6, 1[r5].b
  FFF419D1  FBF284DA0000      mov.l   #byte_DA84, r15  ; XREF OUT: 0x0000DA84:byte_DA84
  FFF419D7  F55301            btst    #3, 1[r5].b
  FFF419DA  FCDB32            scgeu.l r3
  FFF419DD  F57301            btst    #3, 1[r7].b
  FFF419E0  FCDB42            scgeu.l r4
  FFF419E3  58F1              movu.b  [r15], r1
  FFF419E5  5743              or      r4, r3
  FFF419E7  7C03              btst    #0, r3
  FFF419E9  FCED5201          bmgeu   #3, 1[r5].b
  FFF419ED  FDC114            shll    #1, r1, r4
  FFF419F0  6102              cmp     #0, r2
  FFF419F2  FCDB54            scgtu.l r5
  FFF419F5  FB32B875F8FF      mov.l   #byte_FFF875B8, r3; BE32 fn -> 0xFFF41CF0  ; XREF OUT: 0xFFF875B8:byte_FFF875B8
  FFF419FB  4B54              add     r5, r4
  FFF419FD  FE6435            mov.l   [r4, r3], r5
  FFF41A00  EF16              mov.l   r1, r6
  FFF41A02  7F15              jsr     r5
  FFF41A04  EF17              mov.l   r1, r7
  FFF41A06  4761              cmp     r6, r1
  FFF41A08  2013              beq.b   loc_FFF41A1B  ; XREF OUT: 0xFFF41A1B:loc_FFF41A1B
  FFF41A0A  FBF284DA0000      mov.l   #byte_DA84, r15  ; XREF OUT: 0x0000DA84:byte_DA84
  FFF41A10  FB52FCD90000      mov.l   #byte_D9FC, r5  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF41A16  C3F1              mov.b   r1, [r15]
  FFF41A18  F85400            mov.b   #0, [r5]
loc_FFF41A1B:
  ; XREF IN: 0xFFF41A08(Code_Near_Jump)
  FFF41A1B  FB5243CCF9FF      mov.l   #unk_FFF9CC43, r5  ; XREF OUT: 0xFFF9CC43:unk_FFF9CC43
  FFF41A21  FBF2EAD50000      mov.l   #byte_D5EA, r15  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF41A27  FEC154            movu.b  [r1, r5], r4
  FFF41A2A  59F60F            movu.b  0Fh[r15], r6
  FFF41A2D  8304              mov.b   r4, 14h+var_8[sp]
  FFF41A2F  64F6              and     #0Fh, r6
  FFF41A31  F5050C            btst    #5, 14h+var_8[sp].b
  FFF41A34  2030              beq.b   loc_FFF41A64  ; XREF OUT: 0xFFF41A64:loc_FFF41A64
  FFF41A36  39A203            bsr.w   sub_FFF41DD8  ; XREF OUT: 0xFFF41DD8:sub_FFF41DD8
  FFF41A39  6101              cmp     #0, r1
  FFF41A3B  2121              bne.b   loc_FFF41A5C  ; XREF OUT: 0xFFF41A5C:loc_FFF41A5C
  FFF41A3D  FB42C9B10000      mov.l   #byte_B1C9, r4  ; XREF OUT: 0x0000B1C9:byte_B1C9
  FFF41A43  5845              movu.b  [r4], r5
  FFF41A45  6105              cmp     #0, r5
  FFF41A47  2115              bne.b   loc_FFF41A5C  ; XREF OUT: 0xFFF41A5C:loc_FFF41A5C
  FFF41A49  FB52CBB10000      mov.l   #byte_B1CB, r5  ; XREF OUT: 0x0000B1CB:byte_B1CB
  FFF41A4F  F457              btst    #7, [r5].b
  FFF41A51  2013              beq.b   loc_FFF41A64  ; XREF OUT: 0xFFF41A64:loc_FFF41A64
  FFF41A53  6116              cmp     #1, r6
  FFF41A55  17                beq.s   loc_FFF41A5C  ; XREF OUT: 0xFFF41A5C:loc_FFF41A5C
  FFF41A56  6106              cmp     #0, r6
  FFF41A58  14                beq.s   loc_FFF41A5C  ; XREF OUT: 0xFFF41A5C:loc_FFF41A5C
  FFF41A59  6166              cmp     #6, r6
  FFF41A5B  19                bne.s   loc_FFF41A64  ; XREF OUT: 0xFFF41A64:loc_FFF41A64
loc_FFF41A5C:
  ; XREF IN: 0xFFF41A3B(Code_Near_Jump), 0xFFF41A47(Code_Near_Jump), 0xFFF41A55(Code_Near_Jump), 0xFFF41A58(Code_Near_Jump)
  FFF41A5C  B305              movu.b  14h+var_8[sp], r5
  FFF41A5E  7625E900          and     #0E9h, r5
  FFF41A62  8305              mov.b   r5, 14h+var_8[sp]
loc_FFF41A64:
  ; XREF IN: 0xFFF41A34(Code_Near_Jump), 0xFFF41A51(Code_Near_Jump), 0xFFF41A5B(Code_Near_Jump)
  FFF41A64  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF41A6A  C45010            mov.b   [r5], 14h+var_4[sp]
  FFF41A6D  6147              cmp     #4, r7
  FFF41A6F  2914              blt.b   loc_FFF41A83  ; XREF OUT: 0xFFF41A83:loc_FFF41A83
  FFF41A71  6167              cmp     #6, r7
  FFF41A73  2A10              bgt.b   loc_FFF41A83  ; XREF OUT: 0xFFF41A83:loc_FFF41A83
  FFF41A75  F50410            btst    #4, 14h+var_4[sp].b
  FFF41A78  1C                bne.s   loc_FFF41A7C  ; XREF OUT: 0xFFF41A7C:loc_FFF41A7C
  FFF41A79  F10C0C            bclr    #4, 14h+var_8[sp].b
loc_FFF41A7C:
  ; XREF IN: 0xFFF41A78(Code_Near_Jump)
  FFF41A7C  F50210            btst    #2, 14h+var_4[sp].b
  FFF41A7F  1C                bne.s   loc_FFF41A83  ; XREF OUT: 0xFFF41A83:loc_FFF41A83
  FFF41A80  F10A0C            bclr    #2, 14h+var_8[sp].b
loc_FFF41A83:
  ; XREF IN: 0xFFF41A6F(Code_Near_Jump), 0xFFF41A73(Code_Near_Jump), 0xFFF41A7F(Code_Near_Jump)
  FFF41A83  B303              movu.b  14h+var_8[sp], r3
  FFF41A85  450310            cmp     14h+var_4[sp], r3
  FFF41A88  3AE201            beq.w   loc_FFF41C6A  ; XREF OUT: 0xFFF41C6A:loc_FFF41C6A
  FFF41A8B  C1050C            mov.b   14h+var_8[sp], [r5]
  FFF41A8E  6107              cmp     #0, r7
  FFF41A90  211D              bne.b   loc_FFF41AAD  ; XREF OUT: 0xFFF41AAD:loc_FFF41AAD
  FFF41A92  05AE4CFF          bsr.a   sub_FFF36740  ; XREF OUT: 0xFFF36740:sub_FFF36740
  FFF41A96  FB5284070000      mov.l   #byte_784, r5  ; XREF OUT: 0x00000784:byte_784
  FFF41A9C  A859              mov.l   4[r5], r1
  FFF41A9E  FB5294070000      mov.l   #byte_794, r5  ; XREF OUT: 0x00000794:byte_794
  FFF41AA4  06855101          cmp     4[r5].l, r1
  FFF41AA8  15                beq.s   loc_FFF41AAD  ; XREF OUT: 0xFFF41AAD:loc_FFF41AAD
  FFF41AA9  05944AFF          bsr.a   sub_FFF3653D  ; XREF OUT: 0xFFF3653D:sub_FFF3653D
loc_FFF41AAD:
  ; XREF IN: 0xFFF41A90(Code_Near_Jump), 0xFFF41AA8(Code_Near_Jump)
  FFF41AAD  FB62ABD50000      mov.l   #byte_D5AB, r6  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF41AB3  F066              bset    #6, [r6].b
  FFF41AB5  F5040C            btst    #4, 14h+var_8[sp].b
  FFF41AB8  FCDB42            scgeu.l r4
  FFF41ABB  EF43              mov.l   r4, r3
  FFF41ABD  F50410            btst    #4, 14h+var_4[sp].b
  FFF41AC0  FCDB42            scgeu.l r4
  FFF41AC3  F065              bset    #5, [r6].b
  FFF41AC5  4743              cmp     r4, r3
  FFF41AC7  13                beq.s   loc_FFF41ACA  ; XREF OUT: 0xFFF41ACA:loc_FFF41ACA
  FFF41AC8  F064              bset    #4, [r6].b
loc_FFF41ACA:
  ; XREF IN: 0xFFF41AC7(Code_Near_Jump)
  FFF41ACA  F5060C            btst    #6, 14h+var_8[sp].b
  FFF41ACD  FCDB42            scgeu.l r4
  FFF41AD0  EF42              mov.l   r4, r2
  FFF41AD2  EF43              mov.l   r4, r3
  FFF41AD4  F50610            btst    #6, 14h+var_4[sp].b
  FFF41AD7  FCDB42            scgeu.l r4
  FFF41ADA  4743              cmp     r4, r3
  FFF41ADC  2019              beq.b   loc_FFF41AF5  ; XREF OUT: 0xFFF41AF5:loc_FFF41AF5
  FFF41ADE  6102              cmp     #0, r2
  FFF41AE0  2013              beq.b   loc_FFF41AF3  ; XREF OUT: 0xFFF41AF3:loc_FFF41AF3
  FFF41AE2  05D53BFF          bsr.a   sub_FFF356B7  ; XREF OUT: 0xFFF356B7:sub_FFF356B7
  FFF41AE6  75517A            cmp     #7Ah, r1 ; 'z'
  FFF41AE9  290A              blt.b   loc_FFF41AF3  ; XREF OUT: 0xFFF41AF3:loc_FFF41AF3
  FFF41AEB  FB42A9D50000      mov.l   #byte_D5A9, r4  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF41AF1  F040              bset    #0, [r4].b
loc_FFF41AF3:
  ; XREF IN: 0xFFF41AE0(Code_Near_Jump), 0xFFF41AE9(Code_Near_Jump)
  FFF41AF3  F064              bset    #4, [r6].b
loc_FFF41AF5:
  ; XREF IN: 0xFFF41ADC(Code_Near_Jump)
  FFF41AF5  F5070C            btst    #7, 14h+var_8[sp].b
  FFF41AF8  FCDB42            scgeu.l r4
  FFF41AFB  EF42              mov.l   r4, r2
  FFF41AFD  EF43              mov.l   r4, r3
  FFF41AFF  F50710            btst    #7, 14h+var_4[sp].b
  FFF41B02  FCDB42            scgeu.l r4
  FFF41B05  FC3743            xor     r4, r3
  FFF41B08  3A6201            beq.w   loc_FFF41C6A  ; XREF OUT: 0xFFF41C6A:loc_FFF41C6A
  FFF41B0B  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF41B11  7C02              btst    #0, r2
  FFF41B13  FCFC42            bmgeu   #7, [r4].b
  FFF41B16  6102              cmp     #0, r2
  FFF41B18  3AE000            beq.w   loc_FFF41BF8  ; XREF OUT: 0xFFF41BF8:loc_FFF41BF8
  FFF41B1B  FB4282DA0000      mov.l   #byte_DA82, r4  ; XREF OUT: 0x0000DA82:byte_DA82
  FFF41B21  F446              btst    #6, [r4].b
  FFF41B23  2115              bne.b   loc_FFF41B38  ; XREF OUT: 0xFFF41B38:loc_FFF41B38
  FFF41B25  F444              btst    #4, [r4].b
  FFF41B27  2111              bne.b   loc_FFF41B38  ; XREF OUT: 0xFFF41B38:loc_FFF41B38
  FFF41B29  F443              btst    #3, [r4].b
  FFF41B2B  210D              bne.b   loc_FFF41B38  ; XREF OUT: 0xFFF41B38:loc_FFF41B38
  FFF41B2D  F442              btst    #2, [r4].b
  FFF41B2F  19                bne.s   loc_FFF41B38  ; XREF OUT: 0xFFF41B38:loc_FFF41B38
  FFF41B30  F54401            btst    #4, 1[r4].b
  FFF41B33  1D                bne.s   loc_FFF41B38  ; XREF OUT: 0xFFF41B38:loc_FFF41B38
  FFF41B34  F54201            btst    #2, 1[r4].b
  FFF41B37  15                beq.s   loc_FFF41B3C  ; XREF OUT: 0xFFF41B3C:loc_FFF41B3C
loc_FFF41B38:
  ; XREF IN: 0xFFF41B23(Code_Near_Jump), 0xFFF41B27(Code_Near_Jump), 0xFFF41B2B(Code_Near_Jump), 0xFFF41B2F(Code_Near_Jump), 0xFFF41B33(Code_Near_Jump)
  FFF41B38  051B85FC          bsr.a   sub_FFF0A053  ; XREF OUT: 0xFFF0A053:sub_FFF0A053
loc_FFF41B3C:
  ; XREF IN: 0xFFF41B37(Code_Near_Jump)
  FFF41B3C  6601              mov.l   #0, r1
  FFF41B3E  0542D1FD          bsr.a   sub_FFF1EC80  ; XREF OUT: 0xFFF1EC80:sub_FFF1EC80
  FFF41B42  05B61DFE          bsr.a   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
  FFF41B46  0591DAFD          bsr.a   sub_FFF1F5D7  ; XREF OUT: 0xFFF1F5D7:sub_FFF1F5D7
  FFF41B4A  05170BFE          bsr.a   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF41B4E  059C0BFE          bsr.a   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF41B52  058591FF          bsr.a   sub_FFF3ACD7  ; XREF OUT: 0xFFF3ACD7:sub_FFF3ACD7
  FFF41B56  053586FF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF41B5A  05490800          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF41B5E  05802A00          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF41B62  6101              cmp     #0, r1
  FFF41B64  201A              beq.b   loc_FFF41B7E  ; XREF OUT: 0xFFF41B7E:loc_FFF41B7E
  FFF41B66  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF41B6C  593489            movu.b  89h[r3], r4
  FFF41B6F  6124              cmp     #2, r4
  FFF41B71  200D              beq.b   loc_FFF41B7E  ; XREF OUT: 0xFFF41B7E:loc_FFF41B7E
  FFF41B73  FB5291DA0000      mov.l   #byte_DA91, r5  ; XREF OUT: 0x0000DA91:byte_DA91
  FFF41B79  F85400            mov.b   #0, [r5]
  FFF41B7C  2E13              bra.b   loc_FFF41B8F  ; XREF OUT: 0xFFF41B8F:loc_FFF41B8F
loc_FFF41B7E:
  ; XREF IN: 0xFFF41B64(Code_Near_Jump), 0xFFF41B71(Code_Near_Jump)
  FFF41B7E  FB5291DA0000      mov.l   #byte_DA91, r5  ; XREF OUT: 0x0000DA91:byte_DA91
  FFF41B84  F85401            mov.b   #1, [r5]
  FFF41B87  0549BEFF          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
  FFF41B8B  0553BEFF          bsr.a   sub_FFF3D9DE  ; XREF OUT: 0xFFF3D9DE:sub_FFF3D9DE
loc_FFF41B8F:
  ; XREF IN: 0xFFF41B7C(Code_Near_Jump)
  FFF41B8F  050C3DFC          bsr.a   sub_FFF0589B  ; XREF OUT: 0xFFF0589B:sub_FFF0589B
  FFF41B93  05122FFF          bsr.a   sub_FFF34AA5  ; XREF OUT: 0xFFF34AA5:sub_FFF34AA5
  FFF41B97  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF41B9D  B959              movu.w  0Ah[r5], r1
  FFF41B9F  755124            cmp     #24h, r1 ; '$'
  FFF41BA2  2B0A              ble.b   loc_FFF41BAC  ; XREF OUT: 0xFFF41BAC:loc_FFF41BAC
  FFF41BA4  058FA2FF          bsr.a   sub_FFF3BE33  ; XREF OUT: 0xFFF3BE33:sub_FFF3BE33
  FFF41BA8  6101              cmp     #0, r1
  FFF41BAA  2018              beq.b   loc_FFF41BC2  ; XREF OUT: 0xFFF41BC2:loc_FFF41BC2
loc_FFF41BAC:
  ; XREF IN: 0xFFF41BA2(Code_Near_Jump)
  FFF41BAC  05087102          bsr.a   sub_FFF68CB4  ; XREF OUT: 0xFFF68CB4:sub_FFF68CB4
  FFF41BB0  6101              cmp     #0, r1
  FFF41BB2  200C              beq.b   loc_FFF41BBE  ; XREF OUT: 0xFFF41BBE:loc_FFF41BBE
  FFF41BB4  FB528DDA0000      mov.l   #byte_DA8D, r5  ; XREF OUT: 0x0000DA8D:byte_DA8D
  FFF41BBA  F85401            mov.b   #1, [r5]
  FFF41BBD  0D                bra.s   loc_FFF41BC2  ; XREF OUT: 0xFFF41BC2:loc_FFF41BC2
loc_FFF41BBE:
  ; XREF IN: 0xFFF41BB2(Code_Near_Jump)
  FFF41BBE  0560A7FF          bsr.a   sub_FFF3C31E  ; XREF OUT: 0xFFF3C31E:sub_FFF3C31E
loc_FFF41BC2:
  ; XREF IN: 0xFFF41BAA(Code_Near_Jump), 0xFFF41BBD(Code_Near_Jump)
  FFF41BC2  0559A9FF          bsr.a   sub_FFF3C51B  ; XREF OUT: 0xFFF3C51B:sub_FFF3C51B
  FFF41BC6  6601              mov.l   #0, r1
  FFF41BC8  0502AE00          bsr.a   sub_FFF4C9CA  ; XREF OUT: 0xFFF4C9CA:sub_FFF4C9CA
  FFF41BCC  0567BA00          bsr.a   sub_FFF4D633  ; XREF OUT: 0xFFF4D633:sub_FFF4D633
  FFF41BD0  051CA302          bsr.a   sub_FFF6BEEC  ; XREF OUT: 0xFFF6BEEC:sub_FFF6BEEC
  FFF41BD4  FBF2EAD50000      mov.l   #byte_D5EA, r15  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF41BDA  59F408            movu.b  8[r15], r4
  FFF41BDD  64F4              and     #0Fh, r4
  FFF41BDF  6184              cmp     #8, r4
  FFF41BE1  1D                bne.s   loc_FFF41BE6  ; XREF OUT: 0xFFF41BE6:loc_FFF41BE6
  FFF41BE2  0536D700          bsr.a   sub_FFF4F318  ; XREF OUT: 0xFFF4F318:sub_FFF4F318
loc_FFF41BE6:
  ; XREF IN: 0xFFF41BE1(Code_Near_Jump)
  FFF41BE6  0555FEFC          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF41BEA  058641FC          bsr.a   sub_FFF05D70  ; XREF OUT: 0xFFF05D70:sub_FFF05D70
  FFF41BEE  057A1B00          bsr.a   sub_FFF43768  ; XREF OUT: 0xFFF43768:sub_FFF43768
  FFF41BF2  051E51FF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF41BF6  2E4E              bra.b   loc_FFF41C44  ; XREF OUT: 0xFFF41C44:loc_FFF41C44
loc_FFF41BF8:
  ; XREF IN: 0xFFF41B18(Code_Near_Jump)
  FFF41BF8  6601              mov.l   #0, r1
  FFF41BFA  0586D0FD          bsr.a   sub_FFF1EC80  ; XREF OUT: 0xFFF1EC80:sub_FFF1EC80
  FFF41BFE  05FA1CFE          bsr.a   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
  FFF41C02  055F0AFE          bsr.a   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF41C06  05E40AFE          bsr.a   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF41C0A  6611              mov.l   #1, r1
  FFF41C0C  053058FF          bsr.a   sub_FFF3743C  ; XREF OUT: 0xFFF3743C:sub_FFF3743C
  FFF41C10  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF41C16  B959              movu.w  0Ah[r5], r1
  FFF41C18  755124            cmp     #24h, r1 ; '$'
  FFF41C1B  2B0D              ble.b   loc_FFF41C28  ; XREF OUT: 0xFFF41C28:loc_FFF41C28
  FFF41C1D  054FA2FF          bsr.a   sub_FFF3BE6C  ; XREF OUT: 0xFFF3BE6C:sub_FFF3BE6C
  FFF41C21  6111              cmp     #1, r1
  FFF41C23  1D                bne.s   loc_FFF41C28  ; XREF OUT: 0xFFF41C28:loc_FFF41C28
  FFF41C24  054BA3FF          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF41C28:
  ; XREF IN: 0xFFF41C1B(Code_Near_Jump), 0xFFF41C23(Code_Near_Jump)
  FFF41C28  FB5291DA0000      mov.l   #byte_DA91, r5  ; XREF OUT: 0x0000DA91:byte_DA91
  FFF41C2E  5854              movu.b  [r5], r4
  FFF41C30  6104              cmp     #0, r4
  FFF41C32  11                beq.s   loc_FFF41C3B  ; XREF OUT: 0xFFF41C3B:loc_FFF41C3B
  FFF41C33  059DBDFF          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
  FFF41C37  05A7BDFF          bsr.a   sub_FFF3D9DE  ; XREF OUT: 0xFFF3D9DE:sub_FFF3D9DE
loc_FFF41C3B:
  ; XREF IN: 0xFFF41C32(Code_Near_Jump)
  FFF41C3B  FB528DDA0000      mov.l   #byte_DA8D, r5  ; XREF OUT: 0x0000DA8D:byte_DA8D
  FFF41C41  F85400            mov.b   #0, [r5]
loc_FFF41C44:
  ; XREF IN: 0xFFF41BF6(Code_Near_Jump)
  FFF41C44  0594CCFF          bsr.a   sub_FFF3E8D8  ; XREF OUT: 0xFFF3E8D8:sub_FFF3E8D8
  FFF41C48  05ECCCFF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF41C4C  05C6CDFF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF41C50  05DCD0FF          bsr.a   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF41C54  05D952FC          bsr.a   sub_FFF06F2D  ; XREF OUT: 0xFFF06F2D:sub_FFF06F2D
  FFF41C58  6601              mov.l   #0, r1
  FFF41C5A  0530D6FF          bsr.a   sub_FFF3F28A  ; XREF OUT: 0xFFF3F28A:sub_FFF3F28A
  FFF41C5E  05B3D8FF          bsr.a   sub_FFF3F511  ; XREF OUT: 0xFFF3F511:sub_FFF3F511
  FFF41C62  5864              movu.b  [r6], r4
  FFF41C64  7634F000          or      #0F0h, r4
  FFF41C68  C364              mov.b   r4, [r6]
loc_FFF41C6A:
  ; XREF IN: 0xFFF41A88(Code_Near_Jump), 0xFFF41B08(Code_Near_Jump)
  FFF41C6A  FB528DDA0000      mov.l   #byte_DA8D, r5  ; XREF OUT: 0x0000DA8D:byte_DA8D
  FFF41C70  5854              movu.b  [r5], r4
  FFF41C72  6114              cmp     #1, r4
  FFF41C74  2117              bne.b   loc_FFF41C8B  ; XREF OUT: 0xFFF41C8B:loc_FFF41C8B
  FFF41C76  053E7002          bsr.a   sub_FFF68CB4  ; XREF OUT: 0xFFF68CB4:sub_FFF68CB4
  FFF41C7A  6101              cmp     #0, r1
  FFF41C7C  210F              bne.b   loc_FFF41C8B  ; XREF OUT: 0xFFF41C8B:loc_FFF41C8B
  FFF41C7E  FB528DDA0000      mov.l   #byte_DA8D, r5  ; XREF OUT: 0x0000DA8D:byte_DA8D
  FFF41C84  F85400            mov.b   #0, [r5]
  FFF41C87  0597A6FF          bsr.a   sub_FFF3C31E  ; XREF OUT: 0xFFF3C31E:sub_FFF3C31E
loc_FFF41C8B:
  ; XREF IN: 0xFFF41C74(Code_Near_Jump), 0xFFF41C7C(Code_Near_Jump)
  FFF41C8B  0540E900          bsr.a   sub_FFF505CB  ; XREF OUT: 0xFFF505CB:sub_FFF505CB
  FFF41C8F  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF41C95  F447              btst    #7, [r4].b
  FFF41C97  15                beq.s   loc_FFF41C9C  ; XREF OUT: 0xFFF41C9C:loc_FFF41C9C
  FFF41C98  05F02900          bsr.a   sub_FFF44688  ; XREF OUT: 0xFFF44688:sub_FFF44688
loc_FFF41C9C:
  ; XREF IN: 0xFFF41C97(Code_Near_Jump)
  FFF41C9C  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF41CA2  6606              mov.l   #0, r6
  FFF41CA4  F455              btst    #5, [r5].b
  FFF41CA6  2016              beq.b   loc_FFF41CBC  ; XREF OUT: 0xFFF41CBC:loc_FFF41CBC
  FFF41CA8  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF41CAE  5835              movu.b  [r3], r5
  FFF41CB0  6105              cmp     #0, r5
  FFF41CB2  12                beq.s   loc_FFF41CBC  ; XREF OUT: 0xFFF41CBC:loc_FFF41CBC
  FFF41CB3  05E1D9FF          bsr.a   sub_FFF3F694  ; XREF OUT: 0xFFF3F694:sub_FFF3F694
  FFF41CB7  6101              cmp     #0, r1
  FFF41CB9  1B                bne.s   loc_FFF41CBC  ; XREF OUT: 0xFFF41CBC:loc_FFF41CBC
  FFF41CBA  6616              mov.l   #1, r6
loc_FFF41CBC:
  ; XREF IN: 0xFFF41CA6(Code_Near_Jump), 0xFFF41CB2(Code_Near_Jump), 0xFFF41CB9(Code_Near_Jump)
  FFF41CBC  FB52ACD50000      mov.l   #byte_D5AC, r5  ; XREF OUT: 0x0000D5AC:byte_D5AC
  FFF41CC2  F452              btst    #2, [r5].b
  FFF41CC4  FCDB32            scgeu.l r3
  FFF41CC7  4763              cmp     r6, r3
  FFF41CC9  200F              beq.b   loc_FFF41CD8  ; XREF OUT: 0xFFF41CD8:loc_FFF41CD8
  FFF41CCB  7C06              btst    #0, r6
  FFF41CCD  FCE852            bmgeu   #2, [r5].b
  FFF41CD0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF41CD6  F056              bset    #6, [r5].b
loc_FFF41CD8:
  ; XREF IN: 0xFFF41CC9(Code_Near_Jump)
  FFF41CD8  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF41CDE  F447              btst    #7, [r4].b
  FFF41CE0  15                beq.s   loc_FFF41CE5  ; XREF OUT: 0xFFF41CE5:loc_FFF41CE5
  FFF41CE1  052F50FF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
loc_FFF41CE5:
  ; XREF IN: 0xFFF41CE0(Code_Near_Jump)
  FFF41CE5  392001            bsr.w   sub_FFF41E05  ; XREF OUT: 0xFFF41E05:sub_FFF41E05
  FFF41CE8  710014            add     #14h, sp, sp
  FFF41CEB  6F68              popm    r6-r8
  FFF41CED  38EB01            bra.w   loc_FFF41ED8  ; XREF OUT: 0xFFF41ED8:loc_FFF41ED8
; --- Chunk 0xFFF41ED8..0xFFF41F9C ---
loc_FFF41ED8:
  ; XREF IN: 0xFFF41CED(Code_Near_Jump)
  FFF41ED8  6E69              pushm   r6-r9
  FFF41EDA  6040              sub     #4, sp
  FFF41EDC  054C1B00          bsr.a   sub_FFF43A28  ; XREF OUT: 0xFFF43A28:sub_FFF43A28
  FFF41EE0  6C41              shll    #4, r1
  FFF41EE2  FB42D473F8FF      mov.l   #unk_FFF873D4, r4  ; XREF OUT: 0xFFF873D4:unk_FFF873D4
  FFF41EE8  6608              mov.l   #0, r8
  FFF41EEA  FEC146            movu.b  [r1, r4], r6
  FFF41EED  EF01              mov.l   sp, r1
  FFF41EEF  6633              mov.l   #3, r3
  FFF41EF1  EF82              mov.l   r8, r2
  FFF41EF3  7F88              sstr.b
  FFF41EF5  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF41EFB  EF87              mov.l   r8, r7
  FFF41EFD  F456              btst    #6, [r5].b
  FFF41EFF  17                beq.s   loc_FFF41F06  ; XREF OUT: 0xFFF41F06:loc_FFF41F06
  FFF41F00  6618              mov.l   #1, r8
  FFF41F02  FE0608            mov.b   r8, [r6, sp]
  FFF41F05  0E                bra.s   loc_FFF41F0B  ; XREF OUT: 0xFFF41F0B:loc_FFF41F0B
loc_FFF41F06:
  ; XREF IN: 0xFFF41EFF(Code_Near_Jump)
  FFF41F06  F454              btst    #4, [r5].b
  FFF41F08  13                beq.s   loc_FFF41F0B  ; XREF OUT: 0xFFF41F0B:loc_FFF41F0B
  FFF41F09  6617              mov.l   #1, r7
loc_FFF41F0B:
  ; XREF IN: 0xFFF41F05(Code_Near_Jump), 0xFFF41F08(Code_Near_Jump)
  FFF41F0B  FB9289DA0000      mov.l   #byte_DA89, r9  ; XREF OUT: 0x0000DA89:byte_DA89
  FFF41F11  EF02              mov.l   sp, r2
  FFF41F13  EF91              mov.l   r9, r1
  FFF41F15  6633              mov.l   #3, r3
  FFF41F17  05E49603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF41F1B  6101              cmp     #0, r1
  FFF41F1D  210C              bne.b   loc_FFF41F29  ; XREF OUT: 0xFFF41F29:loc_FFF41F29
  FFF41F1F  FB328CDA0000      mov.l   #byte_DA8C, r3  ; XREF OUT: 0x0000DA8C:byte_DA8C
  FFF41F25  4437              cmp     [r3], r7
  FFF41F27  2072              beq.b   loc_FFF41F99  ; XREF OUT: 0xFFF41F99:loc_FFF41F99
loc_FFF41F29:
  ; XREF IN: 0xFFF41F1D(Code_Near_Jump)
  FFF41F29  FEC604            movu.b  [r6, sp], r4
  FFF41F2C  6104              cmp     #0, r4
  FFF41F2E  200C              beq.b   loc_FFF41F3A  ; XREF OUT: 0xFFF41F3A:loc_FFF41F3A
  FFF41F30  FEC695            movu.b  [r6, r9], r5
  FFF41F33  6105              cmp     #0, r5
  FFF41F35  1D                bne.s   loc_FFF41F3A  ; XREF OUT: 0xFFF41F3A:loc_FFF41F3A
  FFF41F36  6621              mov.l   #2, r1
  FFF41F38  2E0F              bra.b   loc_FFF41F47  ; XREF OUT: 0xFFF41F47:loc_FFF41F47
loc_FFF41F3A:
  ; XREF IN: 0xFFF41F2E(Code_Near_Jump), 0xFFF41F35(Code_Near_Jump)
  FFF41F3A  6104              cmp     #0, r4
  FFF41F3C  2116              bne.b   loc_FFF41F52  ; XREF OUT: 0xFFF41F52:loc_FFF41F52
  FFF41F3E  FEC695            movu.b  [r6, r9], r5
  FFF41F41  6651              mov.l   #5, r1
  FFF41F43  6105              cmp     #0, r5
  FFF41F45  200D              beq.b   loc_FFF41F52  ; XREF OUT: 0xFFF41F52:loc_FFF41F52
loc_FFF41F47:
  ; XREF IN: 0xFFF41F38(Code_Near_Jump)
  FFF41F47  054C77FD          bsr.a   sub_FFF19693  ; XREF OUT: 0xFFF19693:sub_FFF19693
  FFF41F4B  754131            mov.l   #31h, r1 ; '1'
  FFF41F4E  055FE5FF          bsr.a   sub_FFF404AD  ; XREF OUT: 0xFFF404AD:sub_FFF404AD
loc_FFF41F52:
  ; XREF IN: 0xFFF41F3C(Code_Near_Jump), 0xFFF41F45(Code_Near_Jump)
  FFF41F52  EF91              mov.l   r9, r1
  FFF41F54  EF02              mov.l   sp, r2
  FFF41F56  6633              mov.l   #3, r3
  FFF41F58  7F8F              smovf
  FFF41F5A  FB328CDA0000      mov.l   #byte_DA8C, r3  ; XREF OUT: 0x0000DA8C:byte_DA8C
  FFF41F60  C337              mov.b   r7, [r3]
  FFF41F62  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
loc_FFF41F67:
  ; XREF IN: 0xFFF41F6D(Code_Near_Jump)
  FFF41F67  F5407B            btst    #0, 7Bh[r4].b
  FFF41F6A  FCDB52            scgeu.l r5
  FFF41F6D  20FA              beq.b   loc_FFF41F67  ; XREF OUT: 0xFFF41F67:loc_FFF41F67
  FFF41F6F  FB5E0CC008        mov.l   #byte_8C00C, r5  ; XREF OUT: 0x0008C00C:byte_8C00C
  FFF41F74  7C08              btst    #0, r8
  FFF41F76  FCE95220          bmgeu   #2, 20h[r5].b
  FFF41F7A  F400              btst    #0, [sp].b
  FFF41F7C  FCED5220          bmgeu   #3, 20h[r5].b
  FFF41F80  F50001            btst    #0, 8+var_7[sp].b
  FFF41F83  FCF15220          bmgeu   #4, 20h[r5].b
  FFF41F87  F50002            btst    #0, 8+var_6[sp].b
  FFF41F8A  FCF55220          bmgeu   #5, 20h[r5].b
  FFF41F8E  FB5E11C008        mov.l   #byte_8C011, r5  ; XREF OUT: 0x0008C011:byte_8C011
  FFF41F93  7C07              btst    #0, r7
  FFF41F95  FCED5220          bmgeu   #3, 20h[r5].b
loc_FFF41F99:
  ; XREF IN: 0xFFF41F27(Code_Near_Jump)
  FFF41F99  3F6905            rtsd    #14h, r6-r9
