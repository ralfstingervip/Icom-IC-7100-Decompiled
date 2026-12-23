; ============================================================================
; Function: sub_80592D0
; Address:  0x080592D0 - 0x08059958 (size=1672 bytes, chunks=1)
; Callees (8):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803E606 (sub_803E606) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0803C10E (sub_803C10E) [Code_Near_Call]
; ============================================================================

sub_80592D0:
  ; XREF IN: 0x080408B4(Data_Offset)
  080592D0  2DE9F04F          PUSH.W  {R4-R11,LR}
  080592D4  B3B0              SUB     SP, SP, #0xCC
  080592D6  0AA8              ADD     R0, SP, #0xCC+var_A4
  080592D8  0FF27C61          ADR.W   R1, sub_8059958  ; XREF OUT: 0x08059958:sub_8059958
  080592DC  1CC9              LDM     R1!, {R2-R4}  ; XREF OUT: 0x08059958:sub_8059958
  080592DE  1CC0              STM     R0!, {R2-R4}
  080592E0  0020              MOVS    R0, #0
  080592E2  8DF80800          STRB.W  R0, [SP,#0xCC+var_C4]
  080592E6  DFF8904D          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0805A078:off_805A078, 0x20001044:unk_20001044
  080592EA  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  080592EE  00BB              CBNZ    R0, loc_8059332  ; XREF OUT: 0x08059332:loc_8059332
  080592F0  0025              MOVS    R5, #0
  080592F2  8DF83400          STRB.W  R0, [SP,#0xCC+var_98]
  080592F6  0DAF              ADD     R7, SP, #0x34
  080592F8  5820              MOVS    R0, #0x58 ; 'X'
  080592FA  7870              STRB    R0, [R7,#0x98+var_97]
  080592FC  0DF13506          ADD.W   R6, SP, #0xCC+var_97
  08059300  C820              MOVS    R0, #0xC8
  08059302  7070              STRB    R0, [R6,#1]
  08059304  1820              MOVS    R0, #0x18
  08059306  B070              STRB    R0, [R6,#2]
  08059308  2621              MOVS    R1, #0x26 ; '&'
  0805930A  0DA8              ADD     R0, SP, #0xCC+var_98
  0805930C  E1F7BEF8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08059310  8C20              MOVS    R0, #0x8C
  08059312  F070              STRB    R0, [R6,#3]
  08059314  5820              MOVS    R0, #0x58 ; 'X'
  08059316  3071              STRB    R0, [R6,#4]
  08059318  3C20              MOVS    R0, #0x3C ; '<'
  0805931A  7071              STRB    R0, [R6,#5]
  0805931C  1820              MOVS    R0, #0x18
  0805931E  B071              STRB    R0, [R6,#6]
  08059320  2621              MOVS    R1, #0x26 ; '&'
  08059322  0EA8              ADD     R0, SP, #0xCC+var_94
  08059324  E1F7B2F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08059328  0220              MOVS    R0, #2
  0805932A  87F84800          STRB.W  R0, [R7,#0x98+var_50]
  0805932E  0120              MOVS    R0, #1
  08059330  2CE0              B       loc_805938C  ; XREF OUT: 0x0805938C:loc_805938C
loc_8059332:
  ; XREF IN: 0x080592EE(Code_Near_Jump)
  08059332  0125              MOVS    R5, #1
  08059334  1FAE              ADD     R6, SP, #0xCC+var_50
  08059336  0020              MOVS    R0, #0
  08059338  7070              STRB    R0, [R6,#1]
  0805933A  2320              MOVS    R0, #0x23 ; '#'
  0805933C  B070              STRB    R0, [R6,#2]
  0805933E  C820              MOVS    R0, #0xC8
  08059340  F070              STRB    R0, [R6,#3]
  08059342  4D20              MOVS    R0, #0x4D ; 'M'
  08059344  3071              STRB    R0, [R6,#4]
  08059346  2621              MOVS    R1, #0x26 ; '&'
  08059348  0DF17D00          ADD.W   R0, SP, #0xCC+var_4F
  0805934C  E1F79EF8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08059350  8C20              MOVS    R0, #0x8C
  08059352  7071              STRB    R0, [R6,#5]
  08059354  2320              MOVS    R0, #0x23 ; '#'
  08059356  B071              STRB    R0, [R6,#6]
  08059358  3C20              MOVS    R0, #0x3C ; '<'
  0805935A  F071              STRB    R0, [R6,#7]
  0805935C  2520              MOVS    R0, #0x25 ; '%'
  0805935E  3072              STRB    R0, [R6,#8]
  08059360  2621              MOVS    R1, #0x26 ; '&'
  08059362  0DF18100          ADD.W   R0, SP, #0xCC+var_4B
  08059366  E1F791F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805936A  8C20              MOVS    R0, #0x8C
  0805936C  7071              STRB    R0, [R6,#5]
  0805936E  4720              MOVS    R0, #0x47 ; 'G'
  08059370  B071              STRB    R0, [R6,#6]
  08059372  3C20              MOVS    R0, #0x3C ; '<'
  08059374  F071              STRB    R0, [R6,#7]
  08059376  2920              MOVS    R0, #0x29 ; ')'
  08059378  3072              STRB    R0, [R6,#8]
  0805937A  2621              MOVS    R1, #0x26 ; '&'
  0805937C  0DF18100          ADD.W   R0, SP, #0xCC+var_4B
  08059380  E1F784F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08059384  0820              MOVS    R0, #8
  08059386  8DF8C500          STRB.W  R0, [SP,#0xCC+var_7]
  0805938A  0020              MOVS    R0, #0
loc_805938C:
  ; XREF IN: 0x08059330(Code_Near_Jump)
  0805938C  0990              STR     R0, [SP,#0xCC+var_A8]
  0805938E  0026              MOVS    R6, #0
  08059390  4920              MOVS    R0, #0x49 ; 'I'
  08059392  6843              MULS    R0, R5
  08059394  0890              STR     R0, [SP,#0xCC+var_AC]
  08059396  0DA9              ADD     R1, SP, #0xCC+var_98
  08059398  4718              ADDS    R7, R0, R1
  0805939A  4FF01608          MOV.W   R8, #0x16
  0805939E  0DF13409          ADD.W   R9, SP, #0xCC+var_98
  080593A2  97F84800          LDRB.W  R0, [R7,#0x98+var_50]
  080593A6  0128              CMP     R0, #1
  080593A8  C0F2D380          BLT.W   loc_8059552  ; XREF OUT: 0x08059552:loc_8059552
loc_80593AC:
  ; XREF IN: 0x0805954E(Code_Near_Jump)
  080593AC  06EB040A          ADD.W   R10, R6, R4
  080593B0  9AF8B300          LDRB.W  R0, [R10,#0xB3]
  080593B4  0828              CMP     R0, #8
  080593B6  80F0C580          BCS.W   loc_8059544  ; XREF OUT: 0x08059544:loc_8059544
  080593BA  06EBC60B          ADD.W   R11, R6, R6,LSL#3
  080593BE  08FB0040          MLA.W   R0, R8, R0, R4
  080593C2  90F81201          LDRB.W  R0, [R0,#0x112]
  080593C6  FF28              CMP     R0, #0xFF
  080593C8  0898              LDR     R0, [SP,#0xCC+var_AC]
  080593CA  10F80900          LDRB.W  R0, [R0,R9]
  080593CE  57D1              BNE     loc_8059480  ; XREF OUT: 0x08059480:loc_8059480
  080593D0  801C              ADDS    R0, R0, #2
  080593D2  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  080593D6  7878              LDRB    R0, [R7,#0x98+var_97]
  080593D8  0999              LDR     R1, [SP,#0xCC+var_A8]
  080593DA  0818              ADDS    R0, R1, R0
  080593DC  5844              ADD     R0, R11
  080593DE  801C              ADDS    R0, R0, #2
  080593E0  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  080593E4  781C              ADDS    R0, R7, #0x98+var_97
  080593E6  4178              LDRB    R1, [R0,#1]
  080593E8  8DF80610          STRB.W  R1, [SP,#0xCC+var_C6]
  080593EC  8078              LDRB    R0, [R0,#2]
  080593EE  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  080593F2  9AF8B300          LDRB.W  R0, [R10,#0xB3]
  080593F6  08FB0040          MLA.W   R0, R8, R0, R4
  080593FA  90F81301          LDRB.W  R0, [R0,#0x113]
  080593FE  5228              CMP     R0, #0x52 ; 'R'
  08059400  0CBF              ITE EQ
  08059402  DFF8780C          LDREQ.W R0, =unk_804C2B4  ; XREF OUT: 0x0804C2B4:unk_804C2B4, 0x0805A07C:off_805A07C
  08059406  DFF8780C          LDRNE.W R0, =unk_804C2BC  ; XREF OUT: 0x0804C2BC:unk_804C2BC, 0x0805A080:off_805A080
  0805940A  0390              STR     R0, [SP,#0xCC+var_C0]
  0805940C  0022              MOVS    R2, #0
  0805940E  03A9              ADD     R1, SP, #0xCC+var_C0
  08059410  01A8              ADD     R0, SP, #0xCC+var_C8
  08059412  E1F79AF9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08059416  0898              LDR     R0, [SP,#0xCC+var_AC]
  08059418  10F80900          LDRB.W  R0, [R0,R9]
  0805941C  1330              ADDS    R0, #0x13
  0805941E  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059422  7878              LDRB    R0, [R7,#0x98+var_97]
  08059424  0999              LDR     R1, [SP,#0xCC+var_A8]
  08059426  0818              ADDS    R0, R1, R0
  08059428  5844              ADD     R0, R11
  0805942A  C01C              ADDS    R0, R0, #3
  0805942C  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059430  7820              MOVS    R0, #0x78 ; 'x'
  08059432  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  08059436  0720              MOVS    R0, #7
  08059438  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  0805943C  0120              MOVS    R0, #1
  0805943E  8DF81000          STRB.W  R0, [SP,#0xCC+var_BC]
  08059442  0020              MOVS    R0, #0
  08059444  8DF81900          STRB.W  R0, [SP,#0xCC+var_B3]
  08059448  9AF8B300          LDRB.W  R0, [R10,#0xB3]
  0805944C  08FB0040          MLA.W   R0, R8, R0, R4
  08059450  00F21410          ADDW    R0, R0, #0x114
  08059454  0590              STR     R0, [SP,#0xCC+var_B8]
  08059456  1421              MOVS    R1, #0x14
  08059458  D6F766FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805945C  0246              MOV     R2, R0
  0805945E  02A8              ADD     R0, SP, #0xCC+var_C4
  08059460  0090              STR     R0, [SP,#0xCC+var_CC]
  08059462  9DF80630          LDRB.W  R3, [SP,#0xCC+var_C6]
  08059466  0599              LDR     R1, [SP,#0xCC+var_B8]
  08059468  9DF81000          LDRB.W  R0, [SP,#0xCC+var_BC]
  0805946C  D6F78CFC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08059470  9DF80800          LDRB.W  R0, [SP,#0xCC+var_C4]
  08059474  8DF81800          STRB.W  R0, [SP,#0xCC+var_B4]
  08059478  1420              MOVS    R0, #0x14
  0805947A  8DF80800          STRB.W  R0, [SP,#0xCC+var_C4]
  0805947E  2FE0              B       loc_80594E0  ; XREF OUT: 0x080594E0:loc_80594E0
loc_8059480:
  ; XREF IN: 0x080593CE(Code_Near_Jump)
  08059480  C01D              ADDS    R0, R0, #7
  08059482  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059486  7878              LDRB    R0, [R7,#0x98+var_97]
  08059488  0999              LDR     R1, [SP,#0xCC+var_A8]
  0805948A  0818              ADDS    R0, R1, R0
  0805948C  5844              ADD     R0, R11
  0805948E  C01C              ADDS    R0, R0, #3
  08059490  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059494  8420              MOVS    R0, #0x84
  08059496  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  0805949A  0720              MOVS    R0, #7
  0805949C  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  080594A0  0120              MOVS    R0, #1
  080594A2  8DF81000          STRB.W  R0, [SP,#0xCC+var_BC]
  080594A6  0020              MOVS    R0, #0
  080594A8  8DF81900          STRB.W  R0, [SP,#0xCC+var_B3]
  080594AC  9AF8B300          LDRB.W  R0, [R10,#0xB3]
  080594B0  08FB0040          MLA.W   R0, R8, R0, R4
  080594B4  00F21210          ADDW    R0, R0, #0x112
  080594B8  0590              STR     R0, [SP,#0xCC+var_B8]
  080594BA  1621              MOVS    R1, #0x16
  080594BC  D6F734FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080594C0  02A9              ADD     R1, SP, #0xCC+var_C4
  080594C2  0091              STR     R1, [SP,#0xCC+var_CC]
  080594C4  9DF80630          LDRB.W  R3, [SP,#0xCC+var_C6]
  080594C8  0246              MOV     R2, R0
  080594CA  0599              LDR     R1, [SP,#0xCC+var_B8]
  080594CC  9DF81000          LDRB.W  R0, [SP,#0xCC+var_BC]
  080594D0  D6F75AFC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  080594D4  9DF80800          LDRB.W  R0, [SP,#0xCC+var_C4]
  080594D8  8DF81800          STRB.W  R0, [SP,#0xCC+var_B4]
  080594DC  8DF80880          STRB.W  R8, [SP,#0xCC+var_C4]
loc_80594E0:
  ; XREF IN: 0x0805947E(Code_Near_Jump)
  080594E0  04F19D00          ADD.W   R0, R4, #0x9D
  080594E4  407D              LDRB    R0, [R0,#(byte_200010F6 - 0x200010E1)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080594E6  0006              LSLS    R0, R0, #0x18
  080594E8  27D5              BPL     loc_805953A  ; XREF OUT: 0x0805953A:loc_805953A
  080594EA  97F84800          LDRB.W  R0, [R7,#0x98+var_50]
  080594EE  401E              SUBS    R0, R0, #1
  080594F0  8642              CMP     R6, R0
  080594F2  22D1              BNE     loc_805953A  ; XREF OUT: 0x0805953A:loc_805953A
  080594F4  9DF81800          LDRB.W  R0, [SP,#0xCC+var_B4]
  080594F8  58B1              CBZ     R0, loc_8059512  ; XREF OUT: 0x08059512:loc_8059512
  080594FA  9DF80810          LDRB.W  R1, [SP,#0xCC+var_C4]
  080594FE  8842              CMP     R0, R1
  08059500  24BF              ITT CS
  08059502  481E              SUBCS   R0, R1, #1
  08059504  8DF81800          STRBCS.W R0, [SP,#0xCC+var_B4]
  08059508  0022              MOVS    R2, #0
  0805950A  04A9              ADD     R1, SP, #0xCC+var_BC
  0805950C  01A8              ADD     R0, SP, #0xCC+var_C8
  0805950E  E1F761F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8059512:
  ; XREF IN: 0x080594F8(Code_Near_Jump)
  08059512  8520              MOVS    R0, #0x85
  08059514  8DF81C00          STRB.W  R0, [SP,#0xCC+var_B0]
  08059518  6720              MOVS    R0, #0x67 ; 'g'
  0805951A  8DF81D00          STRB.W  R0, [SP,#0xCC+var_AF]
  0805951E  8DF81E00          STRB.W  R0, [SP,#0xCC+var_AE]
  08059522  0720              MOVS    R0, #7
  08059524  8DF81F00          STRB.W  R0, [SP,#0xCC+var_AD]
  08059528  DFF8380E          LDR.W   R0, =unk_804C2C4  ; XREF OUT: 0x0804C2C4:unk_804C2C4, 0x0805A364:off_805A364
  0805952C  0390              STR     R0, [SP,#0xCC+var_C0]
  0805952E  0022              MOVS    R2, #0
  08059530  03A9              ADD     R1, SP, #0xCC+var_C0
  08059532  07A8              ADD     R0, SP, #0xCC+var_B0
  08059534  E1F709F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08059538  04E0              B       loc_8059544  ; XREF OUT: 0x08059544:loc_8059544
loc_805953A:
  ; XREF IN: 0x080594E8(Code_Near_Jump), 0x080594F2(Code_Near_Jump)
  0805953A  0022              MOVS    R2, #0
  0805953C  04A9              ADD     R1, SP, #0xCC+var_BC
  0805953E  01A8              ADD     R0, SP, #0xCC+var_C8
  08059540  E1F748F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8059544:
  ; XREF IN: 0x080593B6(Code_Near_Jump), 0x08059538(Code_Near_Jump)
  08059544  761C              ADDS    R6, R6, #1
  08059546  F6B2              UXTB    R6, R6
  08059548  97F84800          LDRB.W  R0, [R7,#0x98+var_50]
  0805954C  8642              CMP     R6, R0
  0805954E  FFF62DAF          BLT.W   loc_80593AC  ; XREF OUT: 0x080593AC:loc_80593AC
loc_8059552:
  ; XREF IN: 0x080593A8(Code_Near_Jump)
  08059552  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08059556  0028              CMP     R0, #0
  08059558  4CD0              BEQ     loc_80595F4  ; XREF OUT: 0x080595F4:loc_80595F4
  0805955A  8E20              MOVS    R0, #0x8E
  0805955C  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059560  4A20              MOVS    R0, #0x4A ; 'J'
  08059562  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059566  0C20              MOVS    R0, #0xC
  08059568  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  0805956C  0720              MOVS    R0, #7
  0805956E  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  08059572  0120              MOVS    R0, #1
  08059574  8DF81000          STRB.W  R0, [SP,#0xCC+var_BC]
  08059578  0020              MOVS    R0, #0
  0805957A  8DF81900          STRB.W  R0, [SP,#0xCC+var_B3]
  0805957E  0AAE              ADD     R6, SP, #0xCC+var_A4
  08059580  0427              MOVS    R7, #4
loc_8059582:
  ; XREF IN: 0x080595AA(Code_Near_Jump)
  08059582  0596              STR     R6, [SP,#0xCC+var_B8]
  08059584  0321              MOVS    R1, #3
  08059586  3046              MOV     R0, R6
  08059588  D6F7CEFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805958C  8DF81800          STRB.W  R0, [SP,#0xCC+var_B4]
  08059590  0022              MOVS    R2, #0
  08059592  04A9              ADD     R1, SP, #0xCC+var_BC
  08059594  01A8              ADD     R0, SP, #0xCC+var_C8
  08059596  E1F71DF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805959A  9DF80500          LDRB.W  R0, [SP,#0xCC+var_C7]
  0805959E  0930              ADDS    R0, #9
  080595A0  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  080595A4  06F20306          ADDW    R6, R6, #3
  080595A8  7F1E              SUBS    R7, R7, #1
  080595AA  EAD1              BNE     loc_8059582  ; XREF OUT: 0x08059582:loc_8059582
  080595AC  9B20              MOVS    R0, #0x9B
  080595AE  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  080595B2  4A20              MOVS    R0, #0x4A ; 'J'
  080595B4  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  080595B8  2A20              MOVS    R0, #0x2A ; '*'
  080595BA  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  080595BE  2646              MOV     R6, R4
  080595C0  0427              MOVS    R7, #4
loc_80595C2:
  ; XREF IN: 0x080595EC(Code_Near_Jump)
  080595C2  06F2F600          ADDW    R0, R6, #0xF6
  080595C6  0590              STR     R0, [SP,#0xCC+var_B8]
  080595C8  0721              MOVS    R1, #7
  080595CA  D6F7ADFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080595CE  8DF81800          STRB.W  R0, [SP,#0xCC+var_B4]
  080595D2  0022              MOVS    R2, #0
  080595D4  04A9              ADD     R1, SP, #0xCC+var_BC
  080595D6  01A8              ADD     R0, SP, #0xCC+var_C8
  080595D8  E0F7FCFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080595DC  9DF80500          LDRB.W  R0, [SP,#0xCC+var_C7]
  080595E0  0930              ADDS    R0, #9
  080595E2  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  080595E6  06F20706          ADDW    R6, R6, #7
  080595EA  7F1E              SUBS    R7, R7, #1
  080595EC  E9D1              BNE     loc_80595C2  ; XREF OUT: 0x080595C2:loc_80595C2
  080595EE  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  080595F2  28B9              CBNZ    R0, loc_8059600  ; XREF OUT: 0x08059600:loc_8059600
loc_80595F4:
  ; XREF IN: 0x08059558(Code_Near_Jump)
  080595F4  04F19D00          ADD.W   R0, R4, #0x9D
  080595F8  407D              LDRB    R0, [R0,#(byte_200010F6 - 0x200010E1)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080595FA  8006              LSLS    R0, R0, #0x1A
  080595FC  40F19180          BPL.W   loc_8059722  ; XREF OUT: 0x08059722:loc_8059722
loc_8059600:
  ; XREF IN: 0x080595F2(Code_Near_Jump)
  08059600  04F29D07          ADDW    R7, R4, #0x9D
  08059604  787D              LDRB    R0, [R7,#(byte_200010F6 - 0x200010E1)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08059606  8006              LSLS    R0, R0, #0x1A
  08059608  40F18480          BPL.W   loc_8059714  ; XREF OUT: 0x08059714:loc_8059714
  0805960C  8D20              MOVS    R0, #0x8D
  0805960E  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059612  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08059616  0028              CMP     R0, #0
  08059618  0CBF              ITE EQ
  0805961A  5920              MOVEQ   R0, #0x59 ; 'Y'
  0805961C  5C20              MOVNE   R0, #0x5C ; '\'
  0805961E  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059622  3A20              MOVS    R0, #0x3A ; ':'
  08059624  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  08059628  9DF80500          LDRB.W  R0, [SP,#0xCC+var_C7]
  0805962C  C0F16F00          RSB.W   R0, R0, #0x6F ; 'o'
  08059630  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  08059634  1621              MOVS    R1, #0x16
  08059636  01A8              ADD     R0, SP, #0xCC+var_C8
  08059638  E0F728FF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805963C  9DF80400          LDRB.W  R0, [SP,#0xCC+var_C8]
  08059640  801C              ADDS    R0, R0, #2
  08059642  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059646  9DF80500          LDRB.W  R0, [SP,#0xCC+var_C7]
  0805964A  94F89D10          LDRB.W  R1, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  0805964E  0029              CMP     R1, #0
  08059650  0CBF              ITE EQ
  08059652  C01C              ADDEQ   R0, R0, #3
  08059654  401C              ADDNE   R0, R0, #1
  08059656  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  0805965A  3620              MOVS    R0, #0x36 ; '6'
  0805965C  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  08059660  1220              MOVS    R0, #0x12
  08059662  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  08059666  DFF8000D          LDR.W   R0, =unk_804C3D4  ; XREF OUT: 0x0804C3D4:unk_804C3D4, 0x0805A368:off_805A368
  0805966A  0390              STR     R0, [SP,#0xCC+var_C0]
  0805966C  0022              MOVS    R2, #0
  0805966E  03A9              ADD     R1, SP, #0xCC+var_C0
  08059670  01A8              ADD     R0, SP, #0xCC+var_C8
  08059672  E1F76AF8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08059676  B87F              LDRB    R0, [R7,#(byte_200010FF - 0x200010E1)]  ; XREF OUT: 0x200010FF:byte_200010FF
  08059678  40B3              CBZ     R0, loc_80596CC  ; XREF OUT: 0x080596CC:loc_80596CC
  0805967A  9321              MOVS    R1, #0x93
  0805967C  8DF80410          STRB.W  R1, [SP,#0xCC+var_C8]
  08059680  94F89D10          LDRB.W  R1, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08059684  0029              CMP     R1, #0
  08059686  0CBF              ITE EQ
  08059688  6821              MOVEQ   R1, #0x68 ; 'h'
  0805968A  6921              MOVNE   R1, #0x69 ; 'i'
  0805968C  8DF80510          STRB.W  R1, [SP,#0xCC+var_C7]
  08059690  2521              MOVS    R1, #0x25 ; '%'
  08059692  8DF80610          STRB.W  R1, [SP,#0xCC+var_C6]
  08059696  0321              MOVS    R1, #3
  08059698  8DF80710          STRB.W  R1, [SP,#0xCC+var_C5]
  0805969C  0026              MOVS    R6, #0
  0805969E  DFF8CC8C          LDR.W   R8, =unk_804CA40  ; XREF OUT: 0x0804CA40:unk_804CA40, 0x0805A36C:off_805A36C
  080596A2  13D4              BMI     loc_80596CC  ; XREF OUT: 0x080596CC:loc_80596CC
  080596A4  01E0              B       loc_80596AA  ; XREF OUT: 0x080596AA:loc_80596AA
loc_80596A6:
  ; XREF IN: 0x080596CA(Code_Near_Jump)
  080596A6  242E              CMP     R6, #0x24 ; '$'
  080596A8  0CDA              BGE     loc_80596C4  ; XREF OUT: 0x080596C4:loc_80596C4
loc_80596AA:
  ; XREF IN: 0x080596A4(Code_Near_Jump)
  080596AA  9DF80400          LDRB.W  R0, [SP,#0xCC+var_C8]
  080596AE  401C              ADDS    R0, R0, #1
  080596B0  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  080596B4  CDF80C80          STR.W   R8, [SP,#0xCC+var_C0]
  080596B8  0022              MOVS    R2, #0
  080596BA  03A9              ADD     R1, SP, #0xCC+var_C0
  080596BC  01A8              ADD     R0, SP, #0xCC+var_C8
  080596BE  E1F744F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  080596C2  B87F              LDRB    R0, [R7,#(byte_200010FF - 0x200010E1)]  ; XREF OUT: 0x200010FF:byte_200010FF
loc_80596C4:
  ; XREF IN: 0x080596A8(Code_Near_Jump)
  080596C4  761C              ADDS    R6, R6, #1
  080596C6  F6B2              UXTB    R6, R6
  080596C8  B042              CMP     R0, R6
  080596CA  ECDA              BGE     loc_80596A6  ; XREF OUT: 0x080596A6:loc_80596A6
loc_80596CC:
  ; XREF IN: 0x08059678(Code_Near_Jump), 0x080596A2(Code_Near_Jump)
  080596CC  B820              MOVS    R0, #0xB8
  080596CE  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  080596D2  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  080596D6  0028              CMP     R0, #0
  080596D8  0CBF              ITE EQ
  080596DA  6620              MOVEQ   R0, #0x66 ; 'f'
  080596DC  6720              MOVNE   R0, #0x67 ; 'g'
  080596DE  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  080596E2  0A20              MOVS    R0, #0xA
  080596E4  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  080596E8  0520              MOVS    R0, #5
  080596EA  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  080596EE  0020              MOVS    R0, #0
  080596F0  8DF81000          STRB.W  R0, [SP,#0xCC+var_BC]
  080596F4  0220              MOVS    R0, #2
  080596F6  8DF81900          STRB.W  R0, [SP,#0xCC+var_B3]
  080596FA  04F2BC00          ADDW    R0, R4, #0xBC
  080596FE  0590              STR     R0, [SP,#0xCC+var_B8]
  08059700  0221              MOVS    R1, #2
  08059702  D6F711FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059706  8DF81800          STRB.W  R0, [SP,#0xCC+var_B4]
  0805970A  0022              MOVS    R2, #0
  0805970C  04A9              ADD     R1, SP, #0xCC+var_BC
  0805970E  01A8              ADD     R0, SP, #0xCC+var_C8
  08059710  E0F760FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8059714:
  ; XREF IN: 0x08059608(Code_Near_Jump)
  08059714  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08059718  18B9              CBNZ    R0, loc_8059722  ; XREF OUT: 0x08059722:loc_8059722
  0805971A  787D              LDRB    R0, [R7,#(byte_200010F6 - 0x200010E1)]  ; XREF OUT: 0x200010F6:byte_200010F6
  0805971C  8006              LSLS    R0, R0, #0x1A
  0805971E  00F11681          BMI.W   loc_805994E  ; XREF OUT: 0x0805994E:loc_805994E
loc_8059722:
  ; XREF IN: 0x080595FC(Code_Near_Jump), 0x08059718(Code_Near_Jump)
  08059722  8E20              MOVS    R0, #0x8E
  08059724  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059728  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  0805972C  0028              CMP     R0, #0
  0805972E  0CBF              ITE EQ
  08059730  5A20              MOVEQ   R0, #0x5A ; 'Z'
  08059732  2520              MOVNE   R0, #0x25 ; '%'
  08059734  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059738  0520              MOVS    R0, #5
  0805973A  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  0805973E  1D20              MOVS    R0, #0x1D
  08059740  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  08059744  DFF8646E          LDR.W   R6, =unk_804C310  ; XREF OUT: 0x0804C310:unk_804C310, 0x0805A5AC:off_805A5AC
  08059748  0396              STR     R6, [SP,#0xCC+var_C0]
  0805974A  0022              MOVS    R2, #0
  0805974C  03A9              ADD     R1, SP, #0xCC+var_C0
  0805974E  01A8              ADD     R0, SP, #0xCC+var_C8
  08059750  E0F7FBFF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08059754  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  08059758  0006              LSLS    R0, R0, #0x18
  0805975A  18D5              BPL     loc_805978E  ; XREF OUT: 0x0805978E:loc_805978E
  0805975C  8E20              MOVS    R0, #0x8E
  0805975E  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059762  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08059766  0028              CMP     R0, #0
  08059768  0CBF              ITE EQ
  0805976A  5A20              MOVEQ   R0, #0x5A ; 'Z'
  0805976C  2520              MOVNE   R0, #0x25 ; '%'
  0805976E  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059772  0320              MOVS    R0, #3
  08059774  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  08059778  0520              MOVS    R0, #5
  0805977A  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  0805977E  06F11000          ADD.W   R0, R6, #0x10
  08059782  0390              STR     R0, [SP,#0xCC+var_C0]
  08059784  0022              MOVS    R2, #0
  08059786  03A9              ADD     R1, SP, #0xCC+var_C0
  08059788  01A8              ADD     R0, SP, #0xCC+var_C8
  0805978A  E0F7DEFF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_805978E:
  ; XREF IN: 0x0805975A(Code_Near_Jump)
  0805978E  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08059792  0028              CMP     R0, #0
  08059794  0CBF              ITE EQ
  08059796  5A20              MOVEQ   R0, #0x5A ; 'Z'
  08059798  2520              MOVNE   R0, #0x25 ; '%'
  0805979A  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  0805979E  0220              MOVS    R0, #2
  080597A0  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  080597A4  0520              MOVS    R0, #5
  080597A6  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  080597AA  06F10800          ADD.W   R0, R6, #8
  080597AE  0390              STR     R0, [SP,#0xCC+var_C0]
  080597B0  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  080597B4  4006              LSLS    R0, R0, #0x19
  080597B6  07D5              BPL     loc_80597C8  ; XREF OUT: 0x080597C8:loc_80597C8
  080597B8  9220              MOVS    R0, #0x92
  080597BA  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  080597BE  0022              MOVS    R2, #0
  080597C0  03A9              ADD     R1, SP, #0xCC+var_C0
  080597C2  01A8              ADD     R0, SP, #0xCC+var_C8
  080597C4  E0F7C1FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_80597C8:
  ; XREF IN: 0x080597B6(Code_Near_Jump)
  080597C8  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  080597CC  8006              LSLS    R0, R0, #0x1A
  080597CE  07D5              BPL     loc_80597E0  ; XREF OUT: 0x080597E0:loc_80597E0
  080597D0  9520              MOVS    R0, #0x95
  080597D2  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  080597D6  0022              MOVS    R2, #0
  080597D8  03A9              ADD     R1, SP, #0xCC+var_C0
  080597DA  01A8              ADD     R0, SP, #0xCC+var_C8
  080597DC  E0F7B5FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_80597E0:
  ; XREF IN: 0x080597CE(Code_Near_Jump)
  080597E0  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  080597E4  C006              LSLS    R0, R0, #0x1B
  080597E6  07D5              BPL     loc_80597F8  ; XREF OUT: 0x080597F8:loc_80597F8
  080597E8  9820              MOVS    R0, #0x98
  080597EA  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  080597EE  0022              MOVS    R2, #0
  080597F0  03A9              ADD     R1, SP, #0xCC+var_C0
  080597F2  01A8              ADD     R0, SP, #0xCC+var_C8
  080597F4  E0F7A9FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_80597F8:
  ; XREF IN: 0x080597E6(Code_Near_Jump)
  080597F8  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  080597FC  0028              CMP     R0, #0
  080597FE  0CBF              ITE EQ
  08059800  5A20              MOVEQ   R0, #0x5A ; 'Z'
  08059802  2520              MOVNE   R0, #0x25 ; '%'
  08059804  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059808  0220              MOVS    R0, #2
  0805980A  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  0805980E  0520              MOVS    R0, #5
  08059810  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  08059814  06F10800          ADD.W   R0, R6, #8
  08059818  0390              STR     R0, [SP,#0xCC+var_C0]
  0805981A  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  0805981E  0007              LSLS    R0, R0, #0x1C
  08059820  07D5              BPL     loc_8059832  ; XREF OUT: 0x08059832:loc_8059832
  08059822  9F20              MOVS    R0, #0x9F
  08059824  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059828  0022              MOVS    R2, #0
  0805982A  03A9              ADD     R1, SP, #0xCC+var_C0
  0805982C  01A8              ADD     R0, SP, #0xCC+var_C8
  0805982E  E0F78CFF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_8059832:
  ; XREF IN: 0x08059820(Code_Near_Jump)
  08059832  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  08059836  4007              LSLS    R0, R0, #0x1D
  08059838  07D5              BPL     loc_805984A  ; XREF OUT: 0x0805984A:loc_805984A
  0805983A  A220              MOVS    R0, #0xA2
  0805983C  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059840  0022              MOVS    R2, #0
  08059842  03A9              ADD     R1, SP, #0xCC+var_C0
  08059844  01A8              ADD     R0, SP, #0xCC+var_C8
  08059846  E0F780FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_805984A:
  ; XREF IN: 0x08059838(Code_Near_Jump)
  0805984A  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  0805984E  8007              LSLS    R0, R0, #0x1E
  08059850  07D5              BPL     loc_8059862  ; XREF OUT: 0x08059862:loc_8059862
  08059852  A520              MOVS    R0, #0xA5
  08059854  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059858  0022              MOVS    R2, #0
  0805985A  03A9              ADD     R1, SP, #0xCC+var_C0
  0805985C  01A8              ADD     R0, SP, #0xCC+var_C8
  0805985E  E0F774FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_8059862:
  ; XREF IN: 0x08059850(Code_Near_Jump)
  08059862  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  08059866  C007              LSLS    R0, R0, #0x1F
  08059868  18D5              BPL     loc_805989C  ; XREF OUT: 0x0805989C:loc_805989C
  0805986A  A820              MOVS    R0, #0xA8
  0805986C  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059870  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08059874  0028              CMP     R0, #0
  08059876  0CBF              ITE EQ
  08059878  5A20              MOVEQ   R0, #0x5A ; 'Z'
  0805987A  2520              MOVNE   R0, #0x25 ; '%'
  0805987C  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059880  0320              MOVS    R0, #3
  08059882  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  08059886  0520              MOVS    R0, #5
  08059888  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  0805988C  06F11800          ADD.W   R0, R6, #0x18
  08059890  0390              STR     R0, [SP,#0xCC+var_C0]
  08059892  0022              MOVS    R2, #0
  08059894  03A9              ADD     R1, SP, #0xCC+var_C0
  08059896  01A8              ADD     R0, SP, #0xCC+var_C8
  08059898  E0F757FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_805989C:
  ; XREF IN: 0x08059868(Code_Near_Jump)
  0805989C  002D              CMP     R5, #0
  0805989E  14BF              ITE NE
  080598A0  1B26              MOVNE   R6, #0x1B
  080598A2  0E26              MOVEQ   R6, #0xE
  080598A4  002D              CMP     R5, #0
  080598A6  14BF              ITE NE
  080598A8  2B25              MOVNE   R5, #0x2B ; '+'
  080598AA  6025              MOVEQ   R5, #0x60 ; '`'
  080598AC  3246              MOV     R2, R6
  080598AE  2946              MOV     R1, R5
  080598B0  9020              MOVS    R0, #0x90
  080598B2  E4F7A8FE          BL      sub_803E606  ; XREF OUT: 0x0803E606:sub_803E606
  080598B6  94F8F400          LDRB.W  R0, [R4,#(byte_20001138 - 0x20001044)]  ; XREF OUT: 0x20001138:byte_20001138
  080598BA  40B1              CBZ     R0, loc_80598CE  ; XREF OUT: 0x080598CE:loc_80598CE
  080598BC  3628              CMP     R0, #0x36 ; '6'
  080598BE  3246              MOV     R2, R6
  080598C0  2946              MOV     R1, R5
  080598C2  3ABF              ITTE CC
  080598C4  7038              SUBCC   R0, #0x70 ; 'p'
  080598C6  C0B2              UXTBCC  R0, R0
  080598C8  C520              MOVCS   R0, #0xC5
  080598CA  D5F716FC          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
loc_80598CE:
  ; XREF IN: 0x080598BA(Code_Near_Jump)
  080598CE  04F1F400          ADD.W   R0, R4, #0xF4
  080598D2  4078              LDRB    R0, [R0,#(byte_20001139 - 0x20001138)]  ; XREF OUT: 0x20001139:byte_20001139
  080598D4  40B1              CBZ     R0, loc_80598E8  ; XREF OUT: 0x080598E8:loc_80598E8
  080598D6  3628              CMP     R0, #0x36 ; '6'
  080598D8  3246              MOV     R2, R6
  080598DA  2946              MOV     R1, R5
  080598DC  3ABF              ITTE CC
  080598DE  7038              SUBCC   R0, #0x70 ; 'p'
  080598E0  C0B2              UXTBCC  R0, R0
  080598E2  C520              MOVCS   R0, #0xC5
  080598E4  D5F709FC          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
loc_80598E8:
  ; XREF IN: 0x080598D4(Code_Near_Jump)
  080598E8  04F19D00          ADD.W   R0, R4, #0x9D
  080598EC  407D              LDRB    R0, [R0,#(byte_200010F6 - 0x200010E1)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080598EE  4006              LSLS    R0, R0, #0x19
  080598F0  2DD5              BPL     loc_805994E  ; XREF OUT: 0x0805994E:loc_805994E
  080598F2  B620              MOVS    R0, #0xB6
  080598F4  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  080598F8  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  080598FC  0028              CMP     R0, #0
  080598FE  0CBF              ITE EQ
  08059900  5920              MOVEQ   R0, #0x59 ; 'Y'
  08059902  2420              MOVNE   R0, #0x24 ; '$'
  08059904  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059908  1020              MOVS    R0, #0x10
  0805990A  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  0805990E  0920              MOVS    R0, #9
  08059910  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  08059914  1621              MOVS    R1, #0x16
  08059916  01A8              ADD     R0, SP, #0xCC+var_C8
  08059918  E0F7B8FD          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805991C  B720              MOVS    R0, #0xB7
  0805991E  8DF80400          STRB.W  R0, [SP,#0xCC+var_C8]
  08059922  94F89D00          LDRB.W  R0, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08059926  0028              CMP     R0, #0
  08059928  0CBF              ITE EQ
  0805992A  5A20              MOVEQ   R0, #0x5A ; 'Z'
  0805992C  2520              MOVNE   R0, #0x25 ; '%'
  0805992E  8DF80500          STRB.W  R0, [SP,#0xCC+var_C7]
  08059932  0F20              MOVS    R0, #0xF
  08059934  8DF80600          STRB.W  R0, [SP,#0xCC+var_C6]
  08059938  0720              MOVS    R0, #7
  0805993A  8DF80700          STRB.W  R0, [SP,#0xCC+var_C5]
  0805993E  DFF8700C          LDR.W   R0, =unk_804C2DC  ; XREF OUT: 0x0804C2DC:unk_804C2DC, 0x0805A5B0:off_805A5B0
  08059942  0390              STR     R0, [SP,#0xCC+var_C0]
  08059944  0022              MOVS    R2, #0
  08059946  03A9              ADD     R1, SP, #0xCC+var_C0
  08059948  01A8              ADD     R0, SP, #0xCC+var_C8
  0805994A  E0F7FEFE          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_805994E:
  ; XREF IN: 0x0805971E(Code_Near_Jump), 0x080598F0(Code_Near_Jump)
  0805994E  E2F7DEFB          BL      sub_803C10E  ; XREF OUT: 0x0803C10E:sub_803C10E
  08059952  33B0              ADD     SP, SP, #0xCC
  08059954  BDE8F08F          POP.W   {R4-R11,PC}
