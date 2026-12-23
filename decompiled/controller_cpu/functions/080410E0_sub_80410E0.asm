; ============================================================================
; Function: sub_80410E0
; Address:  0x080410E0 - 0x08041338 (size=600 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C36A (sub_803C1F4) [Code_Near_Call]
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x08040B4C (sub_8040B4C) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x08042054 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_80410E0:
  ; XREF IN: 0x0803C36A(Code_Near_Call)
  080410E0  2DE9F84F          PUSH.W  {R3-R11,LR}
  080410E4  84B0              SUB     SP, SP, #0x10
  080410E6  0746              MOV     R7, R0
  080410E8  0D46              MOV     R5, R1
  080410EA  9146              MOV     R9, R2
  080410EC  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  080410F0  DDF840A0          LDR.W   R10, [SP,#0x38+arg_8]
  080410F4  DFF8584B          LDR.W   R4, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  080410F8  02AA              ADD     R2, SP, #0x38+var_30
  080410FA  0021              MOVS    R1, #0
  080410FC  2046              MOV     R0, R4
  080410FE  FFF7D2F9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08041102  DFF8486B          LDR.W   R6, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  08041106  99F80000          LDRB.W  R0, [R9]
  0804110A  001D              ADDS    R0, R0, #4
  0804110C  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804110E  99F80100          LDRB.W  R0, [R9,#1]
  08041112  401D              ADDS    R0, R0, #5
  08041114  7070              STRB    R0, [R6,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041116  0020              MOVS    R0, #0
  08041118  B070              STRB    R0, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804111A  F070              STRB    R0, [R6,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  0804111C  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08041120  1921              MOVS    R1, #0x19
  08041122  01FB0077          MLA.W   R7, R1, R0, R7
  08041126  F87A              LDRB    R0, [R7,#0xB]
  08041128  B97A              LDRB    R1, [R7,#0xA]
  0804112A  01EB0022          ADD.W   R2, R1, R0,LSL#8
  0804112E  DFF8C01C          LDR.W   R1, =dword_20001F7C  ; XREF OUT: 0x08041DF0:off_8041DF0, 0x20001F7C:dword_20001F7C
  08041132  DFF8C00C          LDR.W   R0, =unk_804D758  ; XREF OUT: 0x08041DF4:off_8041DF4, 0x0804D758:unk_804D758
  08041136  012D              CMP     R5, #1
  08041138  09D1              BNE     loc_804114E  ; XREF OUT: 0x0804114E:loc_804114E
  0804113A  02EB8203          ADD.W   R3, R2, R2,LSL#2
  0804113E  DFF8AC2C          LDR.W   R2, =unk_805B75C  ; XREF OUT: 0x08041DEC:off_8041DEC, 0x0805B75C:unk_805B75C
  08041142  02EB8302          ADD.W   R2, R2, R3,LSL#2
  08041146  02EBC802          ADD.W   R2, R2, R8,LSL#3
  0804114A  9268              LDR     R2, [R2,#8]
  0804114C  12E0              B       loc_8041174  ; XREF OUT: 0x08041174:loc_8041174
loc_804114E:
  ; XREF IN: 0x08041138(Code_Near_Jump)
  0804114E  022D              CMP     R5, #2
  08041150  07D1              BNE     loc_8041162  ; XREF OUT: 0x08041162:loc_8041162
  08041152  DFF8043B          LDR.W   R3, =unk_80559A4  ; XREF OUT: 0x08041C58:off_8041C58, 0x080559A4:unk_80559A4
  08041156  03EB4212          ADD.W   R2, R3, R2,LSL#5
  0804115A  02EBC802          ADD.W   R2, R2, R8,LSL#3
  0804115E  1269              LDR     R2, [R2,#0x10]
  08041160  08E0              B       loc_8041174  ; XREF OUT: 0x08041174:loc_8041174
loc_8041162:
  ; XREF IN: 0x08041150(Code_Near_Jump)
  08041162  02EB4203          ADD.W   R3, R2, R2,LSL#1
  08041166  DFF8EC2A          LDR.W   R2, =unk_8065844  ; XREF OUT: 0x08041C54:off_8041C54, 0x08065844:unk_8065844
  0804116A  02EB8302          ADD.W   R2, R2, R3,LSL#2
  0804116E  02EB8802          ADD.W   R2, R2, R8,LSL#2
  08041172  5268              LDR     R2, [R2,#4]
loc_8041174:
  ; XREF IN: 0x0804114C(Code_Near_Jump), 0x08041160(Code_Near_Jump)
  08041174  1278              LDRB    R2, [R2]
  08041176  00EBC200          ADD.W   R0, R0, R2,LSL#3
  0804117A  0838              SUBS    R0, #8
  0804117C  0860              STR     R0, [R1]  ; XREF OUT: 0x20001F7C:dword_20001F7C
  0804117E  0022              MOVS    R2, #0
  08041180  3046              MOV     R0, R6
  08041182  F9F7E2FA          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08041186  DFF870BC          LDR.W   R11, =unk_20001D10  ; XREF OUT: 0x08041DF8:off_8041DF8, 0x20001D10:unk_20001D10
  0804118A  2022              MOVS    R2, #0x20 ; ' '
  0804118C  8021              MOVS    R1, #0x80
  0804118E  5846              MOV     R0, R11
  08041190  FFF7DCFC          BL      sub_8040B4C  ; XREF OUT: 0x08040B4C:sub_8040B4C
  08041194  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041196  012D              CMP     R5, #1
  08041198  37D1              BNE     loc_804120A  ; XREF OUT: 0x0804120A:loc_804120A
  0804119A  DFF8505C          LDR.W   R5, =unk_805B75C  ; XREF OUT: 0x08041DEC:off_8041DEC, 0x0805B75C:unk_805B75C
  0804119E  0728              CMP     R0, #7
  080411A0  0BD1              BNE     loc_80411BA  ; XREF OUT: 0x080411BA:loc_80411BA
  080411A2  F87A              LDRB    R0, [R7,#0xB]
  080411A4  B97A              LDRB    R1, [R7,#0xA]
  080411A6  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080411AA  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080411AE  05EB8100          ADD.W   R0, R5, R1,LSL#2
  080411B2  8078              LDRB    R0, [R0,#2]
  080411B4  08B1              CBZ     R0, loc_80411BA  ; XREF OUT: 0x080411BA:loc_80411BA
  080411B6  0620              MOVS    R0, #6
  080411B8  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80411BA:
  ; XREF IN: 0x080411A0(Code_Near_Jump), 0x080411B4(Code_Near_Jump)
  080411BA  F87A              LDRB    R0, [R7,#0xB]
  080411BC  B97A              LDRB    R1, [R7,#0xA]
  080411BE  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080411C2  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080411C6  05EB8100          ADD.W   R0, R5, R1,LSL#2
  080411CA  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080411CE  8068              LDR     R0, [R0,#8]
  080411D0  EFF7A4FA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080411D4  401E              SUBS    R0, R0, #1
  080411D6  C0B2              UXTB    R0, R0
  080411D8  0021              MOVS    R1, #0
  080411DA  0128              CMP     R0, #1
  080411DC  C0F28280          BLT.W   loc_80412E4  ; XREF OUT: 0x080412E4:loc_80412E4
  080411E0  5A46              MOV     R2, R11
loc_80411E2:
  ; XREF IN: 0x08041206(Code_Near_Jump)
  080411E2  FB7A              LDRB    R3, [R7,#0xB]
  080411E4  97F80AC0          LDRB.W  R12, [R7,#0xA]
  080411E8  0CEB0323          ADD.W   R3, R12, R3,LSL#8
  080411EC  03EB830C          ADD.W   R12, R3, R3,LSL#2
  080411F0  05EBC803          ADD.W   R3, R5, R8,LSL#3
  080411F4  03EB8C03          ADD.W   R3, R3, R12,LSL#2
  080411F8  9B68              LDR     R3, [R3,#8]
  080411FA  CB18              ADDS    R3, R1, R3
  080411FC  5B78              LDRB    R3, [R3,#1]
  080411FE  02F8013B          STRB.W  R3, [R2],#1
  08041202  491C              ADDS    R1, R1, #1
  08041204  8142              CMP     R1, R0
  08041206  ECDB              BLT     loc_80411E2  ; XREF OUT: 0x080411E2:loc_80411E2
  08041208  6CE0              B       loc_80412E4  ; XREF OUT: 0x080412E4:loc_80412E4
loc_804120A:
  ; XREF IN: 0x08041198(Code_Near_Jump)
  0804120A  022D              CMP     R5, #2
  0804120C  34D1              BNE     loc_8041278  ; XREF OUT: 0x08041278:loc_8041278
  0804120E  0728              CMP     R0, #7
  08041210  0DD1              BNE     loc_804122E  ; XREF OUT: 0x0804122E:loc_804122E
  08041212  F87A              LDRB    R0, [R7,#0xB]
  08041214  B97A              LDRB    R1, [R7,#0xA]
  08041216  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804121A  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804121E  DFF8CC0B          LDR.W   R0, =unk_805B75C  ; XREF OUT: 0x08041DEC:off_8041DEC, 0x0805B75C:unk_805B75C
  08041222  00EB8100          ADD.W   R0, R0, R1,LSL#2
  08041226  8078              LDRB    R0, [R0,#2]
  08041228  08B1              CBZ     R0, loc_804122E  ; XREF OUT: 0x0804122E:loc_804122E
  0804122A  0620              MOVS    R0, #6
  0804122C  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_804122E:
  ; XREF IN: 0x08041210(Code_Near_Jump), 0x08041228(Code_Near_Jump)
  0804122E  DFF8285A          LDR.W   R5, =unk_80559A4  ; XREF OUT: 0x08041C58:off_8041C58, 0x080559A4:unk_80559A4
  08041232  F87A              LDRB    R0, [R7,#0xB]
  08041234  B97A              LDRB    R1, [R7,#0xA]
  08041236  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804123A  05EB4010          ADD.W   R0, R5, R0,LSL#5
  0804123E  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041242  0069              LDR     R0, [R0,#0x10]
  08041244  EFF76AFA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041248  401E              SUBS    R0, R0, #1
  0804124A  C0B2              UXTB    R0, R0
  0804124C  0021              MOVS    R1, #0
  0804124E  0128              CMP     R0, #1
  08041250  48DB              BLT     loc_80412E4  ; XREF OUT: 0x080412E4:loc_80412E4
  08041252  5A46              MOV     R2, R11
loc_8041254:
  ; XREF IN: 0x08041274(Code_Near_Jump)
  08041254  FB7A              LDRB    R3, [R7,#0xB]
  08041256  97F80AC0          LDRB.W  R12, [R7,#0xA]
  0804125A  0CEB0323          ADD.W   R3, R12, R3,LSL#8
  0804125E  05EBC80C          ADD.W   R12, R5, R8,LSL#3
  08041262  0CEB4313          ADD.W   R3, R12, R3,LSL#5
  08041266  1B69              LDR     R3, [R3,#0x10]
  08041268  CB18              ADDS    R3, R1, R3
  0804126A  5B78              LDRB    R3, [R3,#1]
  0804126C  02F8013B          STRB.W  R3, [R2],#1
  08041270  491C              ADDS    R1, R1, #1
  08041272  8142              CMP     R1, R0
  08041274  EEDB              BLT     loc_8041254  ; XREF OUT: 0x08041254:loc_8041254
  08041276  35E0              B       loc_80412E4  ; XREF OUT: 0x080412E4:loc_80412E4
loc_8041278:
  ; XREF IN: 0x0804120C(Code_Near_Jump)
  08041278  DFF8D859          LDR.W   R5, =unk_8065844  ; XREF OUT: 0x08041C54:off_8041C54, 0x08065844:unk_8065844
  0804127C  0728              CMP     R0, #7
  0804127E  0BD1              BNE     loc_8041298  ; XREF OUT: 0x08041298:loc_8041298
  08041280  F87A              LDRB    R0, [R7,#0xB]
  08041282  B97A              LDRB    R1, [R7,#0xA]
  08041284  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041288  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804128C  05EB8100          ADD.W   R0, R5, R1,LSL#2
  08041290  4078              LDRB    R0, [R0,#1]
  08041292  08B1              CBZ     R0, loc_8041298  ; XREF OUT: 0x08041298:loc_8041298
  08041294  0620              MOVS    R0, #6
  08041296  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041298:
  ; XREF IN: 0x0804127E(Code_Near_Jump), 0x08041292(Code_Near_Jump)
  08041298  F87A              LDRB    R0, [R7,#0xB]
  0804129A  B97A              LDRB    R1, [R7,#0xA]
  0804129C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080412A0  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080412A4  05EB8100          ADD.W   R0, R5, R1,LSL#2
  080412A8  00EB8800          ADD.W   R0, R0, R8,LSL#2
  080412AC  4068              LDR     R0, [R0,#4]
  080412AE  EFF735FA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080412B2  401E              SUBS    R0, R0, #1
  080412B4  C0B2              UXTB    R0, R0
  080412B6  0021              MOVS    R1, #0
  080412B8  0128              CMP     R0, #1
  080412BA  13DB              BLT     loc_80412E4  ; XREF OUT: 0x080412E4:loc_80412E4
  080412BC  5A46              MOV     R2, R11
loc_80412BE:
  ; XREF IN: 0x080412E2(Code_Near_Jump)
  080412BE  FB7A              LDRB    R3, [R7,#0xB]
  080412C0  97F80AC0          LDRB.W  R12, [R7,#0xA]
  080412C4  0CEB0323          ADD.W   R3, R12, R3,LSL#8
  080412C8  03EB430C          ADD.W   R12, R3, R3,LSL#1
  080412CC  05EB8803          ADD.W   R3, R5, R8,LSL#2
  080412D0  03EB8C03          ADD.W   R3, R3, R12,LSL#2
  080412D4  5B68              LDR     R3, [R3,#4]
  080412D6  CB18              ADDS    R3, R1, R3
  080412D8  5B78              LDRB    R3, [R3,#1]
  080412DA  02F8013B          STRB.W  R3, [R2],#1
  080412DE  491C              ADDS    R1, R1, #1
  080412E0  8142              CMP     R1, R0
  080412E2  ECDB              BLT     loc_80412BE  ; XREF OUT: 0x080412BE:loc_80412BE
loc_80412E4:
  ; XREF IN: 0x080411DC(Code_Near_Jump), 0x08041208(Code_Near_Jump), 0x08041250(Code_Near_Jump), 0x08041276(Code_Near_Jump), 0x080412BA(Code_Near_Jump)
  080412E4  99F80000          LDRB.W  R0, [R9]
  080412E8  1930              ADDS    R0, #0x19
  080412EA  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F78:byte_20001F78
  080412EC  99F80100          LDRB.W  R0, [R9,#1]
  080412F0  0930              ADDS    R0, #9
  080412F2  7070              STRB    R0, [R6,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080412F4  8420              MOVS    R0, #0x84
  080412F6  B070              STRB    R0, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080412F8  0C20              MOVS    R0, #0xC
  080412FA  F070              STRB    R0, [R6,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080412FC  0020              MOVS    R0, #0
  080412FE  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041300  8021              MOVS    R1, #0x80
  08041302  5846              MOV     R0, R11
  08041304  EEF710FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08041308  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804130A  C4F804B0          STR.W   R11, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804130E  CDF804A0          STR.W   R10, [SP,#0x38+var_34]
  08041312  0F98              LDR     R0, [SP,#0x38+arg_4]
  08041314  0090              STR     R0, [SP,#0x38+var_38]
  08041316  B378              LDRB    R3, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041318  2246              MOV     R2, R4
  0804131A  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  0804131E  0020              MOVS    R0, #0
  08041320  FDF7E8F8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08041324  9AF80000          LDRB.W  R0, [R10]
  08041328  0090              STR     R0, [SP,#0x38+var_38]
  0804132A  0F98              LDR     R0, [SP,#0x38+arg_4]
  0804132C  0378              LDRB    R3, [R0]
  0804132E  0022              MOVS    R2, #0
  08041330  2146              MOV     R1, R4
  08041332  3046              MOV     R0, R6
  08041334  00F08EBE          B.W     loc_8042054  ; XREF OUT: 0x08042054:loc_8042054
