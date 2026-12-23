; ============================================================================
; Function: sub_8042D42
; Address:  0x08042D42 - 0x08042F6E (size=556 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C540 (sub_803C1F4) [Code_Near_Call]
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

sub_8042D42:
  ; XREF IN: 0x0803C540(Code_Near_Call)
  08042D42  2DE9F84F          PUSH.W  {R3-R11,LR}
  08042D46  84B0              SUB     SP, SP, #0x10
  08042D48  0446              MOV     R4, R0
  08042D4A  8A46              MOV     R10, R1
  08042D4C  1546              MOV     R5, R2
  08042D4E  DDF83890          LDR.W   R9, [SP,#0x38+arg_0]
  08042D52  DDF840B0          LDR.W   R11, [SP,#0x38+arg_8]
  08042D56  DFF82869          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08043680:off_8043680, 0x20001F04:byte_20001F04
  08042D5A  02AA              ADD     R2, SP, #0x38+var_30
  08042D5C  0021              MOVS    R1, #0
  08042D5E  3046              MOV     R0, R6
  08042D60  FDF7A1FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042D64  DFF81C79          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08043684:off_8043684, 0x20001F78:byte_20001F78
  08042D68  2878              LDRB    R0, [R5]
  08042D6A  401D              ADDS    R0, R0, #5
  08042D6C  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042D6E  6878              LDRB    R0, [R5,#1]
  08042D70  801C              ADDS    R0, R0, #2
  08042D72  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042D74  9C20              MOVS    R0, #0x9C
  08042D76  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042D78  0020              MOVS    R0, #0
  08042D7A  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042D7C  9DF81080          LDRB.W  R8, [SP,#0x38+var_28]
  08042D80  1920              MOVS    R0, #0x19
  08042D82  00FB0844          MLA.W   R4, R0, R8, R4
  08042D86  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042D88  BAF1010F          CMP.W   R10, #1
  08042D8C  29D1              BNE     loc_8042DE2  ; XREF OUT: 0x08042DE2:loc_8042DE2
  08042D8E  DFF854AB          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x080438E4:off_80438E4, 0x0805B75C:unk_805B75C
  08042D92  0728              CMP     R0, #7
  08042D94  0BD1              BNE     loc_8042DAE  ; XREF OUT: 0x08042DAE:loc_8042DAE
  08042D96  E07A              LDRB    R0, [R4,#0xB]
  08042D98  A17A              LDRB    R1, [R4,#0xA]
  08042D9A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042D9E  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042DA2  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042DA6  8078              LDRB    R0, [R0,#2]
  08042DA8  08B1              CBZ     R0, loc_8042DAE  ; XREF OUT: 0x08042DAE:loc_8042DAE
  08042DAA  0620              MOVS    R0, #6
  08042DAC  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042DAE:
  ; XREF IN: 0x08042D94(Code_Near_Jump), 0x08042DA8(Code_Near_Jump)
  08042DAE  E07A              LDRB    R0, [R4,#0xB]
  08042DB0  A17A              LDRB    R1, [R4,#0xA]
  08042DB2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042DB6  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042DBA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042DBE  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08042DC2  8068              LDR     R0, [R0,#8]
  08042DC4  EDF7AAFC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042DC8  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042DCA  E07A              LDRB    R0, [R4,#0xB]
  08042DCC  A17A              LDRB    R1, [R4,#0xA]
  08042DCE  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042DD2  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042DD6  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042DDA  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08042DDE  8068              LDR     R0, [R0,#8]
  08042DE0  4FE0              B       loc_8042E82  ; XREF OUT: 0x08042E82:loc_8042E82
loc_8042DE2:
  ; XREF IN: 0x08042D8C(Code_Near_Jump)
  08042DE2  BAF1020F          CMP.W   R10, #2
  08042DE6  23D1              BNE     loc_8042E30  ; XREF OUT: 0x08042E30:loc_8042E30
  08042DE8  DFF820A9          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804370C:off_804370C, 0x080559A4:unk_80559A4
  08042DEC  0728              CMP     R0, #7
  08042DEE  09D1              BNE     loc_8042E04  ; XREF OUT: 0x08042E04:loc_8042E04
  08042DF0  E07A              LDRB    R0, [R4,#0xB]
  08042DF2  A17A              LDRB    R1, [R4,#0xA]
  08042DF4  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042DF8  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042DFC  C079              LDRB    R0, [R0,#7]
  08042DFE  08B1              CBZ     R0, loc_8042E04  ; XREF OUT: 0x08042E04:loc_8042E04
  08042E00  0620              MOVS    R0, #6
  08042E02  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042E04:
  ; XREF IN: 0x08042DEE(Code_Near_Jump), 0x08042DFE(Code_Near_Jump)
  08042E04  E07A              LDRB    R0, [R4,#0xB]
  08042E06  A17A              LDRB    R1, [R4,#0xA]
  08042E08  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042E0C  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042E10  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08042E14  0069              LDR     R0, [R0,#0x10]
  08042E16  EDF781FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042E1A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042E1C  E07A              LDRB    R0, [R4,#0xB]
  08042E1E  A17A              LDRB    R1, [R4,#0xA]
  08042E20  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042E24  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042E28  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08042E2C  0069              LDR     R0, [R0,#0x10]
  08042E2E  28E0              B       loc_8042E82  ; XREF OUT: 0x08042E82:loc_8042E82
loc_8042E30:
  ; XREF IN: 0x08042DE6(Code_Near_Jump)
  08042E30  DFF844AB          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08043978:off_8043978, 0x08065844:unk_8065844
  08042E34  0728              CMP     R0, #7
  08042E36  0BD1              BNE     loc_8042E50  ; XREF OUT: 0x08042E50:loc_8042E50
  08042E38  E07A              LDRB    R0, [R4,#0xB]
  08042E3A  A17A              LDRB    R1, [R4,#0xA]
  08042E3C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042E40  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042E44  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042E48  4078              LDRB    R0, [R0,#1]
  08042E4A  08B1              CBZ     R0, loc_8042E50  ; XREF OUT: 0x08042E50:loc_8042E50
  08042E4C  0620              MOVS    R0, #6
  08042E4E  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042E50:
  ; XREF IN: 0x08042E36(Code_Near_Jump), 0x08042E4A(Code_Near_Jump)
  08042E50  E07A              LDRB    R0, [R4,#0xB]
  08042E52  A17A              LDRB    R1, [R4,#0xA]
  08042E54  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042E58  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042E5C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042E60  00EB8900          ADD.W   R0, R0, R9,LSL#2
  08042E64  4068              LDR     R0, [R0,#4]
  08042E66  EDF759FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042E6A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042E6C  E07A              LDRB    R0, [R4,#0xB]
  08042E6E  A17A              LDRB    R1, [R4,#0xA]
  08042E70  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042E74  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042E78  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042E7C  00EB8900          ADD.W   R0, R0, R9,LSL#2
  08042E80  4068              LDR     R0, [R0,#4]
loc_8042E82:
  ; XREF IN: 0x08042DE0(Code_Near_Jump), 0x08042E2E(Code_Near_Jump)
  08042E82  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042E84  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  08042E88  0F98              LDR     R0, [SP,#0x38+arg_4]
  08042E8A  0090              STR     R0, [SP,#0x38+var_38]
  08042E8C  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042E8E  3246              MOV     R2, R6
  08042E90  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08042E94  0020              MOVS    R0, #0
  08042E96  FBF72DFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08042E9A  9BF80000          LDRB.W  R0, [R11]
  08042E9E  0090              STR     R0, [SP,#0x38+var_38]
  08042EA0  0F98              LDR     R0, [SP,#0x38+arg_4]
  08042EA2  0378              LDRB    R3, [R0]
  08042EA4  0022              MOVS    R2, #0
  08042EA6  3146              MOV     R1, R6
  08042EA8  3846              MOV     R0, R7
  08042EAA  F7F7D8FB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08042EAE  DFF8649C          LDR.W   R9, =unk_20001F44  ; XREF OUT: 0x08043B14:off_8043B14, 0x20001F44:unk_20001F44
  08042EB2  2022              MOVS    R2, #0x20 ; ' '
  08042EB4  0521              MOVS    R1, #5
  08042EB6  4846              MOV     R0, R9
  08042EB8  FDF748FE          BL      sub_8040B4C  ; XREF OUT: 0x08040B4C:sub_8040B4C
  08042EBC  DFF8584C          LDR.W   R4, =byte_20001FAF  ; XREF OUT: 0x08043B18:off_8043B18, 0x20001FAF:byte_20001FAF
  08042EC0  02AA              ADD     R2, SP, #0x38+var_30
  08042EC2  0021              MOVS    R1, #0
  08042EC4  2046              MOV     R0, R4
  08042EC6  FDF7EEFA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042ECA  4E20              MOVS    R0, #0x4E ; 'N'
  08042ECC  DFF8E81D          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  08042ED0  00FB081A          MLA.W   R10, R0, R8, R1
  08042ED4  4A46              MOV     R2, R9
  08042ED6  9AF81C11          LDRB.W  R1, [R10,#0x11C]
  08042EDA  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001FAF:byte_20001FAF
  08042EDC  EBF7F2F9          BL      sub_802E2C4  ; XREF OUT: 0x0802E2C4:sub_802E2C4
  08042EE0  0521              MOVS    R1, #5
  08042EE2  4846              MOV     R0, R9
  08042EE4  ECF720FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08042EE8  0021              MOVS    R1, #0
  08042EEA  0091              STR     R1, [SP,#0x38+var_38]
  08042EEC  0023              MOVS    R3, #0
  08042EEE  0246              MOV     R2, R0
  08042EF0  4946              MOV     R1, R9
  08042EF2  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001FAF:byte_20001FAF
  08042EF4  ECF748FF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08042EF8  8046              MOV     R8, R0
  08042EFA  0AF2121A          ADDW    R10, R10, #0x112
  08042EFE  0020              MOVS    R0, #0
  08042F00  0090              STR     R0, [SP,#0x38+var_38]
  08042F02  0346              MOV     R3, R0
  08042F04  0A22              MOVS    R2, #0xA
  08042F06  5146              MOV     R1, R10
  08042F08  0320              MOVS    R0, #3
  08042F0A  ECF73DFF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08042F0E  8346              MOV     R11, R0
  08042F10  2878              LDRB    R0, [R5]
  08042F12  1130              ADDS    R0, #0x11
  08042F14  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042F16  6878              LDRB    R0, [R5,#1]
  08042F18  0F30              ADDS    R0, #0xF
  08042F1A  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042F1C  87F802B0          STRB.W  R11, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042F20  0320              MOVS    R0, #3
  08042F22  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042F24  0020              MOVS    R0, #0
  08042F26  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042F28  0A21              MOVS    R1, #0xA
  08042F2A  5046              MOV     R0, R10
  08042F2C  ECF7FCFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08042F30  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042F32  C6F804A0          STR.W   R10, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042F36  0022              MOVS    R2, #0
  08042F38  3146              MOV     R1, R6
  08042F3A  3846              MOV     R0, R7
  08042F3C  F7F74AFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042F40  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042F42  5844              ADD     R0, R11
  08042F44  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042F46  87F80280          STRB.W  R8, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042F4A  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001FAF:byte_20001FAF
  08042F4C  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042F4E  0020              MOVS    R0, #0
  08042F50  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042F52  0521              MOVS    R1, #5
  08042F54  4846              MOV     R0, R9
  08042F56  ECF7E7FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08042F5A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042F5C  C6F80490          STR.W   R9, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042F60  0022              MOVS    R2, #0
  08042F62  3146              MOV     R1, R6
  08042F64  3846              MOV     R0, R7
  08042F66  F7F735FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042F6A  FFF775B8          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
