; ============================================================================
; Function: sub_8043CC4
; Address:  0x08043CC4 - 0x08043F0C (size=584 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C628 (sub_803C1F4) [Code_Near_Call]
; Callees (8):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FBA8 (sub_802FBA8) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F358 (sub_802F358) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8043CC4:
  ; XREF IN: 0x0803C628(Code_Near_Call)
  08043CC4  2DE9F84F          PUSH.W  {R3-R11,LR}
  08043CC8  84B0              SUB     SP, SP, #0x10
  08043CCA  0446              MOV     R4, R0
  08043CCC  8A46              MOV     R10, R1
  08043CCE  1546              MOV     R5, R2
  08043CD0  DDF83890          LDR.W   R9, [SP,#0x38+arg_0]
  08043CD4  DDF840B0          LDR.W   R11, [SP,#0x38+arg_8]
  08043CD8  DFF83468          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  08043CDC  02AA              ADD     R2, SP, #0x38+var_30
  08043CDE  0021              MOVS    R1, #0
  08043CE0  3046              MOV     R0, R6
  08043CE2  FCF7E0FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08043CE6  DFF86876          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  08043CEA  2878              LDRB    R0, [R5]
  08043CEC  401D              ADDS    R0, R0, #5
  08043CEE  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043CF0  6878              LDRB    R0, [R5,#1]
  08043CF2  801C              ADDS    R0, R0, #2
  08043CF4  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043CF6  7E20              MOVS    R0, #0x7E ; '~'
  08043CF8  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043CFA  0020              MOVS    R0, #0
  08043CFC  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043CFE  9DF81080          LDRB.W  R8, [SP,#0x38+var_28]
  08043D02  1920              MOVS    R0, #0x19
  08043D04  00FB0844          MLA.W   R4, R0, R8, R4
  08043D08  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043D0A  BAF1010F          CMP.W   R10, #1
  08043D0E  29D1              BNE     loc_8043D64  ; XREF OUT: 0x08043D64:loc_8043D64
  08043D10  DFF8B4AB          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x080448C8:off_80448C8, 0x0805B75C:unk_805B75C
  08043D14  0728              CMP     R0, #7
  08043D16  0BD1              BNE     loc_8043D30  ; XREF OUT: 0x08043D30:loc_8043D30
  08043D18  E07A              LDRB    R0, [R4,#0xB]
  08043D1A  A17A              LDRB    R1, [R4,#0xA]
  08043D1C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043D20  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08043D24  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043D28  8078              LDRB    R0, [R0,#2]
  08043D2A  08B1              CBZ     R0, loc_8043D30  ; XREF OUT: 0x08043D30:loc_8043D30
  08043D2C  0620              MOVS    R0, #6
  08043D2E  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043D30:
  ; XREF IN: 0x08043D16(Code_Near_Jump), 0x08043D2A(Code_Near_Jump)
  08043D30  E07A              LDRB    R0, [R4,#0xB]
  08043D32  A17A              LDRB    R1, [R4,#0xA]
  08043D34  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043D38  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08043D3C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043D40  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043D44  8068              LDR     R0, [R0,#8]
  08043D46  ECF7E9FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043D4A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043D4C  E07A              LDRB    R0, [R4,#0xB]
  08043D4E  A17A              LDRB    R1, [R4,#0xA]
  08043D50  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043D54  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08043D58  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043D5C  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043D60  8068              LDR     R0, [R0,#8]
  08043D62  4FE0              B       loc_8043E04  ; XREF OUT: 0x08043E04:loc_8043E04
loc_8043D64:
  ; XREF IN: 0x08043D0E(Code_Near_Jump)
  08043D64  BAF1020F          CMP.W   R10, #2
  08043D68  23D1              BNE     loc_8043DB2  ; XREF OUT: 0x08043DB2:loc_8043DB2
  08043D6A  DFF860AB          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x080448CC:off_80448CC, 0x080559A4:unk_80559A4
  08043D6E  0728              CMP     R0, #7
  08043D70  09D1              BNE     loc_8043D86  ; XREF OUT: 0x08043D86:loc_8043D86
  08043D72  E07A              LDRB    R0, [R4,#0xB]
  08043D74  A17A              LDRB    R1, [R4,#0xA]
  08043D76  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043D7A  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08043D7E  C079              LDRB    R0, [R0,#7]
  08043D80  08B1              CBZ     R0, loc_8043D86  ; XREF OUT: 0x08043D86:loc_8043D86
  08043D82  0620              MOVS    R0, #6
  08043D84  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043D86:
  ; XREF IN: 0x08043D70(Code_Near_Jump), 0x08043D80(Code_Near_Jump)
  08043D86  E07A              LDRB    R0, [R4,#0xB]
  08043D88  A17A              LDRB    R1, [R4,#0xA]
  08043D8A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043D8E  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08043D92  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043D96  0069              LDR     R0, [R0,#0x10]
  08043D98  ECF7C0FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043D9C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043D9E  E07A              LDRB    R0, [R4,#0xB]
  08043DA0  A17A              LDRB    R1, [R4,#0xA]
  08043DA2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043DA6  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08043DAA  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043DAE  0069              LDR     R0, [R0,#0x10]
  08043DB0  28E0              B       loc_8043E04  ; XREF OUT: 0x08043E04:loc_8043E04
loc_8043DB2:
  ; XREF IN: 0x08043D68(Code_Near_Jump)
  08043DB2  DFF81CAB          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x080448D0:off_80448D0, 0x08065844:unk_8065844
  08043DB6  0728              CMP     R0, #7
  08043DB8  0BD1              BNE     loc_8043DD2  ; XREF OUT: 0x08043DD2:loc_8043DD2
  08043DBA  E07A              LDRB    R0, [R4,#0xB]
  08043DBC  A17A              LDRB    R1, [R4,#0xA]
  08043DBE  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043DC2  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08043DC6  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043DCA  4078              LDRB    R0, [R0,#1]
  08043DCC  08B1              CBZ     R0, loc_8043DD2  ; XREF OUT: 0x08043DD2:loc_8043DD2
  08043DCE  0620              MOVS    R0, #6
  08043DD0  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043DD2:
  ; XREF IN: 0x08043DB8(Code_Near_Jump), 0x08043DCC(Code_Near_Jump)
  08043DD2  E07A              LDRB    R0, [R4,#0xB]
  08043DD4  A17A              LDRB    R1, [R4,#0xA]
  08043DD6  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043DDA  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08043DDE  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043DE2  00EB8900          ADD.W   R0, R0, R9,LSL#2
  08043DE6  4068              LDR     R0, [R0,#4]
  08043DE8  ECF798FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043DEC  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043DEE  E07A              LDRB    R0, [R4,#0xB]
  08043DF0  A17A              LDRB    R1, [R4,#0xA]
  08043DF2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043DF6  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08043DFA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043DFE  00EB8900          ADD.W   R0, R0, R9,LSL#2
  08043E02  4068              LDR     R0, [R0,#4]
loc_8043E04:
  ; XREF IN: 0x08043D62(Code_Near_Jump), 0x08043DB0(Code_Near_Jump)
  08043E04  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043E06  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  08043E0A  0F98              LDR     R0, [SP,#0x38+arg_4]
  08043E0C  0090              STR     R0, [SP,#0x38+var_38]
  08043E0E  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043E10  3246              MOV     R2, R6
  08043E12  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08043E16  0020              MOVS    R0, #0
  08043E18  FAF76CFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08043E1C  9BF80000          LDRB.W  R0, [R11]
  08043E20  0090              STR     R0, [SP,#0x38+var_38]
  08043E22  0F98              LDR     R0, [SP,#0x38+arg_4]
  08043E24  0378              LDRB    R3, [R0]
  08043E26  0022              MOVS    R2, #0
  08043E28  3146              MOV     R1, R6
  08043E2A  3846              MOV     R0, R7
  08043E2C  F6F717FC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08043E30  2878              LDRB    R0, [R5]
  08043E32  0A30              ADDS    R0, #0xA
  08043E34  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043E36  6878              LDRB    R0, [R5,#1]
  08043E38  0F30              ADDS    R0, #0xF
  08043E3A  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043E3C  7E20              MOVS    R0, #0x7E ; '~'
  08043E3E  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043E40  0C20              MOVS    R0, #0xC
  08043E42  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043E44  04F10C00          ADD.W   R0, R4, #0xC
  08043E48  EBF7AEFE          BL      sub_802FBA8  ; XREF OUT: 0x0802FBA8:sub_802FBA8
  08043E4C  8146              MOV     R9, R0
  08043E4E  0220              MOVS    R0, #2
  08043E50  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043E52  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043E54  0328              CMP     R0, #3
  08043E56  06D1              BNE     loc_8043E66  ; XREF OUT: 0x08043E66:loc_8043E66
  08043E58  D9F80400          LDR.W   R0, [R9,#4]
  08043E5C  ECF75EFC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043E60  D9F80410          LDR.W   R1, [R9,#4]
  08043E64  0AE0              B       loc_8043E7C  ; XREF OUT: 0x08043E7C:loc_8043E7C
loc_8043E66:
  ; XREF IN: 0x08043E56(Code_Near_Jump)
  08043E66  99F80000          LDRB.W  R0, [R9]
  08043E6A  08B1              CBZ     R0, loc_8043E70  ; XREF OUT: 0x08043E70:loc_8043E70
  08043E6C  0620              MOVS    R0, #6
  08043E6E  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043E70:
  ; XREF IN: 0x08043E6A(Code_Near_Jump)
  08043E70  D9F80800          LDR.W   R0, [R9,#8]
  08043E74  ECF752FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043E78  D9F80810          LDR.W   R1, [R9,#8]
loc_8043E7C:
  ; XREF IN: 0x08043E64(Code_Near_Jump)
  08043E7C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043E7E  7160              STR     R1, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043E80  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  08043E84  0F98              LDR     R0, [SP,#0x38+arg_4]
  08043E86  0090              STR     R0, [SP,#0x38+var_38]
  08043E88  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043E8A  3246              MOV     R2, R6
  08043E8C  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08043E90  0420              MOVS    R0, #4
  08043E92  FAF72FFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08043E96  9BF80000          LDRB.W  R0, [R11]
  08043E9A  0090              STR     R0, [SP,#0x38+var_38]
  08043E9C  0F98              LDR     R0, [SP,#0x38+arg_4]
  08043E9E  0378              LDRB    R3, [R0]
  08043EA0  0022              MOVS    R2, #0
  08043EA2  3146              MOV     R1, R6
  08043EA4  3846              MOV     R0, R7
  08043EA6  F6F7DAFB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08043EAA  2878              LDRB    R0, [R5]
  08043EAC  7538              SUBS    R0, #0x75 ; 'u'
  08043EAE  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043EB0  6978              LDRB    R1, [R5,#1]
  08043EB2  491D              ADDS    R1, R1, #5
  08043EB4  7970              STRB    R1, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043EB6  1522              MOVS    R2, #0x15
  08043EB8  BA70              STRB    R2, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043EBA  1322              MOVS    R2, #0x13
  08043EBC  FA70              STRB    R2, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043EBE  08F10102          ADD.W   R2, R8, #1
  08043EC2  DFF8E03D          LDR.W   R3, =unk_20001044  ; XREF OUT: 0x08044CA4:off_8044CA4, 0x20001044:unk_20001044
  08043EC6  93F89560          LDRB.W  R6, [R3,#(byte_200010D9 - 0x20001044)]  ; XREF OUT: 0x200010D9:byte_200010D9
  08043ECA  9642              CMP     R6, R2
  08043ECC  1CBF              ITT NE
  08043ECE  93F89430          LDRBNE.W R3, [R3,#(byte_200010D8 - 0x20001044)]  ; XREF OUT: 0x200010D8:byte_200010D8
  08043ED2  9342              CMPNE   R3, R2
  08043ED4  0BD1              BNE     loc_8043EEE  ; XREF OUT: 0x08043EEE:loc_8043EEE
  08043ED6  0122              MOVS    R2, #1
  08043ED8  0092              STR     R2, [SP,#0x38+var_38]
  08043EDA  1323              MOVS    R3, #0x13
  08043EDC  1522              MOVS    R2, #0x15
  08043EDE  C9B2              UXTB    R1, R1
  08043EE0  C0B2              UXTB    R0, R0
  08043EE2  EBF781FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08043EE6  0120              MOVS    R0, #1
  08043EE8  0090              STR     R0, [SP,#0x38+var_38]
  08043EEA  0123              MOVS    R3, #1
  08043EEC  02E0              B       loc_8043EF4  ; XREF OUT: 0x08043EF4:loc_8043EF4
loc_8043EEE:
  ; XREF IN: 0x08043ED4(Code_Near_Jump)
  08043EEE  0020              MOVS    R0, #0
  08043EF0  0090              STR     R0, [SP,#0x38+var_38]
  08043EF2  0123              MOVS    R3, #1
loc_8043EF4:
  ; XREF IN: 0x08043EEC(Code_Near_Jump)
  08043EF4  04F10C02          ADD.W   R2, R4, #0xC
  08043EF8  6878              LDRB    R0, [R5,#1]
  08043EFA  C11D              ADDS    R1, R0, #7
  08043EFC  C9B2              UXTB    R1, R1
  08043EFE  2878              LDRB    R0, [R5]
  08043F00  7338              SUBS    R0, #0x73 ; 's'
  08043F02  C0B2              UXTB    R0, R0
  08043F04  EBF728FA          BL      sub_802F358  ; XREF OUT: 0x0802F358:sub_802F358
  08043F08  FEF7A6B8          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
