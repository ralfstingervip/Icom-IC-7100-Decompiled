; ============================================================================
; Function: sub_8043764
; Address:  0x08043764 - 0x080438FA (size=406 bytes, chunks=1)
; Callers (7):
;   <- 0x0803C5CC (sub_803C1F4) [Code_Near_Call]
;   <- 0x08041A74 (sub_804192E) [Code_Near_Jump]
;   <- 0x08041B92 (sub_8041A7A) [Code_Near_Jump]
;   <- 0x08041C44 (sub_8041B98) [Code_Near_Jump]
;   <- 0x08043B08 (sub_8043A00) [Code_Near_Jump]
;   <- 0x08044710 (sub_804463C) [Code_Near_Jump]
;   <- 0x08044DA0 (sub_8044D1A) [Code_Near_Jump]
; Callees (5):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Jump]
; ============================================================================

sub_8043764:
  ; XREF IN: 0x0803C5CC(Code_Near_Call)
  08043764  2DE9F04F          PUSH.W  {R4-R11,LR}
  08043768  83B0              SUB     SP, SP, #0xC
  0804376A  0C46              MOV     R4, R1
  0804376C  1546              MOV     R5, R2
  0804376E  9A46              MOV     R10, R3
  08043770  DDF830B0          LDR.W   R11, [SP,#0x30+arg_0]
  08043774  4E20              MOVS    R0, #0x4E ; 'N'
  08043776  DFF84015          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  0804377A  00FB0518          MLA.W   R8, R0, R5, R1
  0804377E  08F21319          ADDW    R9, R8, #0x113
  08043782  2078              LDRB    R0, [R4]
  08043784  401D              ADDS    R0, R0, #5
  08043786  DFF8886D          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  0804378A  DFF8C47B          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  0804378E  98F81211          LDRB.W  R1, [R8,#0x112]
  08043792  0029              CMP     R1, #0
  08043794  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043796  6078              LDRB    R0, [R4,#1]
  08043798  31D1              BNE     loc_80437FE  ; XREF OUT: 0x080437FE:loc_80437FE
  0804379A  801C              ADDS    R0, R0, #2
  0804379C  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804379E  3F20              MOVS    R0, #0x3F ; '?'
  080437A0  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080437A2  0C20              MOVS    R0, #0xC
  080437A4  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080437A6  0A21              MOVS    R1, #0xA
  080437A8  4846              MOV     R0, R9
  080437AA  ECF7BDFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080437AE  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080437B0  C6F80490          STR.W   R9, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080437B4  0020              MOVS    R0, #0
  080437B6  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080437B8  0720              MOVS    R0, #7
  080437BA  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080437BC  0022              MOVS    R2, #0
  080437BE  3146              MOV     R1, R6
  080437C0  3846              MOV     R0, R7
  080437C2  F6F707FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080437C6  2078              LDRB    R0, [R4]
  080437C8  4C30              ADDS    R0, #0x4C ; 'L'
  080437CA  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080437CC  6078              LDRB    R0, [R4,#1]
  080437CE  801C              ADDS    R0, R0, #2
  080437D0  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080437D2  3020              MOVS    R0, #0x30 ; '0'
  080437D4  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080437D6  0C20              MOVS    R0, #0xC
  080437D8  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080437DA  08F21D15          ADDW    R5, R8, #0x11D
  080437DE  0821              MOVS    R1, #8
  080437E0  2846              MOV     R0, R5
  080437E2  ECF7A1FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080437E6  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080437E8  7560              STR     R5, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080437EA  0220              MOVS    R0, #2
  080437EC  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080437EE  0720              MOVS    R0, #7
  080437F0  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080437F2  0022              MOVS    R2, #0
  080437F4  3146              MOV     R1, R6
  080437F6  3846              MOV     R0, R7
  080437F8  F6F7ECFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080437FC  24E0              B       loc_8043848  ; XREF OUT: 0x08043848:loc_8043848
loc_80437FE:
  ; XREF IN: 0x08043798(Code_Near_Jump)
  080437FE  801C              ADDS    R0, R0, #2
  08043800  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043802  9C20              MOVS    R0, #0x9C
  08043804  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043806  0C20              MOVS    R0, #0xC
  08043808  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  0804380A  1321              MOVS    R1, #0x13
  0804380C  4846              MOV     R0, R9
  0804380E  ECF78BFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043812  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043814  C6F80490          STR.W   R9, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043818  0020              MOVS    R0, #0
  0804381A  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804381C  0720              MOVS    R0, #7
  0804381E  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043820  CDF804B0          STR.W   R11, [SP,#0x30+var_2C]
  08043824  CDF800A0          STR.W   R10, [SP,#0x30+var_30]
  08043828  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804382A  3246              MOV     R2, R6
  0804382C  2946              MOV     R1, R5
  0804382E  0020              MOVS    R0, #0
  08043830  FAF760FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08043834  9BF80000          LDRB.W  R0, [R11]
  08043838  0090              STR     R0, [SP,#0x30+var_30]
  0804383A  9AF80030          LDRB.W  R3, [R10]
  0804383E  0022              MOVS    R2, #0
  08043840  3146              MOV     R1, R6
  08043842  3846              MOV     R0, R7
  08043844  F6F70BFF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_8043848:
  ; XREF IN: 0x080437FC(Code_Near_Jump)
  08043848  2078              LDRB    R0, [R4]
  0804384A  0C30              ADDS    R0, #0xC
  0804384C  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804384E  6078              LDRB    R0, [R4,#1]
  08043850  1130              ADDS    R0, #0x11
  08043852  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043854  3820              MOVS    R0, #0x38 ; '8'
  08043856  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043858  0A20              MOVS    R0, #0xA
  0804385A  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  0804385C  08F22615          ADDW    R5, R8, #0x126
  08043860  0A21              MOVS    R1, #0xA
  08043862  2846              MOV     R0, R5
  08043864  ECF760FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043868  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804386A  7560              STR     R5, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804386C  0220              MOVS    R0, #2
  0804386E  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043870  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043872  0022              MOVS    R2, #0
  08043874  3146              MOV     R1, R6
  08043876  3846              MOV     R0, R7
  08043878  F6F7ACFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0804387C  2078              LDRB    R0, [R4]
  0804387E  4C30              ADDS    R0, #0x4C ; 'L'
  08043880  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043882  6078              LDRB    R0, [R4,#1]
  08043884  1130              ADDS    R0, #0x11
  08043886  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043888  2420              MOVS    R0, #0x24 ; '$'
  0804388A  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804388C  0A20              MOVS    R0, #0xA
  0804388E  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043890  08F23015          ADDW    R5, R8, #0x130
  08043894  0621              MOVS    R1, #6
  08043896  2846              MOV     R0, R5
  08043898  ECF746FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0804389C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804389E  7560              STR     R5, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080438A0  0020              MOVS    R0, #0
  080438A2  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080438A4  0220              MOVS    R0, #2
  080438A6  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080438A8  0022              MOVS    R2, #0
  080438AA  3146              MOV     R1, R6
  080438AC  3846              MOV     R0, R7
  080438AE  F6F791FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080438B2  2078              LDRB    R0, [R4]
  080438B4  7930              ADDS    R0, #0x79 ; 'y'
  080438B6  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080438B8  6078              LDRB    R0, [R4,#1]
  080438BA  1130              ADDS    R0, #0x11
  080438BC  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080438BE  2820              MOVS    R0, #0x28 ; '('
  080438C0  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080438C2  0A20              MOVS    R0, #0xA
  080438C4  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080438C6  08F23614          ADDW    R4, R8, #0x136
  080438CA  0821              MOVS    R1, #8
  080438CC  2046              MOV     R0, R4
  080438CE  ECF72BFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080438D2  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080438D4  7460              STR     R4, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080438D6  0220              MOVS    R0, #2
  080438D8  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080438DA  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080438DC  0022              MOVS    R2, #0
  080438DE  3146              MOV     R1, R6
  080438E0  3846              MOV     R0, R7
  080438E2  05E0              B       loc_80438F0  ; XREF OUT: 0x080438F0:loc_80438F0
off_80438E4:
  ; XREF IN: 0x08042BA8(Data_Read), 0x08042D8E(Data_Read), 0x08042FC6(Data_Read), 0x080434F0(Data_Read)
  080438E4  5CB70508          DCD unk_805B75C  ; XREF OUT: 0x0805B75C:unk_805B75C
loc_80438E8:
  ; XREF IN: 0x08041A74(Code_Near_Jump), 0x08041B92(Code_Near_Jump), 0x08041C44(Code_Near_Jump)
  080438E8  7060              STR     R0, [R6,#4]
  080438EA  0022              MOVS    R2, #0
  080438EC  3146              MOV     R1, R6
loc_80438EE:
  ; XREF IN: 0x08044DA0(Code_Near_Jump)
  080438EE  2846              MOV     R0, R5
loc_80438F0:
  ; XREF IN: 0x080438E2(Code_Near_Jump), 0x08044710(Code_Near_Jump)
  080438F0  03B0              ADD     SP, SP, #0xC
loc_80438F2:
  ; XREF IN: 0x08043B08(Code_Near_Jump)
  080438F2  BDE8F04F          POP.W   {R4-R11,LR}
  080438F6  F6F76DBE          B.W     sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
