; ============================================================================
; Function: sub_8034ED4
; Address:  0x08034ED4 - 0x08035074 (size=416 bytes, chunks=1)
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x080401BC (sub_80401BC) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0803BD58 (sub_803BD58) [Code_Near_Call]
;   -> 0x08040234 (sub_8040234) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_8034ED4:
  ; XREF IN: 0x0804075C(Data_Offset), 0x08040764(Data_Offset)
  08034ED4  F0B5              PUSH    {R4-R7,LR}
  08034ED6  A1B0              SUB     SP, SP, #0x84
  08034ED8  02AA              ADD     R2, SP, #0x98+var_90
  08034EDA  0021              MOVS    R1, #0
  08034EDC  0DF10900          ADD.W   R0, SP, #0x98+var_8F
  08034EE0  0BF0E1FA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08034EE4  DFF87844          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08035360:off_8035360, 0x20001044:unk_20001044
  08034EE8  04F22705          ADDW    R5, R4, #0x27 ; '''
  08034EEC  A879              LDRB    R0, [R5,#(byte_20001071 - 0x2000106B)]  ; XREF OUT: 0x20001071:byte_20001071
  08034EEE  6979              LDRB    R1, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08034EF0  01EB0023          ADD.W   R3, R1, R0,LSL#8
  08034EF4  2879              LDRB    R0, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08034EF6  E978              LDRB    R1, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08034EF8  01EB0021          ADD.W   R1, R1, R0,LSL#8
  08034EFC  6A78              LDRB    R2, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08034EFE  94F82760          LDRB.W  R6, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08034F02  9DF80800          LDRB.W  R0, [SP,#0x98+var_90]
  08034F06  DFF8247D          LDR.W   R7, =unk_805B75C  ; XREF OUT: 0x08035C2C:off_8035C2C, 0x0805B75C:unk_805B75C
  08034F0A  06EB022C          ADD.W   R12, R6, R2,LSL#8
  08034F0E  1FFA8CFC          UXTH.W  R12, R12
  08034F12  BCF1AD0F          CMP.W   R12, #0xAD
  08034F16  0DD3              BCC     loc_8034F34  ; XREF OUT: 0x08034F34:loc_8034F34
  08034F18  97F8712D          LDRB.W  R2, [R7,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  08034F1C  0192              STR     R2, [SP,#0x98+var_94]
  08034F1E  89B2              UXTH    R1, R1
  08034F20  0091              STR     R1, [SP,#0x98+var_98]
  08034F22  9BB2              UXTH    R3, R3
  08034F24  0222              MOVS    R2, #2
  08034F26  9DF80910          LDRB.W  R1, [SP,#0x98+var_8F]
  08034F2A  07EBC000          ADD.W   R0, R7, R0,LSL#3
  08034F2E  D0F8740D          LDR.W   R0, [R0,#0xD74]
  08034F32  10E0              B       loc_8034F56  ; XREF OUT: 0x08034F56:loc_8034F56
loc_8034F34:
  ; XREF IN: 0x08034F16(Code_Near_Jump)
  08034F34  06EB0222          ADD.W   R2, R6, R2,LSL#8
  08034F38  02EB8206          ADD.W   R6, R2, R2,LSL#2
  08034F3C  07EB8606          ADD.W   R6, R7, R6,LSL#2
  08034F40  7278              LDRB    R2, [R6,#1]
  08034F42  0192              STR     R2, [SP,#0x98+var_94]
  08034F44  89B2              UXTH    R1, R1
  08034F46  0091              STR     R1, [SP,#0x98+var_98]
  08034F48  9BB2              UXTH    R3, R3
  08034F4A  0222              MOVS    R2, #2
  08034F4C  9DF80910          LDRB.W  R1, [SP,#0x98+var_8F]
  08034F50  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08034F54  4068              LDR     R0, [R0,#4]
loc_8034F56:
  ; XREF IN: 0x08034F32(Code_Near_Jump)
  08034F56  0BF031F9          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08034F5A  6F22              MOVS    R2, #0x6F ; 'o'
  08034F5C  2946              MOV     R1, R5
  08034F5E  04A8              ADD     R0, SP, #0x98+var_88
  08034F60  FBF792FB          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08034F64  0020              MOVS    R0, #0
  08034F66  8DF80C00          STRB.W  R0, [SP,#0x98+var_8C]
  08034F6A  0F20              MOVS    R0, #0xF
  08034F6C  8DF80D00          STRB.W  R0, [SP,#0x98+var_8B]
  08034F70  A520              MOVS    R0, #0xA5
  08034F72  8DF80E00          STRB.W  R0, [SP,#0x98+var_8A]
  08034F76  7120              MOVS    R0, #0x71 ; 'q'
  08034F78  8DF80F00          STRB.W  R0, [SP,#0x98+var_89]
  08034F7C  04AB              ADD     R3, SP, #0x98+var_88
  08034F7E  9DF80820          LDRB.W  R2, [SP,#0x98+var_90]
  08034F82  0121              MOVS    R1, #1
  08034F84  03A8              ADD     R0, SP, #0x98+var_8C
  08034F86  06F0E7FE          BL      sub_803BD58  ; XREF OUT: 0x0803BD58:sub_803BD58
  08034F8A  2879              LDRB    R0, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08034F8C  E978              LDRB    R1, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08034F8E  01EB0021          ADD.W   R1, R1, R0,LSL#8
  08034F92  89B2              UXTH    R1, R1
  08034F94  A879              LDRB    R0, [R5,#(byte_20001071 - 0x2000106B)]  ; XREF OUT: 0x20001071:byte_20001071
  08034F96  6A79              LDRB    R2, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08034F98  02EB0020          ADD.W   R0, R2, R0,LSL#8
  08034F9C  80B2              UXTH    R0, R0
  08034F9E  0BF049F9          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  08034FA2  04F29405          ADDW    R5, R4, #0x94
  08034FA6  6878              LDRB    R0, [R5,#(byte_200010D9 - 0x200010D8)]  ; XREF OUT: 0x200010D9:byte_200010D9
  08034FA8  0128              CMP     R0, #1
  08034FAA  1CBF              ITT NE
  08034FAC  94F89400          LDRBNE.W R0, [R4,#(byte_200010D8 - 0x20001044)]  ; XREF OUT: 0x200010D8:byte_200010D8
  08034FB0  0128              CMPNE   R0, #1
  08034FB2  06D1              BNE     loc_8034FC2  ; XREF OUT: 0x08034FC2:loc_8034FC2
  08034FB4  0120              MOVS    R0, #1
  08034FB6  0090              STR     R0, [SP,#0x98+var_98]
  08034FB8  1B23              MOVS    R3, #0x1B
  08034FBA  A322              MOVS    R2, #0xA3
  08034FBC  1021              MOVS    R1, #0x10
  08034FBE  FAF713FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8034FC2:
  ; XREF IN: 0x08034FB2(Code_Near_Jump)
  08034FC2  6878              LDRB    R0, [R5,#(byte_200010D9 - 0x200010D8)]  ; XREF OUT: 0x200010D9:byte_200010D9
  08034FC4  0228              CMP     R0, #2
  08034FC6  1CBF              ITT NE
  08034FC8  94F89400          LDRBNE.W R0, [R4,#(byte_200010D8 - 0x20001044)]  ; XREF OUT: 0x200010D8:byte_200010D8
  08034FCC  0228              CMPNE   R0, #2
  08034FCE  06D1              BNE     loc_8034FDE  ; XREF OUT: 0x08034FDE:loc_8034FDE
  08034FD0  0120              MOVS    R0, #1
  08034FD2  0090              STR     R0, [SP,#0x98+var_98]
  08034FD4  1B23              MOVS    R3, #0x1B
  08034FD6  A322              MOVS    R2, #0xA3
  08034FD8  2C21              MOVS    R1, #0x2C ; ','
  08034FDA  FAF705FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8034FDE:
  ; XREF IN: 0x08034FCE(Code_Near_Jump)
  08034FDE  6878              LDRB    R0, [R5,#(byte_200010D9 - 0x200010D8)]  ; XREF OUT: 0x200010D9:byte_200010D9
  08034FE0  0328              CMP     R0, #3
  08034FE2  1CBF              ITT NE
  08034FE4  94F89400          LDRBNE.W R0, [R4,#(byte_200010D8 - 0x20001044)]  ; XREF OUT: 0x200010D8:byte_200010D8
  08034FE8  0328              CMPNE   R0, #3
  08034FEA  06D1              BNE     loc_8034FFA  ; XREF OUT: 0x08034FFA:loc_8034FFA
  08034FEC  0120              MOVS    R0, #1
  08034FEE  0090              STR     R0, [SP,#0x98+var_98]
  08034FF0  1B23              MOVS    R3, #0x1B
  08034FF2  A322              MOVS    R2, #0xA3
  08034FF4  4821              MOVS    R1, #0x48 ; 'H'
  08034FF6  FAF7F7FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8034FFA:
  ; XREF IN: 0x08034FEA(Code_Near_Jump)
  08034FFA  6878              LDRB    R0, [R5,#(byte_200010D9 - 0x200010D8)]  ; XREF OUT: 0x200010D9:byte_200010D9
  08034FFC  0428              CMP     R0, #4
  08034FFE  1CBF              ITT NE
  08035000  94F89400          LDRBNE.W R0, [R4,#(byte_200010D8 - 0x20001044)]  ; XREF OUT: 0x200010D8:byte_200010D8
  08035004  0428              CMPNE   R0, #4
  08035006  06D1              BNE     loc_8035016  ; XREF OUT: 0x08035016:loc_8035016
  08035008  0120              MOVS    R0, #1
  0803500A  0090              STR     R0, [SP,#0x98+var_98]
  0803500C  1B23              MOVS    R3, #0x1B
  0803500E  A322              MOVS    R2, #0xA3
  08035010  6421              MOVS    R1, #0x64 ; 'd'
  08035012  FAF7E9FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035016:
  ; XREF IN: 0x08035006(Code_Near_Jump)
  08035016  6878              LDRB    R0, [R5,#(byte_200010D9 - 0x200010D8)]  ; XREF OUT: 0x200010D9:byte_200010D9
  08035018  0528              CMP     R0, #5
  0803501A  0BD1              BNE     loc_8035034  ; XREF OUT: 0x08035034:loc_8035034
  0803501C  0120              MOVS    R0, #1
  0803501E  0090              STR     R0, [SP,#0x98+var_98]
  08035020  2323              MOVS    R3, #0x23 ; '#'
  08035022  1922              MOVS    R2, #0x19
  08035024  1121              MOVS    R1, #0x11
  08035026  AD20              MOVS    R0, #0xAD
  08035028  FAF7DEFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803502C  2723              MOVS    R3, #0x27 ; '''
  0803502E  1D22              MOVS    R2, #0x1D
  08035030  0F21              MOVS    R1, #0xF
  08035032  1AE0              B       loc_803506A  ; XREF OUT: 0x0803506A:loc_803506A
loc_8035034:
  ; XREF IN: 0x0803501A(Code_Near_Jump)
  08035034  0628              CMP     R0, #6
  08035036  0BD1              BNE     loc_8035050  ; XREF OUT: 0x08035050:loc_8035050
  08035038  0120              MOVS    R0, #1
  0803503A  0090              STR     R0, [SP,#0x98+var_98]
  0803503C  2323              MOVS    R3, #0x23 ; '#'
  0803503E  1922              MOVS    R2, #0x19
  08035040  3D21              MOVS    R1, #0x3D ; '='
  08035042  AD20              MOVS    R0, #0xAD
  08035044  FAF7D0FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035048  2723              MOVS    R3, #0x27 ; '''
  0803504A  1D22              MOVS    R2, #0x1D
  0803504C  3B21              MOVS    R1, #0x3B ; ';'
  0803504E  0CE0              B       loc_803506A  ; XREF OUT: 0x0803506A:loc_803506A
loc_8035050:
  ; XREF IN: 0x08035036(Code_Near_Jump)
  08035050  0728              CMP     R0, #7
  08035052  0DD1              BNE     loc_8035070  ; XREF OUT: 0x08035070:loc_8035070
  08035054  0120              MOVS    R0, #1
  08035056  0090              STR     R0, [SP,#0x98+var_98]
  08035058  1323              MOVS    R3, #0x13
  0803505A  1922              MOVS    R2, #0x19
  0803505C  6B21              MOVS    R1, #0x6B ; 'k'
  0803505E  AD20              MOVS    R0, #0xAD
  08035060  FAF7C2FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035064  1723              MOVS    R3, #0x17
  08035066  1D22              MOVS    R2, #0x1D
  08035068  6921              MOVS    R1, #0x69 ; 'i'
loc_803506A:
  ; XREF IN: 0x08035032(Code_Near_Jump), 0x0803504E(Code_Near_Jump)
  0803506A  AB20              MOVS    R0, #0xAB
  0803506C  F9F7C9FF          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8035070:
  ; XREF IN: 0x08035052(Code_Near_Jump)
  08035070  21B0              ADD     SP, SP, #0x84
  08035072  F0BD              POP     {R4-R7,PC}
