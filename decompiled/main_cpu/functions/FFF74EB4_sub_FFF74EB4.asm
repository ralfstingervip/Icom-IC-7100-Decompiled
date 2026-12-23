; ============================================================================
; Function: sub_FFF74EB4
; Address:  0xFFF74EB4 - 0xFFF751DB (size=807 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF752A1 (sub_FFF751DB) [Code_Near_Call]
;   <- 0xFFF75566 (sub_FFF754AE) [Code_Near_Call]
; Callees (17):
;   -> 0xFFF71DA8 (sub_FFF71DA8) [Code_Near_Call]
;   -> 0xFFF778DB (sub_FFF778DB) [Code_Near_Call]
;   -> 0xFFF73D10 (sub_FFF73D10) [Code_Near_Call]
;   -> 0xFFF73C46 (sub_FFF73C46) [Code_Near_Call]
;   -> 0xFFF7476F (sub_FFF7476F) [Code_Near_Call]
;   -> 0xFFF77479 (sub_FFF77479) [Code_Near_Call]
;   -> 0xFFF7420A (sub_FFF7420A) [Code_Near_Call]
;   -> 0xFFF774A0 (sub_FFF774A0) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF72CBC (sub_FFF72CBC) [Code_Near_Call]
;   -> 0xFFF724C0 (sub_FFF724C0) [Code_Near_Call]
;   -> 0xFFF74BA4 (sub_FFF74BA4) [Code_Near_Call]
;   -> 0xFFF72E94 (sub_FFF72E94) [Code_Near_Call]
;   -> 0xFFF72526 (sub_FFF72526) [Code_Near_Call]
;   -> 0xFFF724AE (sub_FFF724AE) [Code_Near_Call]
; ============================================================================

sub_FFF74EB4:
  ; XREF IN: 0xFFF752A1(Code_Near_Call), 0xFFF75566(Code_Near_Call)
  FFF74EB4  6E6D              pushm   r6-r13
  FFF74EB6  710090            add     #-70h, sp, sp
  FFF74EB9  A68C              mov.l   r4, 70h+var_4[sp]
  FFF74EBB  FB42D42B0000      mov.l   #byte_2BD4, r4  ; XREF OUT: 0x00002BD4:byte_2BD4
  FFF74EC1  EC45              mov.l   [r4], r5
  FFF74EC3  660C              mov.l   #0, r12
  FFF74EC5  EF3B              mov.l   r3, r11
  FFF74EC7  EF28              mov.l   r2, r8
  FFF74EC9  A681              mov.l   r1, 70h+var_8[sp]
  FFF74ECB  E70C17            mov.l   r12, 70h+var_14[sp]
  FFF74ECE  F90218FFFFFF7F    mov.l   #7FFFFFFFh, 70h+var_10[sp]
  FFF74ED5  3E8900            mov.l   #0, 70h+var_C[sp]
  FFF74ED8  6105              cmp     #0, r5
  FFF74EDA  1C                bne.s   loc_FFF74EDE  ; XREF OUT: 0xFFF74EDE:loc_FFF74EDE
  FFF74EDB  39CDCE            bsr.w   sub_FFF71DA8  ; XREF OUT: 0xFFF71DA8:sub_FFF71DA8
loc_FFF74EDE:
  ; XREF IN: 0xFFF74EDA(Code_Near_Jump)
  FFF74EDE  6603              mov.l   #0, r3
  FFF74EE0  AE81              mov.l   70h+var_8[sp], r1
  FFF74EE2  6644              mov.l   #4, r4
  FFF74EE4  EF32              mov.l   r3, r2
  FFF74EE6  05F52900          bsr.a   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF74EEA  6101              cmp     #0, r1
  FFF74EEC  10                beq.s   loc_FFF74EF4  ; XREF OUT: 0xFFF74EF4:loc_FFF74EF4
  FFF74EED  FB6AFFB9          mov.l   #-4601h, r6
  FFF74EF1  388502            bra.w   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF74EF4:
  ; XREF IN: 0xFFF74EEC(Code_Near_Jump)
  FFF74EF4  FB22DBF7F9FF      mov.l   #asc_FFF9F7DB, r2; "."  ; XREF OUT: 0xFFF9F7DB:asc_FFF9F7DB
  FFF74EFA  FB36FF            mov.l   #-1, r3
  FFF74EFD  EFB1              mov.l   r11, r1
  FFF74EFF  7F83              scmpu
  FFF74F01  3A7102            beq.w   loc_FFF75172  ; XREF OUT: 0xFFF75172:loc_FFF75172
  FFF74F04  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF74F0A  FB36FF            mov.l   #-1, r3
  FFF74F0D  EFB1              mov.l   r11, r1
  FFF74F0F  7F83              scmpu
  FFF74F11  3A6102            beq.w   loc_FFF75172  ; XREF OUT: 0xFFF75172:loc_FFF75172
  FFF74F14  EFB1              mov.l   r11, r1
  FFF74F16  39FAED            bsr.w   sub_FFF73D10  ; XREF OUT: 0xFFF73D10:sub_FFF73D10
  FFF74F19  711600            add     #0, r1, r6
  FFF74F1C  2805              bge.b   loc_FFF74F21  ; XREF OUT: 0xFFF74F21:loc_FFF74F21
  FFF74F1E  385802            bra.w   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF74F21:
  ; XREF IN: 0xFFF74F1C(Code_Near_Jump)
  FFF74F21  755680            cmp     #-80h, r6
  FFF74F24  2B09              ble.b   loc_FFF74F2D  ; XREF OUT: 0xFFF74F2D:loc_FFF74F2D
  FFF74F26  FB6AF4B9          mov.l   #-460Ch, r6
  FFF74F2A  384C02            bra.w   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF74F2D:
  ; XREF IN: 0xFFF74F24(Code_Near_Jump)
  FFF74F2D  EF02              mov.l   sp, r2
  FFF74F2F  EFB1              mov.l   r11, r1
  FFF74F31  3915ED            bsr.w   sub_FFF73C46  ; XREF OUT: 0xFFF73C46:sub_FFF73C46
  FFF74F34  EF17              mov.l   r1, r7
  FFF74F36  710110            add     #70h+var_60, sp, r1
  FFF74F39  EF02              mov.l   sp, r2
  FFF74F3B  FB36FF            mov.l   #-1, r3
  FFF74F3E  7F87              smovu
  FFF74F40  ED0F2A            mov.l   70h+arg_14[sp], r15
  FFF74F43  EDF501            mov.l   4[r15], r5
  FFF74F46  6105              cmp     #0, r5
  FFF74F48  201C              beq.b   loc_FFF74F64  ; XREF OUT: 0xFFF74F64:loc_FFF74F64
  FFF74F4A  710210            add     #70h+var_60, sp, r2
  FFF74F4D  FB36FF            mov.l   #-1, r3
  FFF74F50  EFB1              mov.l   r11, r1
  FFF74F52  7F83              scmpu
  FFF74F54  2010              beq.b   loc_FFF74F64  ; XREF OUT: 0xFFF74F64:loc_FFF74F64
  FFF74F56  ED0F2A            mov.l   70h+arg_14[sp], r15
  FFF74F59  EF02              mov.l   sp, r2
  FFF74F5B  EDF301            mov.l   4[r15], r3
  FFF74F5E  710110            add     #70h+var_60, sp, r1
  FFF74F61  390EF8            bsr.w   sub_FFF7476F  ; XREF OUT: 0xFFF7476F:sub_FFF7476F
loc_FFF74F64:
  ; XREF IN: 0xFFF74F48(Code_Near_Jump), 0xFFF74F54(Code_Near_Jump)
  FFF74F64  62C6              add     #0Ch, r6
  FFF74F66  FD74860D          div     #0Dh, r6
  FFF74F6A  716501            add     #1, r6, r5
  FFF74F6D  6C55              shll    #5, r5
  FFF74F6F  6107              cmp     #0, r7
  FFF74F71  1C                bne.s   loc_FFF74F75  ; XREF OUT: 0xFFF74F75:loc_FFF74F75
  FFF74F72  754520            mov.l   #20h, r5 ; ' '
loc_FFF74F75:
  ; XREF IN: 0xFFF74F71(Code_Near_Jump)
  FFF74F75  EF81              mov.l   r8, r1
  FFF74F77  EF5D              mov.l   r5, r13
  FFF74F79  05002500          bsr.a   sub_FFF77479  ; XREF OUT: 0xFFF77479:sub_FFF77479
  FFF74F7D  ED8502            mov.l   8[r8], r5
  FFF74F80  ED022A            mov.l   70h+arg_14[sp], r2
  FFF74F83  6215              add     #1, r5
  FFF74F85  E78502            mov.l   r5, 8[r8]
  FFF74F88  710120            add     #70h+var_50, sp, r1
  FFF74F8B  754338            mov.l   #38h, r3 ; '8'
  FFF74F8E  661C              mov.l   #1, r12
  FFF74F90  7F8F              smovf
  FFF74F92  710520            add     #70h+var_50, sp, r5
  FFF74F95  3E0B00            mov.l   #0, 70h+var_44[sp]
  FFF74F98  7EA5              push.l  r5
  FFF74F9A  71055C            add     #74h+var_18, sp, r5
  FFF74F9D  7EA5              push.l  r5
  FFF74F9F  7EAD              push.l  r13
  FFF74FA1  710468            add     #7Ch+var_14, sp, r4
  FFF74FA4  6603              mov.l   #0, r3
  FFF74FA6  EF81              mov.l   r8, r1
  FFF74FA8  EFB2              mov.l   r11, r2
  FFF74FAA  3960F2            bsr.w   sub_FFF7420A  ; XREF OUT: 0xFFF7420A:sub_FFF7420A
  FFF74FAD  62C0              add     #0Ch, sp
  FFF74FAF  ED0F2A            mov.l   70h+arg_14[sp], r15
  FFF74FB2  EF16              mov.l   r1, r6
  FFF74FB4  EDF502            mov.l   8[r15], r5
  FFF74FB7  6105              cmp     #0, r5
  FFF74FB9  13                beq.s   loc_FFF74FBC  ; XREF OUT: 0xFFF74FBC:loc_FFF74FBC
  FFF74FBA  A585              mov.l   r5, 70h+var_18[sp]
loc_FFF74FBC:
  ; XREF IN: 0xFFF74FB9(Code_Near_Jump)
  FFF74FBC  6106              cmp     #0, r6
  FFF74FBE  2123              bne.b   loc_FFF74FE1  ; XREF OUT: 0xFFF74FE1:loc_FFF74FE1
  FFF74FC0  EF81              mov.l   r8, r1
  FFF74FC2  660C              mov.l   #0, r12
  FFF74FC4  05DC2400          bsr.a   sub_FFF774A0  ; XREF OUT: 0xFFF774A0:sub_FFF774A0
  FFF74FC8  EFC2              mov.l   r12, r2
  FFF74FCA  EF81              mov.l   r8, r1
  FFF74FCC  055C2600          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF74FD0  ED0927            mov.l   70h+arg_8[sp], r9
  FFF74FD3  FB6AF6B9          mov.l   #-460Ah, r6
  FFF74FD7  6109              cmp     #0, r9
  FFF74FD9  3AF501            beq.w   loc_FFF751CE  ; XREF OUT: 0xFFF751CE:loc_FFF751CE
  FFF74FDC  6608              mov.l   #0, r8
  FFF74FDE  389801            bra.w   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF74FE1:
  ; XREF IN: 0xFFF74FBE(Code_Near_Jump)
  FFF74FE1  ED8502            mov.l   8[r8], r5
  FFF74FE4  6015              sub     #1, r5
  FFF74FE6  E78502            mov.l   r5, 8[r8]
  FFF74FE9  7606F3B9          cmp     #-460Dh, r6
  FFF74FED  3B8901            bne.w   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
  FFF74FF0  7C17              btst    #1, r7
  FFF74FF2  206F              beq.b   loc_FFF75061  ; XREF OUT: 0xFFF75061:loc_FFF75061
  FFF74FF4  EDF501            mov.l   4[r15], r5
  FFF74FF7  6105              cmp     #0, r5
  FFF74FF9  2156              bne.b   loc_FFF7504F  ; XREF OUT: 0xFFF7504F:loc_FFF7504F
  FFF74FFB  710120            add     #70h+var_50, sp, r1
  FFF74FFE  EF1A              mov.l   r1, r10
  FFF75000  6617              mov.l   #1, r7
  FFF75002  EF09              mov.l   sp, r9
  FFF75004  2E1F              bra.b   loc_FFF75023  ; XREF OUT: 0xFFF75023:loc_FFF75023
loc_FFF75006:
  ; XREF IN: 0xFFF7504D(Code_Near_Jump)
  FFF75006  AD89              mov.l   70h+var_14[sp], r1
  FFF75008  6622              mov.l   #2, r2
  FFF7500A  051E2600          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF7500E  EF73              mov.l   r7, r3
  FFF75010  710110            add     #70h+var_60, sp, r1
  FFF75013  EF92              mov.l   r9, r2
  FFF75015  395AF7            bsr.w   sub_FFF7476F  ; XREF OUT: 0xFFF7476F:sub_FFF7476F
  FFF75018  EF81              mov.l   r8, r1
  FFF7501A  05CD2300          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF7501E  710120            add     #70h+var_50, sp, r1
  FFF75021  6217              add     #1, r7
loc_FFF75023:
  ; XREF IN: 0xFFF75004(Code_Near_Jump)
  FFF75023  ED8502            mov.l   8[r8], r5
  FFF75026  754338            mov.l   #38h, r3 ; '8'
  FFF75029  6215              add     #1, r5
  FFF7502B  E78502            mov.l   r5, 8[r8]
  FFF7502E  6602              mov.l   #0, r2
  FFF75030  7F88              sstr.b
  FFF75032  7EAA              push.l  r10
  FFF75034  71055C            add     #74h+var_18, sp, r5
  FFF75037  7EA5              push.l  r5
  FFF75039  7EAD              push.l  r13
  FFF7503B  6603              mov.l   #0, r3
  FFF7503D  EF81              mov.l   r8, r1
  FFF7503F  71021C            add     #7Ch+var_60, sp, r2
  FFF75042  710468            add     #7Ch+var_14, sp, r4
  FFF75045  39C5F1            bsr.w   sub_FFF7420A  ; XREF OUT: 0xFFF7420A:sub_FFF7420A
  FFF75048  62C0              add     #0Ch, sp
  FFF7504A  711600            add     #0, r1, r6
  FFF7504D  20B9              beq.b   loc_FFF75006  ; XREF OUT: 0xFFF75006:loc_FFF75006
loc_FFF7504F:
  ; XREF IN: 0xFFF74FF9(Code_Near_Jump)
  FFF7504F  ED8502            mov.l   8[r8], r5
  FFF75052  6015              sub     #1, r5
  FFF75054  E78502            mov.l   r5, 8[r8]
  FFF75057  3E8700            mov.l   #0, 70h+var_14[sp]
  FFF7505A  7606F3B9          cmp     #-460Dh, r6
  FFF7505E  3B1801            bne.w   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF75061:
  ; XREF IN: 0xFFF74FF2(Code_Near_Jump)
  FFF75061  ED0F2A            mov.l   70h+arg_14[sp], r15
  FFF75064  ED0927            mov.l   70h+arg_8[sp], r9
  FFF75067  E50F1604          mov.l   70h+var_18[sp], 10h[r15]
  FFF7506B  6109              cmp     #0, r9
  FFF7506D  205A              beq.b   loc_FFF750C7  ; XREF OUT: 0xFFF750C7:loc_FFF750C7
  FFF7506F  4798              cmp     r9, r8
  FFF75071  3AFC00            beq.w   loc_FFF7516D  ; XREF OUT: 0xFFF7516D:loc_FFF7516D
  FFF75074  ED0728            mov.l   70h+arg_C[sp], r7
  FFF75077  4778              cmp     r7, r8
  FFF75079  2026              beq.b   loc_FFF7509F  ; XREF OUT: 0xFFF7509F:loc_FFF7509F
  FFF7507B  A974              mov.l   10h[r7], r4
  FFF7507D  ED830E            mov.l   38h[r8], r3
  FFF75080  06853402          cmp     8[r3].l, r4
  FFF75084  11                beq.s   loc_FFF7508D  ; XREF OUT: 0xFFF7508D:loc_FFF7508D
  FFF75085  EF71              mov.l   r7, r1
  FFF75087  06858404          cmp     10h[r8].l, r4
  FFF7508B  2210              bgeu.b  loc_FFF7509B  ; XREF OUT: 0xFFF7509B:loc_FFF7509B
loc_FFF7508D:
  ; XREF IN: 0xFFF75084(Code_Near_Jump)
  FFF7508D  EF81              mov.l   r8, r1
  FFF7508F  058C2300          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF75093  EF71              mov.l   r7, r1
  FFF75095  05522300          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF75099  EF81              mov.l   r8, r1
loc_FFF7509B:
  ; XREF IN: 0xFFF7508B(Code_Near_Jump)
  FFF7509B  054C2300          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
loc_FFF7509F:
  ; XREF IN: 0xFFF75079(Code_Near_Jump)
  FFF7509F  EF91              mov.l   r9, r1
  FFF750A1  05462300          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF750A5  ED9502            mov.l   8[r9], r5
  FFF750A8  6115              cmp     #1, r5
  FFF750AA  2014              beq.b   loc_FFF750BE  ; XREF OUT: 0xFFF750BE:loc_FFF750BE
  FFF750AC  EF91              mov.l   r9, r1
  FFF750AE  FB6AF5B9          mov.l   #-460Bh, r6
  FFF750B2  05692300          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF750B6  4778              cmp     r7, r8
  FFF750B8  3B9400            bne.w   loc_FFF7514C  ; XREF OUT: 0xFFF7514C:loc_FFF7514C
  FFF750BB  38BB00            bra.w   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF750BE:
  ; XREF IN: 0xFFF750AA(Code_Near_Jump)
  FFF750BE  E5900418          mov.l   10h[r9], 70h+var_10[sp]
  FFF750C2  E70917            mov.l   r9, 70h+var_14[sp]
  FFF750C5  2E4A              bra.b   loc_FFF7510F  ; XREF OUT: 0xFFF7510F:loc_FFF7510F
loc_FFF750C7:
  ; XREF IN: 0xFFF7506D(Code_Near_Jump)
  FFF750C7  AE8D              mov.l   70h+var_4[sp], r5
  FFF750C9  6125              cmp     #2, r5
  FFF750CB  211F              bne.b   loc_FFF750EA  ; XREF OUT: 0xFFF750EA:loc_FFF750EA
  FFF750CD  710560            add     #70h+var_10, sp, r5
  FFF750D0  7EA5              push.l  r5
  FFF750D2  6602              mov.l   #0, r2
  FFF750D4  ED810D            mov.l   34h[r8], r1
  FFF750D7  6614              mov.l   #1, r4
  FFF750D9  EF23              mov.l   r2, r3
  FFF750DB  39E1DB            bsr.w   sub_FFF72CBC  ; XREF OUT: 0xFFF72CBC:sub_FFF72CBC
  FFF750DE  6240              add     #4, sp
  FFF750E0  711600            add     #0, r1, r6
  FFF750E3  2805              bge.b   loc_FFF750E8  ; XREF OUT: 0xFFF750E8:loc_FFF750E8
  FFF750E5  389100            bra.w   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF750E8:
  ; XREF IN: 0xFFF750E3(Code_Near_Jump)
  FFF750E8  2E27              bra.b   loc_FFF7510F  ; XREF OUT: 0xFFF7510F:loc_FFF7510F
loc_FFF750EA:
  ; XREF IN: 0xFFF750CB(Code_Near_Jump)
  FFF750EA  AD83              mov.l   70h+var_18[sp], r3
  FFF750EC  ED8204            mov.l   10h[r8], r2
  FFF750EF  ED8103            mov.l   0Ch[r8], r1
  FFF750F2  710464            add     #70h+var_C, sp, r4
  FFF750F5  4BD3              add     r13, r3
  FFF750F7  39C9D3            bsr.w   sub_FFF724C0  ; XREF OUT: 0xFFF724C0:sub_FFF724C0
  FFF750FA  A601              mov.l   r1, 70h+var_10[sp]
  FFF750FC  7401FFFFFF7F      cmp     #7FFFFFFFh, r1
  FFF75102  1F                bne.s   loc_FFF75109  ; XREF OUT: 0xFFF75109:loc_FFF75109
  FFF75103  FB6AF7B9          mov.l   #-4609h, r6
  FFF75107  2E6F              bra.b   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF75109:
  ; XREF IN: 0xFFF75102(Code_Near_Jump)
  FFF75109  AE0D              mov.l   70h+var_C[sp], r5
  FFF7510B  6105              cmp     #0, r5
  FFF7510D  2060              beq.b   loc_FFF7516D  ; XREF OUT: 0xFFF7516D:loc_FFF7516D
loc_FFF7510F:
  ; XREF IN: 0xFFF750C5(Code_Near_Jump), 0xFFF750E8(Code_Near_Jump)
  FFF7510F  71055C            add     #70h+var_14, sp, r5
  FFF75112  7EA5              push.l  r5
  FFF75114  7EAB              push.l  r11
  FFF75116  710518            add     #78h+var_60, sp, r5
  FFF75119  7EA5              push.l  r5
  FFF7511B  ED0529            mov.l   7Ch+arg_4[sp], r5
  FFF7511E  7EA5              push.l  r5
  FFF75120  ED0529            mov.l   80h+arg_0[sp], r5
  FFF75123  7EA5              push.l  r5
  FFF75125  F50A20            push.l  84h+var_4[sp]
  FFF75128  AF84              mov.l   88h+var_10[sp], r4
  FFF7512A  AF02              mov.l   88h+var_18[sp], r2
  FFF7512C  EF81              mov.l   r8, r1
  FFF7512E  EFD3              mov.l   r13, r3
  FFF75130  3974FA            bsr.w   sub_FFF74BA4  ; XREF OUT: 0xFFF74BA4:sub_FFF74BA4
  FFF75133  710018            add     #18h, sp, sp
  FFF75136  711600            add     #0, r1, r6
  FFF75139  201B              beq.b   loc_FFF75154  ; XREF OUT: 0xFFF75154:loc_FFF75154
  FFF7513B  6109              cmp     #0, r9
  FFF7513D  2039              beq.b   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
  FFF7513F  EF91              mov.l   r9, r1
  FFF75141  05DA2200          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF75145  ED0728            mov.l   70h+arg_C[sp], r7
  FFF75148  4787              cmp     r8, r7
  FFF7514A  202C              beq.b   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF7514C:
  ; XREF IN: 0xFFF750B8(Code_Near_Jump)
  FFF7514C  EF71              mov.l   r7, r1
  FFF7514E  05CD2200          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF75152  2E24              bra.b   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF75154:
  ; XREF IN: 0xFFF75139(Code_Near_Jump)
  FFF75154  EF81              mov.l   r8, r1
  FFF75156  054A2300          bsr.a   sub_FFF774A0  ; XREF OUT: 0xFFF774A0:sub_FFF774A0
  FFF7515A  6622              mov.l   #2, r2
  FFF7515C  EF81              mov.l   r8, r1
  FFF7515E  05CA2400          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF75162  ED0429            mov.l   70h+arg_10[sp], r4
  FFF75165  6601              mov.l   #0, r1
  FFF75167  E10417            mov.l   70h+var_14[sp], [r4]
  FFF7516A  3F6D24            rtsd    #90h, r6-r13
loc_FFF7516D:
  ; XREF IN: 0xFFF75071(Code_Near_Jump), 0xFFF7510D(Code_Near_Jump)
  FFF7516D  FB6AF5B9          mov.l   #-460Bh, r6
  FFF75171  0D                bra.s   loc_FFF75176  ; XREF OUT: 0xFFF75176:loc_FFF75176
loc_FFF75172:
  ; XREF IN: 0xFFF74F01(Code_Near_Jump), 0xFFF74F11(Code_Near_Jump)
  FFF75172  FB6AF6B9          mov.l   #-460Ah, r6
loc_FFF75176:
  ; XREF IN: 0xFFF74EF1(Code_Near_Jump), 0xFFF74F1E(Code_Near_Jump), 0xFFF74F2A(Code_Near_Jump), 0xFFF74FDE(Code_Near_Jump), 0xFFF74FED(Code_Near_Jump), 0xFFF7505E(Code_Near_Jump), 0xFFF750BB(Code_Near_Jump), 0xFFF750E5(Code_Near_Jump), ... (+5)
  FFF75176  ED0429            mov.l   70h+arg_10[sp], r4
  FFF75179  F84600            mov.l   #0, [r4]
  FFF7517C  AE03              mov.l   70h+var_10[sp], r3
  FFF7517E  7403FFFFFF7F      cmp     #7FFFFFFFh, r3
  FFF75184  2026              beq.b   loc_FFF751AA  ; XREF OUT: 0xFFF751AA:loc_FFF751AA
  FFF75186  ED0927            mov.l   70h+arg_8[sp], r9
  FFF75189  6109              cmp     #0, r9
  FFF7518B  211F              bne.b   loc_FFF751AA  ; XREF OUT: 0xFFF751AA:loc_FFF751AA
  FFF7518D  7DF3              btst    #1Fh, r3
  FFF7518F  210E              bne.b   loc_FFF7519D  ; XREF OUT: 0xFFF7519D:loc_FFF7519D
  FFF75191  AE81              mov.l   70h+var_8[sp], r1
  FFF75193  710460            add     #70h+var_10, sp, r4
  FFF75196  6602              mov.l   #0, r2
  FFF75198  39FCDC            bsr.w   sub_FFF72E94  ; XREF OUT: 0xFFF72E94:sub_FFF72E94
  FFF7519B  2E0F              bra.b   loc_FFF751AA  ; XREF OUT: 0xFFF751AA:loc_FFF751AA
loc_FFF7519D:
  ; XREF IN: 0xFFF7518F(Code_Near_Jump)
  FFF7519D  AE09              mov.l   70h+var_C[sp], r1
  FFF7519F  6101              cmp     #0, r1
  FFF751A1  11                beq.s   loc_FFF751AA  ; XREF OUT: 0xFFF751AA:loc_FFF751AA
  FFF751A2  3984D3            bsr.w   sub_FFF72526  ; XREF OUT: 0xFFF72526:sub_FFF72526
  FFF751A5  AE09              mov.l   70h+var_C[sp], r1
  FFF751A7  3907D3            bsr.w   sub_FFF724AE  ; XREF OUT: 0xFFF724AE:sub_FFF724AE
loc_FFF751AA:
  ; XREF IN: 0xFFF75184(Code_Near_Jump), 0xFFF7518B(Code_Near_Jump), 0xFFF7519B(Code_Near_Jump), 0xFFF751A1(Code_Near_Jump)
  FFF751AA  610C              cmp     #0, r12
  FFF751AC  17                beq.s   loc_FFF751B3  ; XREF OUT: 0xFFF751B3:loc_FFF751B3
  FFF751AD  EF81              mov.l   r8, r1
  FFF751AF  05F12200          bsr.a   sub_FFF774A0  ; XREF OUT: 0xFFF774A0:sub_FFF774A0
loc_FFF751B3:
  ; XREF IN: 0xFFF751AC(Code_Near_Jump)
  FFF751B3  AD89              mov.l   70h+var_14[sp], r1
  FFF751B5  6101              cmp     #0, r1
  FFF751B7  17                beq.s   loc_FFF751BE  ; XREF OUT: 0xFFF751BE:loc_FFF751BE
  FFF751B8  6622              mov.l   #2, r2
  FFF751BA  056E2400          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF751BE:
  ; XREF IN: 0xFFF751B7(Code_Near_Jump)
  FFF751BE  6108              cmp     #0, r8
  FFF751C0  11                beq.s   loc_FFF751C9  ; XREF OUT: 0xFFF751C9:loc_FFF751C9
  FFF751C1  6622              mov.l   #2, r2
  FFF751C3  EF81              mov.l   r8, r1
  FFF751C5  05632400          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF751C9:
  ; XREF IN: 0xFFF751C0(Code_Near_Jump)
  FFF751C9  EF61              mov.l   r6, r1
  FFF751CB  3F6D24            rtsd    #90h, r6-r13
loc_FFF751CE:
  ; XREF IN: 0xFFF74FD9(Code_Near_Jump)
  FFF751CE  ED0429            mov.l   70h+arg_10[sp], r4
  FFF751D1  FB1AF6B9          mov.l   #-460Ah, r1
  FFF751D5  E10417            mov.l   70h+var_14[sp], [r4]
  FFF751D8  3F6D24            rtsd    #90h, r6-r13
