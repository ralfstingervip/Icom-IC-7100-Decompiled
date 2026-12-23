; ============================================================================
; Function: sub_8041510
; Address:  0x08041510 - 0x08041746 (size=566 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C39A (sub_803C1F4) [Code_Near_Call]
; Callees (10):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x08040B4C (sub_8040B4C) [Code_Near_Call]
;   -> 0x0802E2C4 (sub_802E2C4) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8041510:
  ; XREF IN: 0x0803C39A(Code_Near_Call)
  08041510  2DE9F84F          PUSH.W  {R3-R11,LR}
  08041514  84B0              SUB     SP, SP, #0x10
  08041516  0446              MOV     R4, R0
  08041518  8A46              MOV     R10, R1
  0804151A  9346              MOV     R11, R2
  0804151C  DDF83890          LDR.W   R9, [SP,#0x38+arg_0]
  08041520  109D              LDR     R5, [SP,#0x38+arg_8]
  08041522  DFF82C67          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  08041526  02AA              ADD     R2, SP, #0x38+var_30
  08041528  0021              MOVS    R1, #0
  0804152A  3046              MOV     R0, R6
  0804152C  FEF7BBFF          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08041530  DFF81877          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  08041534  9BF80000          LDRB.W  R0, [R11]
  08041538  401D              ADDS    R0, R0, #5
  0804153A  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804153C  9BF80100          LDRB.W  R0, [R11,#1]
  08041540  801C              ADDS    R0, R0, #2
  08041542  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041544  9C20              MOVS    R0, #0x9C
  08041546  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041548  0C20              MOVS    R0, #0xC
  0804154A  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  0804154C  0020              MOVS    R0, #0
  0804154E  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041550  9DF81080          LDRB.W  R8, [SP,#0x38+var_28]
  08041554  1920              MOVS    R0, #0x19
  08041556  00FB0844          MLA.W   R4, R0, R8, R4
  0804155A  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804155C  BAF1010F          CMP.W   R10, #1
  08041560  29D1              BNE     loc_80415B6  ; XREF OUT: 0x080415B6:loc_80415B6
  08041562  DFF888A8          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08041DEC:off_8041DEC, 0x0805B75C:unk_805B75C
  08041566  0728              CMP     R0, #7
  08041568  0BD1              BNE     loc_8041582  ; XREF OUT: 0x08041582:loc_8041582
  0804156A  E07A              LDRB    R0, [R4,#0xB]
  0804156C  A17A              LDRB    R1, [R4,#0xA]
  0804156E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041572  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08041576  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804157A  8078              LDRB    R0, [R0,#2]
  0804157C  08B1              CBZ     R0, loc_8041582  ; XREF OUT: 0x08041582:loc_8041582
  0804157E  0620              MOVS    R0, #6
  08041580  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041582:
  ; XREF IN: 0x08041568(Code_Near_Jump), 0x0804157C(Code_Near_Jump)
  08041582  E07A              LDRB    R0, [R4,#0xB]
  08041584  A17A              LDRB    R1, [R4,#0xA]
  08041586  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804158A  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804158E  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041592  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08041596  8068              LDR     R0, [R0,#8]
  08041598  EFF7C0F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804159C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804159E  E07A              LDRB    R0, [R4,#0xB]
  080415A0  A17A              LDRB    R1, [R4,#0xA]
  080415A2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080415A6  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080415AA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080415AE  00EBC900          ADD.W   R0, R0, R9,LSL#3
  080415B2  8068              LDR     R0, [R0,#8]
  080415B4  4FE0              B       loc_8041656  ; XREF OUT: 0x08041656:loc_8041656
loc_80415B6:
  ; XREF IN: 0x08041560(Code_Near_Jump)
  080415B6  BAF1020F          CMP.W   R10, #2
  080415BA  23D1              BNE     loc_8041604  ; XREF OUT: 0x08041604:loc_8041604
  080415BC  DFF898A6          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x08041C58:off_8041C58, 0x080559A4:unk_80559A4
  080415C0  0728              CMP     R0, #7
  080415C2  09D1              BNE     loc_80415D8  ; XREF OUT: 0x080415D8:loc_80415D8
  080415C4  E07A              LDRB    R0, [R4,#0xB]
  080415C6  A17A              LDRB    R1, [R4,#0xA]
  080415C8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080415CC  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080415D0  C079              LDRB    R0, [R0,#7]
  080415D2  08B1              CBZ     R0, loc_80415D8  ; XREF OUT: 0x080415D8:loc_80415D8
  080415D4  0620              MOVS    R0, #6
  080415D6  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80415D8:
  ; XREF IN: 0x080415C2(Code_Near_Jump), 0x080415D2(Code_Near_Jump)
  080415D8  E07A              LDRB    R0, [R4,#0xB]
  080415DA  A17A              LDRB    R1, [R4,#0xA]
  080415DC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080415E0  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080415E4  00EBC900          ADD.W   R0, R0, R9,LSL#3
  080415E8  0069              LDR     R0, [R0,#0x10]
  080415EA  EFF797F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080415EE  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080415F0  E07A              LDRB    R0, [R4,#0xB]
  080415F2  A17A              LDRB    R1, [R4,#0xA]
  080415F4  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080415F8  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080415FC  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08041600  0069              LDR     R0, [R0,#0x10]
  08041602  28E0              B       loc_8041656  ; XREF OUT: 0x08041656:loc_8041656
loc_8041604:
  ; XREF IN: 0x080415BA(Code_Near_Jump)
  08041604  DFF84CA6          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08041C54:off_8041C54, 0x08065844:unk_8065844
  08041608  0728              CMP     R0, #7
  0804160A  0BD1              BNE     loc_8041624  ; XREF OUT: 0x08041624:loc_8041624
  0804160C  E07A              LDRB    R0, [R4,#0xB]
  0804160E  A17A              LDRB    R1, [R4,#0xA]
  08041610  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041614  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041618  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804161C  4078              LDRB    R0, [R0,#1]
  0804161E  08B1              CBZ     R0, loc_8041624  ; XREF OUT: 0x08041624:loc_8041624
  08041620  0620              MOVS    R0, #6
  08041622  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041624:
  ; XREF IN: 0x0804160A(Code_Near_Jump), 0x0804161E(Code_Near_Jump)
  08041624  E07A              LDRB    R0, [R4,#0xB]
  08041626  A17A              LDRB    R1, [R4,#0xA]
  08041628  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804162C  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041630  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041634  00EB8900          ADD.W   R0, R0, R9,LSL#2
  08041638  4068              LDR     R0, [R0,#4]
  0804163A  EFF76FF8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804163E  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041640  E07A              LDRB    R0, [R4,#0xB]
  08041642  A17A              LDRB    R1, [R4,#0xA]
  08041644  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041648  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804164C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041650  00EB8900          ADD.W   R0, R0, R9,LSL#2
  08041654  4068              LDR     R0, [R0,#4]
loc_8041656:
  ; XREF IN: 0x080415B4(Code_Near_Jump), 0x08041602(Code_Near_Jump)
  08041656  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041658  0195              STR     R5, [SP,#0x38+var_34]
  0804165A  0F98              LDR     R0, [SP,#0x38+arg_4]
  0804165C  0090              STR     R0, [SP,#0x38+var_38]
  0804165E  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041660  3246              MOV     R2, R6
  08041662  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08041666  0020              MOVS    R0, #0
  08041668  FCF744FF          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0804166C  2878              LDRB    R0, [R5]
  0804166E  0090              STR     R0, [SP,#0x38+var_38]
  08041670  0F98              LDR     R0, [SP,#0x38+arg_4]
  08041672  0378              LDRB    R3, [R0]
  08041674  0022              MOVS    R2, #0
  08041676  3146              MOV     R1, R6
  08041678  3846              MOV     R0, R7
  0804167A  F8F7F0FF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0804167E  DFF8149C          LDR.W   R9, =unk_20001F44  ; XREF OUT: 0x08042294:off_8042294, 0x20001F44:unk_20001F44
  08041682  2022              MOVS    R2, #0x20 ; ' '
  08041684  0521              MOVS    R1, #5
  08041686  4846              MOV     R0, R9
  08041688  FFF760FA          BL      sub_8040B4C  ; XREF OUT: 0x08040B4C:sub_8040B4C
  0804168C  DFF8084C          LDR.W   R4, =byte_20001FAF  ; XREF OUT: 0x08042298:off_8042298, 0x20001FAF:byte_20001FAF
  08041690  02AA              ADD     R2, SP, #0x38+var_30
  08041692  0021              MOVS    R1, #0
  08041694  2046              MOV     R0, R4
  08041696  FEF706FF          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0804169A  4E20              MOVS    R0, #0x4E ; 'N'
  0804169C  DFF8F01B          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08042290:off_8042290, 0x20001044:unk_20001044
  080416A0  00FB081A          MLA.W   R10, R0, R8, R1
  080416A4  4A46              MOV     R2, R9
  080416A6  9AF81C11          LDRB.W  R1, [R10,#0x11C]
  080416AA  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001FAF:byte_20001FAF
  080416AC  ECF70AFE          BL      sub_802E2C4  ; XREF OUT: 0x0802E2C4:sub_802E2C4
  080416B0  0521              MOVS    R1, #5
  080416B2  4846              MOV     R0, R9
  080416B4  EEF738FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080416B8  0021              MOVS    R1, #0
  080416BA  0091              STR     R1, [SP,#0x38+var_38]
  080416BC  0023              MOVS    R3, #0
  080416BE  0246              MOV     R2, R0
  080416C0  4946              MOV     R1, R9
  080416C2  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001FAF:byte_20001FAF
  080416C4  EEF760FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  080416C8  8046              MOV     R8, R0
  080416CA  0AF2121A          ADDW    R10, R10, #0x112
  080416CE  0020              MOVS    R0, #0
  080416D0  0090              STR     R0, [SP,#0x38+var_38]
  080416D2  0346              MOV     R3, R0
  080416D4  0A22              MOVS    R2, #0xA
  080416D6  5146              MOV     R1, R10
  080416D8  0320              MOVS    R0, #3
  080416DA  EEF755FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  080416DE  0546              MOV     R5, R0
  080416E0  9BF80000          LDRB.W  R0, [R11]
  080416E4  5F38              SUBS    R0, #0x5F ; '_'
  080416E6  401B              SUBS    R0, R0, R5
  080416E8  A0EB0800          SUB.W   R0, R0, R8
  080416EC  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080416EE  9BF80100          LDRB.W  R0, [R11,#1]
  080416F2  0F30              ADDS    R0, #0xF
  080416F4  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080416F6  BD70              STRB    R5, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080416F8  0320              MOVS    R0, #3
  080416FA  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080416FC  0020              MOVS    R0, #0
  080416FE  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041700  0A21              MOVS    R1, #0xA
  08041702  5046              MOV     R0, R10
  08041704  EEF710FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08041708  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804170A  C6F804A0          STR.W   R10, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804170E  0022              MOVS    R2, #0
  08041710  3146              MOV     R1, R6
  08041712  3846              MOV     R0, R7
  08041714  F8F75EFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08041718  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804171A  2818              ADDS    R0, R5, R0
  0804171C  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804171E  87F80280          STRB.W  R8, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041722  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001FAF:byte_20001FAF
  08041724  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041726  0220              MOVS    R0, #2
  08041728  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804172A  0521              MOVS    R1, #5
  0804172C  4846              MOV     R0, R9
  0804172E  EEF7FBFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08041732  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041734  C6F80490          STR.W   R9, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041738  0022              MOVS    R2, #0
  0804173A  3146              MOV     R1, R6
  0804173C  3846              MOV     R0, R7
  0804173E  F8F749FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08041742  00F089BC          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
