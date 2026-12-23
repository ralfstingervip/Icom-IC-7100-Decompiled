; ============================================================================
; Function: sub_80448D4
; Address:  0x080448D4 - 0x08044C6A (size=918 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C694 (sub_803C1F4) [Code_Near_Call]
; Callees (8):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_80448D4:
  ; XREF IN: 0x0803C694(Code_Near_Call)
  080448D4  2DE9F64F          PUSH.W  {R1,R2,R4-R11,LR}
  080448D8  83B0              SUB     SP, SP, #0xC
  080448DA  0746              MOV     R7, R0
  080448DC  9946              MOV     R9, R3
  080448DE  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  080448E2  0F9E              LDR     R6, [SP,#0x38+arg_4]
  080448E4  DDF840B0          LDR.W   R11, [SP,#0x38+arg_8]
  080448E8  DFF81045          LDR.W   R4, =byte_20001F04  ; XREF OUT: 0x08044DFC:off_8044DFC, 0x20001F04:byte_20001F04
  080448EC  02AA              ADD     R2, SP, #0x38+var_30
  080448EE  0021              MOVS    R1, #0
  080448F0  2046              MOV     R0, R4
  080448F2  FBF7D8FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080448F6  DFF80055          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08044DF8:off_8044DF8, 0x20001F78:byte_20001F78
  080448FA  0498              LDR     R0, [SP,#0x38+var_28]
  080448FC  0078              LDRB    R0, [R0]
  080448FE  401D              ADDS    R0, R0, #5
  08044900  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044902  0498              LDR     R0, [SP,#0x38+var_28]
  08044904  4078              LDRB    R0, [R0,#1]
  08044906  801C              ADDS    R0, R0, #2
  08044908  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804490A  9C20              MOVS    R0, #0x9C
  0804490C  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804490E  0020              MOVS    R0, #0
  08044910  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044912  1920              MOVS    R0, #0x19
  08044914  00FB09FA          MUL.W   R10, R0, R9
  08044918  5744              ADD     R7, R10
  0804491A  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804491C  9DF80C10          LDRB.W  R1, [SP,#0x38+var_2C]
  08044920  0129              CMP     R1, #1
  08044922  2DD1              BNE     loc_8044980  ; XREF OUT: 0x08044980:loc_8044980
  08044924  0728              CMP     R0, #7
  08044926  0DD1              BNE     loc_8044944  ; XREF OUT: 0x08044944:loc_8044944
  08044928  F87A              LDRB    R0, [R7,#0xB]
  0804492A  B97A              LDRB    R1, [R7,#0xA]
  0804492C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044930  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08044934  DFF8CC04          LDR.W   R0, =unk_805B75C  ; XREF OUT: 0x08044E04:off_8044E04, 0x0805B75C:unk_805B75C
  08044938  00EB8100          ADD.W   R0, R0, R1,LSL#2
  0804493C  8078              LDRB    R0, [R0,#2]
  0804493E  08B1              CBZ     R0, loc_8044944  ; XREF OUT: 0x08044944:loc_8044944
  08044940  0620              MOVS    R0, #6
  08044942  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8044944:
  ; XREF IN: 0x08044926(Code_Near_Jump), 0x0804493E(Code_Near_Jump)
  08044944  F87A              LDRB    R0, [R7,#0xB]
  08044946  B97A              LDRB    R1, [R7,#0xA]
  08044948  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804494C  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08044950  DFF8B004          LDR.W   R0, =unk_805B75C  ; XREF OUT: 0x08044E04:off_8044E04, 0x0805B75C:unk_805B75C
  08044954  00EB8100          ADD.W   R0, R0, R1,LSL#2
  08044958  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0804495C  8068              LDR     R0, [R0,#8]
  0804495E  EBF7DDFE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08044962  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044964  F87A              LDRB    R0, [R7,#0xB]
  08044966  B97A              LDRB    R1, [R7,#0xA]
  08044968  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804496C  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08044970  DFF89004          LDR.W   R0, =unk_805B75C  ; XREF OUT: 0x08044E04:off_8044E04, 0x0805B75C:unk_805B75C
  08044974  00EB8100          ADD.W   R0, R0, R1,LSL#2
  08044978  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0804497C  8068              LDR     R0, [R0,#8]
  0804497E  56E0              B       loc_8044A2E  ; XREF OUT: 0x08044A2E:loc_8044A2E
loc_8044980:
  ; XREF IN: 0x08044922(Code_Near_Jump)
  08044980  0229              CMP     R1, #2
  08044982  27D1              BNE     loc_80449D4  ; XREF OUT: 0x080449D4:loc_80449D4
  08044984  0728              CMP     R0, #7
  08044986  0BD1              BNE     loc_80449A0  ; XREF OUT: 0x080449A0:loc_80449A0
  08044988  F87A              LDRB    R0, [R7,#0xB]
  0804498A  B97A              LDRB    R1, [R7,#0xA]
  0804498C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044990  DFF86014          LDR.W   R1, =unk_80559A4  ; XREF OUT: 0x08044DF4:off_8044DF4, 0x080559A4:unk_80559A4
  08044994  01EB4010          ADD.W   R0, R1, R0,LSL#5
  08044998  C079              LDRB    R0, [R0,#7]
  0804499A  08B1              CBZ     R0, loc_80449A0  ; XREF OUT: 0x080449A0:loc_80449A0
  0804499C  0620              MOVS    R0, #6
  0804499E  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80449A0:
  ; XREF IN: 0x08044986(Code_Near_Jump), 0x0804499A(Code_Near_Jump)
  080449A0  F87A              LDRB    R0, [R7,#0xB]
  080449A2  B97A              LDRB    R1, [R7,#0xA]
  080449A4  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080449A8  DFF84814          LDR.W   R1, =unk_80559A4  ; XREF OUT: 0x08044DF4:off_8044DF4, 0x080559A4:unk_80559A4
  080449AC  01EB4010          ADD.W   R0, R1, R0,LSL#5
  080449B0  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080449B4  0069              LDR     R0, [R0,#0x10]
  080449B6  EBF7B1FE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080449BA  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080449BC  F87A              LDRB    R0, [R7,#0xB]
  080449BE  B97A              LDRB    R1, [R7,#0xA]
  080449C0  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080449C4  DFF82C14          LDR.W   R1, =unk_80559A4  ; XREF OUT: 0x08044DF4:off_8044DF4, 0x080559A4:unk_80559A4
  080449C8  01EB4010          ADD.W   R0, R1, R0,LSL#5
  080449CC  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080449D0  0069              LDR     R0, [R0,#0x10]
  080449D2  2CE0              B       loc_8044A2E  ; XREF OUT: 0x08044A2E:loc_8044A2E
loc_80449D4:
  ; XREF IN: 0x08044982(Code_Near_Jump)
  080449D4  0728              CMP     R0, #7
  080449D6  0DD1              BNE     loc_80449F4  ; XREF OUT: 0x080449F4:loc_80449F4
  080449D8  F87A              LDRB    R0, [R7,#0xB]
  080449DA  B97A              LDRB    R1, [R7,#0xA]
  080449DC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080449E0  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080449E4  DFF82004          LDR.W   R0, =unk_8065844  ; XREF OUT: 0x08044E08:off_8044E08, 0x08065844:unk_8065844
  080449E8  00EB8100          ADD.W   R0, R0, R1,LSL#2
  080449EC  4078              LDRB    R0, [R0,#1]
  080449EE  08B1              CBZ     R0, loc_80449F4  ; XREF OUT: 0x080449F4:loc_80449F4
  080449F0  0620              MOVS    R0, #6
  080449F2  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80449F4:
  ; XREF IN: 0x080449D6(Code_Near_Jump), 0x080449EE(Code_Near_Jump)
  080449F4  F87A              LDRB    R0, [R7,#0xB]
  080449F6  B97A              LDRB    R1, [R7,#0xA]
  080449F8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080449FC  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08044A00  DFF80404          LDR.W   R0, =unk_8065844  ; XREF OUT: 0x08044E08:off_8044E08, 0x08065844:unk_8065844
  08044A04  00EB8100          ADD.W   R0, R0, R1,LSL#2
  08044A08  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08044A0C  4068              LDR     R0, [R0,#4]
  08044A0E  EBF785FE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08044A12  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044A14  F87A              LDRB    R0, [R7,#0xB]
  08044A16  B97A              LDRB    R1, [R7,#0xA]
  08044A18  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044A1C  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08044A20  DFF8E403          LDR.W   R0, =unk_8065844  ; XREF OUT: 0x08044E08:off_8044E08, 0x08065844:unk_8065844
  08044A24  00EB8100          ADD.W   R0, R0, R1,LSL#2
  08044A28  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08044A2C  4068              LDR     R0, [R0,#4]
loc_8044A2E:
  ; XREF IN: 0x0804497E(Code_Near_Jump), 0x080449D2(Code_Near_Jump)
  08044A2E  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044A30  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  08044A34  0096              STR     R6, [SP,#0x38+var_38]
  08044A36  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044A38  2246              MOV     R2, R4
  08044A3A  4946              MOV     R1, R9
  08044A3C  0020              MOVS    R0, #0
  08044A3E  F9F759FD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044A42  9BF80000          LDRB.W  R0, [R11]
  08044A46  0090              STR     R0, [SP,#0x38+var_38]
  08044A48  3378              LDRB    R3, [R6]
  08044A4A  0022              MOVS    R2, #0
  08044A4C  2146              MOV     R1, R4
  08044A4E  2846              MOV     R0, R5
  08044A50  F5F705FE          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08044A54  0498              LDR     R0, [SP,#0x38+var_28]
  08044A56  0078              LDRB    R0, [R0]
  08044A58  1130              ADDS    R0, #0x11
  08044A5A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044A5C  0498              LDR     R0, [SP,#0x38+var_28]
  08044A5E  4078              LDRB    R0, [R0,#1]
  08044A60  0F30              ADDS    R0, #0xF
  08044A62  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044A64  9020              MOVS    R0, #0x90
  08044A66  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044A68  387B              LDRB    R0, [R7,#0xC]
  08044A6A  0528              CMP     R0, #5; switch 6 cases
  08044A6C  00F2FB80          BHI.W   def_8044A70; jumptable 08044A70 default case  ; XREF OUT: 0x08044C66:def_8044A70
  08044A70  DFE800F0          TBB.W   [PC,R0]; switch jump  ; XREF OUT: 0x08044A7A:loc_8044A7A, 0x08044A94:loc_8044A94, 0x08044AA4:loc_8044AA4, 0x08044B98:loc_8044B98
jpt_8044A70:
  08044A74  03                DCB 3; jump table for switch statement
  08044A75  10                DCB 0x10
  08044A76  18                DCB 0x18
  08044A77  92                DCB 0x92
  08044A78  A8                DCB 0xA8
  08044A79  D1                DCB 0xD1
loc_8044A7A:
  ; XREF IN: 0x08044A70(Code_Near_Jump)
  08044A7A  02AA              ADD     R2, SP, #0x38+var_30; jumptable 08044A70 case 0
  08044A7C  0021              MOVS    R1, #0
  08044A7E  2046              MOV     R0, R4
  08044A80  FBF711FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044A84  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044A86  0728              CMP     R0, #7
  08044A88  04BF              ITT EQ
  08044A8A  0620              MOVEQ   R0, #6
  08044A8C  2070              STRBEQ  R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044A8E  0220              MOVS    R0, #2
  08044A90  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044A92  CAE0              B       loc_8044C2A  ; XREF OUT: 0x08044C2A:loc_8044C2A
loc_8044A94:
  ; XREF IN: 0x08044A70(Code_Near_Jump)
  08044A94  0022              MOVS    R2, #0; jumptable 08044A70 case 1
  08044A96  2146              MOV     R1, R4
  08044A98  0020              MOVS    R0, #0
  08044A9A  FBF704FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044A9E  0220              MOVS    R0, #2
  08044AA0  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044AA2  C2E0              B       loc_8044C2A  ; XREF OUT: 0x08044C2A:loc_8044C2A
loc_8044AA4:
  ; XREF IN: 0x08044A70(Code_Near_Jump)
  08044AA4  D648              LDR     R0, =unk_20001044; jumptable 08044A70 case 2  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  08044AA6  0AEB0008          ADD.W   R8, R10, R0
  08044AAA  0221              MOVS    R1, #2
  08044AAC  08F14700          ADD.W   R0, R8, #0x47 ; 'G'
  08044AB0  EBF73AF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044AB4  0021              MOVS    R1, #0
  08044AB6  0091              STR     R1, [SP,#0x38+var_38]
  08044AB8  0023              MOVS    R3, #0
  08044ABA  0246              MOV     R2, R0
  08044ABC  08F14701          ADD.W   R1, R8, #0x47 ; 'G'
  08044AC0  0720              MOVS    R0, #7
  08044AC2  EBF761F9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08044AC6  8246              MOV     R10, R0
  08044AC8  1321              MOVS    R1, #0x13
  08044ACA  08F13400          ADD.W   R0, R8, #0x34 ; '4'
  08044ACE  EBF72BF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044AD2  0746              MOV     R7, R0
  08044AD4  0022              MOVS    R2, #0
  08044AD6  2146              MOV     R1, R4
  08044AD8  1046              MOV     R0, R2
  08044ADA  FBF7E4FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044ADE  0020              MOVS    R0, #0
  08044AE0  0090              STR     R0, [SP,#0x38+var_38]
  08044AE2  0346              MOV     R3, R0
  08044AE4  3A46              MOV     R2, R7
  08044AE6  08F13401          ADD.W   R1, R8, #0x34 ; '4'
  08044AEA  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044AEC  EBF74CF9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08044AF0  0746              MOV     R7, R0
  08044AF2  07EB0A00          ADD.W   R0, R7, R10
  08044AF6  801C              ADDS    R0, R0, #2
  08044AF8  9128              CMP     R0, #0x91
  08044AFA  1EDB              BLT     loc_8044B3A  ; XREF OUT: 0x08044B3A:loc_8044B3A
  08044AFC  0C20              MOVS    R0, #0xC
  08044AFE  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044B00  0720              MOVS    R0, #7
  08044B02  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044B04  0020              MOVS    R0, #0
  08044B06  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044B08  0221              MOVS    R1, #2
  08044B0A  08F14700          ADD.W   R0, R8, #0x47 ; 'G'
  08044B0E  EBF70BF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044B12  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044B14  08F24700          ADDW    R0, R8, #0x47 ; 'G'
  08044B18  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044B1A  0022              MOVS    R2, #0
  08044B1C  2146              MOV     R1, R4
  08044B1E  2846              MOV     R0, R5
  08044B20  F5F758FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08044B24  0022              MOVS    R2, #0
  08044B26  2146              MOV     R1, R4
  08044B28  0020              MOVS    R0, #0
  08044B2A  FBF7BCFC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044B2E  0498              LDR     R0, [SP,#0x38+var_28]
  08044B30  0078              LDRB    R0, [R0]
  08044B32  1F30              ADDS    R0, #0x1F
  08044B34  8227              MOVS    R7, #0x82
  08044B36  0021              MOVS    R1, #0
  08044B38  22E0              B       loc_8044B80  ; XREF OUT: 0x08044B80:loc_8044B80
loc_8044B3A:
  ; XREF IN: 0x08044AFA(Code_Near_Jump)
  08044B3A  0498              LDR     R0, [SP,#0x38+var_28]
  08044B3C  0078              LDRB    R0, [R0]
  08044B3E  1130              ADDS    R0, #0x11
  08044B40  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044B42  C7F18E00          RSB.W   R0, R7, #0x8E
  08044B46  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044B48  0720              MOVS    R0, #7
  08044B4A  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044B4C  0220              MOVS    R0, #2
  08044B4E  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044B50  0221              MOVS    R1, #2
  08044B52  08F14700          ADD.W   R0, R8, #0x47 ; 'G'
  08044B56  EBF7E7F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044B5A  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044B5C  08F24700          ADDW    R0, R8, #0x47 ; 'G'
  08044B60  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044B62  0022              MOVS    R2, #0
  08044B64  2146              MOV     R1, R4
  08044B66  2846              MOV     R0, R5
  08044B68  F5F734FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08044B6C  0022              MOVS    R2, #0
  08044B6E  2146              MOV     R1, R4
  08044B70  1046              MOV     R0, R2
  08044B72  FBF798FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044B76  0498              LDR     R0, [SP,#0x38+var_28]
  08044B78  0078              LDRB    R0, [R0]
  08044B7A  5F38              SUBS    R0, #0x5F ; '_'
  08044B7C  C01B              SUBS    R0, R0, R7
  08044B7E  0221              MOVS    R1, #2
loc_8044B80:
  ; XREF IN: 0x08044B38(Code_Near_Jump)
  08044B80  AF70              STRB    R7, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044B82  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044B84  6172              STRB    R1, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044B86  1321              MOVS    R1, #0x13
  08044B88  08F13400          ADD.W   R0, R8, #0x34 ; '4'
  08044B8C  EBF7CCF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044B90  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044B92  08F23400          ADDW    R0, R8, #0x34 ; '4'
  08044B96  53E0              B       loc_8044C40  ; XREF OUT: 0x08044C40:loc_8044C40
loc_8044B98:
  ; XREF IN: 0x08044A70(Code_Near_Jump)
  08044B98  0220              MOVS    R0, #2; jumptable 08044A70 case 3
  08044B9A  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044B9C  0720              MOVS    R0, #7
  08044B9E  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044BA0  9748              LDR     R0, =unk_20001044  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  08044BA2  0AEB0006          ADD.W   R6, R10, R0
  08044BA6  1321              MOVS    R1, #0x13
  08044BA8  06F13400          ADD.W   R0, R6, #0x34 ; '4'
  08044BAC  EBF7BCF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044BB0  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044BB2  06F23400          ADDW    R0, R6, #0x34 ; '4'
  08044BB6  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044BB8  0022              MOVS    R2, #0
  08044BBA  2146              MOV     R1, R4
  08044BBC  2846              MOV     R0, R5
  08044BBE  F5F709FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08044BC2  50E0              B       def_8044A70; jumptable 08044A70 default case  ; XREF OUT: 0x08044C66:def_8044A70
loc_8044BC4:
  ; XREF IN: 0x08044A70(Code_Near_Jump)
  08044BC4  0498              LDR     R0, [SP,#0x38+var_28]; jumptable 08044A70 case 4
  08044BC6  0078              LDRB    R0, [R0]
  08044BC8  1130              ADDS    R0, #0x11
  08044BCA  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044BCC  0C20              MOVS    R0, #0xC
  08044BCE  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044BD0  0720              MOVS    R0, #7
  08044BD2  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044BD4  0020              MOVS    R0, #0
  08044BD6  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044BD8  8948              LDR     R0, =unk_20001044  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  08044BDA  0AEB0007          ADD.W   R7, R10, R0
  08044BDE  0221              MOVS    R1, #2
  08044BE0  07F14700          ADD.W   R0, R7, #0x47 ; 'G'
  08044BE4  EBF7A0F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044BE8  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044BEA  07F24700          ADDW    R0, R7, #0x47 ; 'G'
  08044BEE  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044BF0  0022              MOVS    R2, #0
  08044BF2  2146              MOV     R1, R4
  08044BF4  2846              MOV     R0, R5
  08044BF6  F5F7EDFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08044BFA  0022              MOVS    R2, #0
  08044BFC  2146              MOV     R1, R4
  08044BFE  0020              MOVS    R0, #0
  08044C00  FBF751FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044C04  0498              LDR     R0, [SP,#0x38+var_28]
  08044C06  0078              LDRB    R0, [R0]
  08044C08  1F30              ADDS    R0, #0x1F
  08044C0A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044C0C  7E20              MOVS    R0, #0x7E ; '~'
  08044C0E  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044C10  0020              MOVS    R0, #0
  08044C12  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044C14  0CE0              B       loc_8044C30  ; XREF OUT: 0x08044C30:loc_8044C30
loc_8044C16:
  ; XREF IN: 0x08044A70(Code_Near_Jump)
  08044C16  02AA              ADD     R2, SP, #0x38+var_30; jumptable 08044A70 case 5
  08044C18  0021              MOVS    R1, #0
  08044C1A  2046              MOV     R0, R4
  08044C1C  FBF743FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044C20  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044C22  0728              CMP     R0, #7
  08044C24  04BF              ITT EQ
  08044C26  0620              MOVEQ   R0, #6
  08044C28  2070              STRBEQ  R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8044C2A:
  ; XREF IN: 0x08044A92(Code_Near_Jump), 0x08044AA2(Code_Near_Jump)
  08044C2A  7548              LDR     R0, =unk_20001044  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  08044C2C  0AEB0007          ADD.W   R7, R10, R0
loc_8044C30:
  ; XREF IN: 0x08044C14(Code_Near_Jump)
  08044C30  1321              MOVS    R1, #0x13
  08044C32  07F13400          ADD.W   R0, R7, #0x34 ; '4'
  08044C36  EBF777F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044C3A  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044C3C  07F23400          ADDW    R0, R7, #0x34 ; '4'
loc_8044C40:
  ; XREF IN: 0x08044B96(Code_Near_Jump)
  08044C40  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044C42  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  08044C46  0096              STR     R6, [SP,#0x38+var_38]
  08044C48  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044C4A  2246              MOV     R2, R4
  08044C4C  4946              MOV     R1, R9
  08044C4E  0420              MOVS    R0, #4
  08044C50  F9F750FC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044C54  9BF80000          LDRB.W  R0, [R11]
  08044C58  0090              STR     R0, [SP,#0x38+var_38]
  08044C5A  3378              LDRB    R3, [R6]
  08044C5C  0022              MOVS    R2, #0
  08044C5E  2146              MOV     R1, R4
  08044C60  2846              MOV     R0, R5
  08044C62  F5F7FCFC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
def_8044A70:
  ; XREF IN: 0x08044A6C(Code_Near_Jump), 0x08044BC2(Code_Near_Jump)
  08044C66  FDF7F7B9          B.W     loc_8042058; jumptable 08044A70 default case  ; XREF OUT: 0x08042058:loc_8042058
