; ============================================================================
; Function: sub_FFF699BB
; Address:  0xFFF699BB - 0xFFF69C7D (size=706 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A2E0 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (16):
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF6B945 (sub_FFF6B945) [Code_Near_Call]
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF5DF48 (sub_FFF5DF48) [Code_Near_Call]
;   -> 0xFFF6BAA2 (sub_FFF6BAA2) [Code_Near_Call]
;   -> 0xFFF6B9AB (sub_FFF6B9AB) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF65780 (sub_FFF65780) [Code_Near_Call]
;   -> 0xFFF6BA98 (sub_FFF6BA98) [Code_Near_Call]
;   -> 0xFFF6581B (sub_FFF6581B) [Code_Near_Call]
; ============================================================================

sub_FFF699BB:
  ; XREF IN: 0xFFF6A2E0(Code_Near_Call)
  FFF699BB  6E69              pushm   r6-r9
  FFF699BD  6040              sub     #4, sp
  FFF699BF  FB92581C0100      mov.l   #byte_11C58, r9  ; XREF OUT: 0x00011C58:byte_11C58
  FFF699C5  C391              mov.b   r1, [r9]
  FFF699C7  5B11              movu.b  r1, r1
  FFF699C9  755135            cmp     #35h, r1 ; '5'
  FFF699CC  2019              beq.b   loc_FFF699E5  ; XREF OUT: 0xFFF699E5:loc_FFF699E5
  FFF699CE  75511E            cmp     #1Eh, r1
  FFF699D1  3A0401            beq.w   loc_FFF69AD5  ; XREF OUT: 0xFFF69AD5:loc_FFF69AD5
loc_FFF699D4:
  ; XREF IN: 0xFFF69A01(Code_Near_Jump), 0xFFF69AB3(Code_Near_Jump), 0xFFF69AC7(Code_Near_Jump), 0xFFF69ACC(Code_Near_Jump), 0xFFF69AD2(Code_Near_Jump), 0xFFF69AE1(Code_Near_Jump), 0xFFF69B46(Code_Near_Jump)
  FFF699D4  5895              movu.b  [r9], r5
  FFF699D6  755536            cmp     #36h, r5 ; '6'
  FFF699D9  3A7001            beq.w   loc_FFF69B49  ; XREF OUT: 0xFFF69B49:loc_FFF69B49
  FFF699DC  75551F            cmp     #1Fh, r5
  FFF699DF  3A2802            beq.w   loc_FFF69C07  ; XREF OUT: 0xFFF69C07:loc_FFF69C07
  FFF699E2  389602            bra.w   loc_FFF69C78  ; XREF OUT: 0xFFF69C78:loc_FFF69C78
loc_FFF699E5:
  ; XREF IN: 0xFFF699CC(Code_Near_Jump)
  FFF699E5  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF699EB  5845              movu.b  [r4], r5
  FFF699ED  6105              cmp     #0, r5
  FFF699EF  3BC700            bne.w   loc_FFF69AB6  ; XREF OUT: 0xFFF69AB6:loc_FFF69AB6
  FFF699F2  053797FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF699F6  6161              cmp     #6, r1
  FFF699F8  3ABE00            beq.w   loc_FFF69AB6  ; XREF OUT: 0xFFF69AB6:loc_FFF69AB6
  FFF699FB  05CE35FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF699FF  6101              cmp     #0, r1
  FFF69A01  20D3              beq.b   loc_FFF699D4  ; XREF OUT: 0xFFF699D4:loc_FFF699D4
  FFF69A03  FBF2B6220000      mov.l   #byte_22B6, r15  ; XREF OUT: 0x000022B6:byte_22B6
  FFF69A09  7EAF              push.l  r15
  FFF69A0B  FB72A1220000      mov.l   #byte_22A1, r7  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69A11  FB62831C0100      mov.l   #byte_11C83, r6  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69A17  EF74              mov.l   r7, r4
  FFF69A19  FB328D220000      mov.l   #byte_228D, r3  ; XREF OUT: 0x0000228D:byte_228D
  FFF69A1F  EF61              mov.l   r6, r1
  FFF69A21  754232            mov.l   #32h, r2 ; '2'
  FFF69A24  39211F            bsr.w   sub_FFF6B945  ; XREF OUT: 0xFFF6B945:sub_FFF6B945
  FFF69A27  6240              add     #4, sp
  FFF69A29  FB82CFC00000      mov.l   #byte_C0CF, r8  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69A2F  5D8505            movu.w  0Ah[r8], r5
  FFF69A32  755535            cmp     #35h, r5 ; '5'
  FFF69A35  2040              beq.b   loc_FFF69A75  ; XREF OUT: 0xFFF69A75:loc_FFF69A75
  FFF69A37  755536            cmp     #36h, r5 ; '6'
  FFF69A3A  203B              beq.b   loc_FFF69A75  ; XREF OUT: 0xFFF69A75:loc_FFF69A75
  FFF69A3C  755572            cmp     #72h, r5 ; 'r'
  FFF69A3F  200E              beq.b   loc_FFF69A4D  ; XREF OUT: 0xFFF69A4D:loc_FFF69A4D
  FFF69A41  755573            cmp     #73h, r5 ; 's'
  FFF69A44  11                beq.s   loc_FFF69A4D  ; XREF OUT: 0xFFF69A4D:loc_FFF69A4D
  FFF69A45  6603              mov.l   #0, r3
  FFF69A47  EF32              mov.l   r3, r2
  FFF69A49  EF61              mov.l   r6, r1
  FFF69A4B  2E3D              bra.b   loc_FFF69A88  ; XREF OUT: 0xFFF69A88:loc_FFF69A88
loc_FFF69A4D:
  ; XREF IN: 0xFFF69A3F(Code_Near_Jump), 0xFFF69A44(Code_Near_Jump)
  FFF69A4D  39E31B            bsr.w   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF69A50  5D8505            movu.w  0Ah[r8], r5
  FFF69A53  755572            cmp     #72h, r5 ; 'r'
  FFF69A56  1B                bne.s   loc_FFF69A59  ; XREF OUT: 0xFFF69A59:loc_FFF69A59
  FFF69A57  6011              sub     #1, r1
loc_FFF69A59:
  ; XREF IN: 0xFFF69A56(Code_Near_Jump)
  FFF69A59  5F11              movu.w  r1, r1
  FFF69A5B  755164            cmp     #64h, r1 ; 'd'
  FFF69A5E  282E              bge.b   loc_FFF69A8C  ; XREF OUT: 0xFFF69A8C:loc_FFF69A8C
  FFF69A60  EF14              mov.l   r1, r4
  FFF69A62  FB5220350007      mov.l   #7003520h, r5
  FFF69A68  751414            mul     #14h, r4
  FFF69A6B  4B45              add     r4, r5
  FFF69A6D  EC52              mov.l   [r5], r2
  FFF69A6F  EF61              mov.l   r6, r1
  FFF69A71  6623              mov.l   #2, r3
  FFF69A73  2E15              bra.b   loc_FFF69A88  ; XREF OUT: 0xFFF69A88:loc_FFF69A88
loc_FFF69A75:
  ; XREF IN: 0xFFF69A35(Code_Near_Jump), 0xFFF69A3A(Code_Near_Jump)
  FFF69A75  39BB1B            bsr.w   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF69A78  FB52A00F0007      mov.l   #7000FA0h, r5
  FFF69A7E  6C31              shll    #3, r1
  FFF69A80  4B15              add     r1, r5
  FFF69A82  EC52              mov.l   [r5], r2
  FFF69A84  EF61              mov.l   r6, r1
  FFF69A86  6613              mov.l   #1, r3
loc_FFF69A88:
  ; XREF IN: 0xFFF69A4B(Code_Near_Jump), 0xFFF69A73(Code_Near_Jump)
  FFF69A88  05C044FF          bsr.a   sub_FFF5DF48  ; XREF OUT: 0xFFF5DF48:sub_FFF5DF48
loc_FFF69A8C:
  ; XREF IN: 0xFFF69A5E(Code_Near_Jump)
  FFF69A8C  F8941E            mov.b   #1Eh, [r9]
  FFF69A8F  FB22B6220000      mov.l   #byte_22B6, r2  ; XREF OUT: 0x000022B6:byte_22B6
  FFF69A95  EF71              mov.l   r7, r1
  FFF69A97  390B20            bsr.w   sub_FFF6BAA2  ; XREF OUT: 0xFFF6BAA2:sub_FFF6BAA2
  FFF69A9A  6101              cmp     #0, r1
  FFF69A9C  16                beq.s   loc_FFF69AA2  ; XREF OUT: 0xFFF69AA2:loc_FFF69AA2
  FFF69A9D  6611              mov.l   #1, r1
  FFF69A9F  390C1F            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
loc_FFF69AA2:
  ; XREF IN: 0xFFF69A9C(Code_Near_Jump)
  FFF69AA2  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF69AA8  F8440A            mov.b   #0Ah, [r4]
  FFF69AAB  6602              mov.l   #0, r2
  FFF69AAD  6651              mov.l   #5, r1
  FFF69AAF  0530B4FB          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF69AB3  3821FF            bra.w   loc_FFF699D4  ; XREF OUT: 0xFFF699D4:loc_FFF699D4
loc_FFF69AB6:
  ; XREF IN: 0xFFF699EF(Code_Near_Jump), 0xFFF699F8(Code_Near_Jump)
  FFF69AB6  39D118            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF69AB9  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF69ABF  5845              movu.b  [r4], r5
  FFF69AC1  6105              cmp     #0, r5
  FFF69AC3  210C              bne.b   loc_FFF69ACF  ; XREF OUT: 0xFFF69ACF:loc_FFF69ACF
  FFF69AC5  6121              cmp     #2, r1
  FFF69AC7  3A0DFF            beq.w   loc_FFF699D4  ; XREF OUT: 0xFFF699D4:loc_FFF699D4
  FFF69ACA  6111              cmp     #1, r1
  FFF69ACC  3A08FF            beq.w   loc_FFF699D4  ; XREF OUT: 0xFFF699D4:loc_FFF699D4
loc_FFF69ACF:
  ; XREF IN: 0xFFF69AC3(Code_Near_Jump)
  FFF69ACF  F89400            mov.b   #0, [r9]
  FFF69AD2  3802FF            bra.w   loc_FFF699D4  ; XREF OUT: 0xFFF699D4:loc_FFF699D4
loc_FFF69AD5:
  ; XREF IN: 0xFFF699D1(Code_Near_Jump)
  FFF69AD5  EF01              mov.l   sp, r1
  FFF69AD7  05A647FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69ADB  6101              cmp     #0, r1
  FFF69ADD  17                beq.s   loc_FFF69AE4  ; XREF OUT: 0xFFF69AE4:loc_FFF69AE4
  FFF69ADE  7501FF            cmp     #-1, r1
  FFF69AE1  3BF3FE            bne.w   loc_FFF699D4  ; XREF OUT: 0xFFF699D4:loc_FFF699D4
loc_FFF69AE4:
  ; XREF IN: 0xFFF69ADD(Code_Near_Jump)
  FFF69AE4  FB82CFC00000      mov.l   #byte_C0CF, r8  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69AEA  5D8505            movu.w  0Ah[r8], r5
  FFF69AED  755535            cmp     #35h, r5 ; '5'
  FFF69AF0  2019              beq.b   loc_FFF69B09  ; XREF OUT: 0xFFF69B09:loc_FFF69B09
  FFF69AF2  755536            cmp     #36h, r5 ; '6'
  FFF69AF5  2014              beq.b   loc_FFF69B09  ; XREF OUT: 0xFFF69B09:loc_FFF69B09
  FFF69AF7  755572            cmp     #72h, r5 ; 'r'
  FFF69AFA  12                beq.s   loc_FFF69B04  ; XREF OUT: 0xFFF69B04:loc_FFF69B04
  FFF69AFB  755573            cmp     #73h, r5 ; 's'
  FFF69AFE  16                beq.s   loc_FFF69B04  ; XREF OUT: 0xFFF69B04:loc_FFF69B04
  FFF69AFF  F89400            mov.b   #0, [r9]
  FFF69B02  2E31              bra.b   loc_FFF69B33  ; XREF OUT: 0xFFF69B33:loc_FFF69B33
loc_FFF69B04:
  ; XREF IN: 0xFFF69AFA(Code_Near_Jump), 0xFFF69AFE(Code_Near_Jump)
  FFF69B04  F89427            mov.b   #27h, [r9] ; '''
  FFF69B07  2E2C              bra.b   loc_FFF69B33  ; XREF OUT: 0xFFF69B33:loc_FFF69B33
loc_FFF69B09:
  ; XREF IN: 0xFFF69AF0(Code_Near_Jump), 0xFFF69AF5(Code_Near_Jump)
  FFF69B09  6605              mov.l   #0, r5
  FFF69B0B  7EA5              push.l  r5
  FFF69B0D  FB42A1220000      mov.l   #byte_22A1, r4  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69B13  FB328D220000      mov.l   #byte_228D, r3  ; XREF OUT: 0x0000228D:byte_228D
  FFF69B19  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69B1F  754232            mov.l   #32h, r2 ; '2'
  FFF69B22  39231E            bsr.w   sub_FFF6B945  ; XREF OUT: 0xFFF6B945:sub_FFF6B945
  FFF69B25  6240              add     #4, sp
  FFF69B27  FB42F8220000      mov.l   #byte_22F8, r4  ; XREF OUT: 0x000022F8:byte_22F8
  FFF69B2D  F84400            mov.b   #0, [r4]
  FFF69B30  F89429            mov.b   #29h, [r9] ; ')'
loc_FFF69B33:
  ; XREF IN: 0xFFF69B02(Code_Near_Jump), 0xFFF69B07(Code_Near_Jump)
  FFF69B33  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF69B39  5845              movu.b  [r4], r5
  FFF69B3B  6155              cmp     #5, r5
  FFF69B3D  1D                bne.s   loc_FFF69B42  ; XREF OUT: 0xFFF69B42:loc_FFF69B42
  FFF69B3E  05EFB3FB          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF69B42:
  ; XREF IN: 0xFFF69B3D(Code_Near_Jump)
  FFF69B42  059934FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF69B46  388EFE            bra.w   loc_FFF699D4  ; XREF OUT: 0xFFF699D4:loc_FFF699D4
loc_FFF69B49:
  ; XREF IN: 0xFFF699D9(Code_Near_Jump)
  FFF69B49  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF69B4F  5845              movu.b  [r4], r5
  FFF69B51  6105              cmp     #0, r5
  FFF69B53  3B9900            bne.w   loc_FFF69BEC  ; XREF OUT: 0xFFF69BEC:loc_FFF69BEC
  FFF69B56  05D395FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF69B5A  6161              cmp     #6, r1
  FFF69B5C  3A9000            beq.w   loc_FFF69BEC  ; XREF OUT: 0xFFF69BEC:loc_FFF69BEC
  FFF69B5F  6605              mov.l   #0, r5
  FFF69B61  7EA5              push.l  r5
  FFF69B63  FB62831C0100      mov.l   #byte_11C83, r6  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69B69  FB42A1220000      mov.l   #byte_22A1, r4  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69B6F  FB328D220000      mov.l   #byte_228D, r3  ; XREF OUT: 0x0000228D:byte_228D
  FFF69B75  EF61              mov.l   r6, r1
  FFF69B77  754232            mov.l   #32h, r2 ; '2'
  FFF69B7A  39CB1D            bsr.w   sub_FFF6B945  ; XREF OUT: 0xFFF6B945:sub_FFF6B945
  FFF69B7D  6240              add     #4, sp
  FFF69B7F  FB82CFC00000      mov.l   #byte_C0CF, r8  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69B85  5D8505            movu.w  0Ah[r8], r5
  FFF69B88  755535            cmp     #35h, r5 ; '5'
  FFF69B8B  211E              bne.b   loc_FFF69BA9  ; XREF OUT: 0xFFF69BA9:loc_FFF69BA9
  FFF69B8D  39FB18            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF69B90  6040              sub     #4, sp
  FFF69B92  FB5200000007      mov.l   #7000000h, r5
  FFF69B98  6C31              shll    #3, r1
  FFF69B9A  4B15              add     r1, r5
  FFF69B9C  6614              mov.l   #1, r4
  FFF69B9E  EC52              mov.l   [r5], r2
  FFF69BA0  EF61              mov.l   r6, r1
  FFF69BA2  EF43              mov.l   r4, r3
  FFF69BA4  F80401            mov.b   #1, 8+var_8[sp]
  FFF69BA7  2E0F              bra.b   loc_FFF69BB6  ; XREF OUT: 0xFFF69BB6:loc_FFF69BB6
loc_FFF69BA9:
  ; XREF IN: 0xFFF69B8B(Code_Near_Jump)
  FFF69BA9  6040              sub     #4, sp
  FFF69BAB  6614              mov.l   #1, r4
  FFF69BAD  EF43              mov.l   r4, r3
  FFF69BAF  F80402            mov.b   #2, 8+var_8[sp]
  FFF69BB2  EF61              mov.l   r6, r1
  FFF69BB4  6602              mov.l   #0, r2
loc_FFF69BB6:
  ; XREF IN: 0xFFF69BA7(Code_Near_Jump)
  FFF69BB6  05CABBFF          bsr.a   sub_FFF65780  ; XREF OUT: 0xFFF65780:sub_FFF65780
  FFF69BBA  6240              add     #4, sp
  FFF69BBC  5D8505            movu.w  0Ah[r8], r5
  FFF69BBF  F8941F            mov.b   #1Fh, [r9]
  FFF69BC2  755535            cmp     #35h, r5 ; '5'
  FFF69BC5  2113              bne.b   loc_FFF69BD8  ; XREF OUT: 0xFFF69BD8:loc_FFF69BD8
  FFF69BC7  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69BCD  39CB1E            bsr.w   sub_FFF6BA98  ; XREF OUT: 0xFFF6BA98:sub_FFF6BA98
  FFF69BD0  6101              cmp     #0, r1
  FFF69BD2  16                beq.s   loc_FFF69BD8  ; XREF OUT: 0xFFF69BD8:loc_FFF69BD8
  FFF69BD3  6611              mov.l   #1, r1
  FFF69BD5  39D61D            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
loc_FFF69BD8:
  ; XREF IN: 0xFFF69BC5(Code_Near_Jump), 0xFFF69BD2(Code_Near_Jump)
  FFF69BD8  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF69BDE  F8440A            mov.b   #0Ah, [r4]
  FFF69BE1  6602              mov.l   #0, r2
  FFF69BE3  6651              mov.l   #5, r1
  FFF69BE5  05FAB2FB          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF69BE9  388F00            bra.w   loc_FFF69C78  ; XREF OUT: 0xFFF69C78:loc_FFF69C78
loc_FFF69BEC:
  ; XREF IN: 0xFFF69B53(Code_Near_Jump), 0xFFF69B5C(Code_Near_Jump)
  FFF69BEC  399B17            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF69BEF  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF69BF5  5845              movu.b  [r4], r5
  FFF69BF7  6105              cmp     #0, r5
  FFF69BF9  19                bne.s   loc_FFF69C02  ; XREF OUT: 0xFFF69C02:loc_FFF69C02
  FFF69BFA  6121              cmp     #2, r1
  FFF69BFC  207C              beq.b   loc_FFF69C78  ; XREF OUT: 0xFFF69C78:loc_FFF69C78
  FFF69BFE  6111              cmp     #1, r1
  FFF69C00  2078              beq.b   loc_FFF69C78  ; XREF OUT: 0xFFF69C78:loc_FFF69C78
loc_FFF69C02:
  ; XREF IN: 0xFFF69BF9(Code_Near_Jump)
  FFF69C02  F89400            mov.b   #0, [r9]
  FFF69C05  2E73              bra.b   loc_FFF69C78  ; XREF OUT: 0xFFF69C78:loc_FFF69C78
loc_FFF69C07:
  ; XREF IN: 0xFFF699DF(Code_Near_Jump)
  FFF69C07  0514BCFF          bsr.a   sub_FFF6581B  ; XREF OUT: 0xFFF6581B:sub_FFF6581B
  FFF69C0B  6111              cmp     #1, r1
  FFF69C0D  206B              beq.b   loc_FFF69C78  ; XREF OUT: 0xFFF69C78:loc_FFF69C78
  FFF69C0F  FB82CFC00000      mov.l   #byte_C0CF, r8  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69C15  5D8505            movu.w  0Ah[r8], r5
  FFF69C18  755535            cmp     #35h, r5 ; '5'
  FFF69C1B  2136              bne.b   loc_FFF69C51  ; XREF OUT: 0xFFF69C51:loc_FFF69C51
  FFF69C1D  6605              mov.l   #0, r5
  FFF69C1F  7EA5              push.l  r5
  FFF69C21  FB42A1220000      mov.l   #byte_22A1, r4  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69C27  FB328D220000      mov.l   #byte_228D, r3  ; XREF OUT: 0x0000228D:byte_228D
  FFF69C2D  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69C33  754232            mov.l   #32h, r2 ; '2'
  FFF69C36  390F1D            bsr.w   sub_FFF6B945  ; XREF OUT: 0xFFF6B945:sub_FFF6B945
  FFF69C39  6240              add     #4, sp
  FFF69C3B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF69C41  FB42F8220000      mov.l   #byte_22F8, r4  ; XREF OUT: 0x000022F8:byte_22F8
  FFF69C47  F054              bset    #4, [r5].b
  FFF69C49  F84400            mov.b   #0, [r4]
  FFF69C4C  F89429            mov.b   #29h, [r9] ; ')'
  FFF69C4F  2E1A              bra.b   loc_FFF69C69  ; XREF OUT: 0xFFF69C69:loc_FFF69C69
loc_FFF69C51:
  ; XREF IN: 0xFFF69C1B(Code_Near_Jump)
  FFF69C51  755572            cmp     #72h, r5 ; 'r'
  FFF69C54  12                beq.s   loc_FFF69C5E  ; XREF OUT: 0xFFF69C5E:loc_FFF69C5E
  FFF69C55  755573            cmp     #73h, r5 ; 's'
  FFF69C58  16                beq.s   loc_FFF69C5E  ; XREF OUT: 0xFFF69C5E:loc_FFF69C5E
  FFF69C59  F89400            mov.b   #0, [r9]
  FFF69C5C  2E0D              bra.b   loc_FFF69C69  ; XREF OUT: 0xFFF69C69:loc_FFF69C69
loc_FFF69C5E:
  ; XREF IN: 0xFFF69C54(Code_Near_Jump), 0xFFF69C58(Code_Near_Jump)
  FFF69C5E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF69C64  F054              bset    #4, [r5].b
  FFF69C66  F89427            mov.b   #27h, [r9] ; '''
loc_FFF69C69:
  ; XREF IN: 0xFFF69C4F(Code_Near_Jump), 0xFFF69C5C(Code_Near_Jump)
  FFF69C69  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF69C6F  5845              movu.b  [r4], r5
  FFF69C71  6155              cmp     #5, r5
  FFF69C73  1D                bne.s   loc_FFF69C78  ; XREF OUT: 0xFFF69C78:loc_FFF69C78
  FFF69C74  05B9B2FB          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF69C78:
  ; XREF IN: 0xFFF699E2(Code_Near_Jump), 0xFFF69BE9(Code_Near_Jump), 0xFFF69BFC(Code_Near_Jump), 0xFFF69C00(Code_Near_Jump), 0xFFF69C05(Code_Near_Jump), 0xFFF69C0D(Code_Near_Jump), 0xFFF69C73(Code_Near_Jump)
  FFF69C78  5891              movu.b  [r9], r1
  FFF69C7A  3F6905            rtsd    #14h, r6-r9
