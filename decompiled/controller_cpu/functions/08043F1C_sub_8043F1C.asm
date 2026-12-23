; ============================================================================
; Function: sub_8043F1C
; Address:  0x08043F1C - 0x08044148 (size=556 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C67C (sub_803C1F4) [Code_Near_Call]
; Callees (8):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x08040476 (sub_8040476) [Code_Near_Call]
; ============================================================================

sub_8043F1C:
  ; XREF IN: 0x0803C67C(Code_Near_Call)
  08043F1C  2DE9F94F          PUSH.W  {R0,R3-R11,LR}
  08043F20  85B0              SUB     SP, SP, #0x14
  08043F22  8B46              MOV     R11, R1
  08043F24  1546              MOV     R5, R2
  08043F26  DDF84080          LDR.W   R8, [SP,#0x40+arg_0]
  08043F2A  0393              STR     R3, [SP,#0x40+var_34]
  08043F2C  1921              MOVS    R1, #0x19
  08043F2E  01FB03F7          MUL.W   R7, R1, R3
  08043F32  DFF8700D          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08044CA4:off_8044CA4, 0x20001044:unk_20001044
  08043F36  3818              ADDS    R0, R7, R0
  08043F38  90F83390          LDRB.W  R9, [R0,#0x33]
  08043F3C  90F834A0          LDRB.W  R10, [R0,#0x34]
  08043F40  DFF8CC45          LDR.W   R4, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  08043F44  02AA              ADD     R2, SP, #0x40+var_38
  08043F46  0021              MOVS    R1, #0
  08043F48  2046              MOV     R0, R4
  08043F4A  FCF7ACFA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08043F4E  DFF80064          LDR.W   R6, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  08043F52  2878              LDRB    R0, [R5]
  08043F54  1C30              ADDS    R0, #0x1C
  08043F56  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043F58  6878              LDRB    R0, [R5,#1]
  08043F5A  0930              ADDS    R0, #9
  08043F5C  7070              STRB    R0, [R6,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043F5E  8420              MOVS    R0, #0x84
  08043F60  B070              STRB    R0, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043F62  0C20              MOVS    R0, #0xC
  08043F64  F070              STRB    R0, [R6,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043F66  0020              MOVS    R0, #0
  08043F68  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043F6A  0598              LDR     R0, [SP,#0x40+var_2C]
  08043F6C  3F18              ADDS    R7, R7, R0
  08043F6E  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043F70  BBF1010F          CMP.W   R11, #1
  08043F74  29D1              BNE     loc_8043FCA  ; XREF OUT: 0x08043FCA:loc_8043FCA
  08043F76  DFF850B9          LDR.W   R11, =unk_805B75C  ; XREF OUT: 0x080448C8:off_80448C8, 0x0805B75C:unk_805B75C
  08043F7A  0728              CMP     R0, #7
  08043F7C  0BD1              BNE     loc_8043F96  ; XREF OUT: 0x08043F96:loc_8043F96
  08043F7E  F87A              LDRB    R0, [R7,#0xB]
  08043F80  B97A              LDRB    R1, [R7,#0xA]
  08043F82  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043F86  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08043F8A  0BEB8100          ADD.W   R0, R11, R1,LSL#2
  08043F8E  8078              LDRB    R0, [R0,#2]
  08043F90  08B1              CBZ     R0, loc_8043F96  ; XREF OUT: 0x08043F96:loc_8043F96
  08043F92  0620              MOVS    R0, #6
  08043F94  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043F96:
  ; XREF IN: 0x08043F7C(Code_Near_Jump), 0x08043F90(Code_Near_Jump)
  08043F96  F87A              LDRB    R0, [R7,#0xB]
  08043F98  B97A              LDRB    R1, [R7,#0xA]
  08043F9A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043F9E  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08043FA2  0BEB8100          ADD.W   R0, R11, R1,LSL#2
  08043FA6  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08043FAA  8068              LDR     R0, [R0,#8]
  08043FAC  ECF7B6FB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043FB0  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043FB2  F87A              LDRB    R0, [R7,#0xB]
  08043FB4  B97A              LDRB    R1, [R7,#0xA]
  08043FB6  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043FBA  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08043FBE  0BEB8100          ADD.W   R0, R11, R1,LSL#2
  08043FC2  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08043FC6  8068              LDR     R0, [R0,#8]
  08043FC8  4FE0              B       loc_804406A  ; XREF OUT: 0x0804406A:loc_804406A
loc_8043FCA:
  ; XREF IN: 0x08043F74(Code_Near_Jump)
  08043FCA  BBF1020F          CMP.W   R11, #2
  08043FCE  23D1              BNE     loc_8044018  ; XREF OUT: 0x08044018:loc_8044018
  08043FD0  DFF8F8B8          LDR.W   R11, =unk_80559A4  ; XREF OUT: 0x080448CC:off_80448CC, 0x080559A4:unk_80559A4
  08043FD4  0728              CMP     R0, #7
  08043FD6  09D1              BNE     loc_8043FEC  ; XREF OUT: 0x08043FEC:loc_8043FEC
  08043FD8  F87A              LDRB    R0, [R7,#0xB]
  08043FDA  B97A              LDRB    R1, [R7,#0xA]
  08043FDC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043FE0  0BEB4010          ADD.W   R0, R11, R0,LSL#5
  08043FE4  C079              LDRB    R0, [R0,#7]
  08043FE6  08B1              CBZ     R0, loc_8043FEC  ; XREF OUT: 0x08043FEC:loc_8043FEC
  08043FE8  0620              MOVS    R0, #6
  08043FEA  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043FEC:
  ; XREF IN: 0x08043FD6(Code_Near_Jump), 0x08043FE6(Code_Near_Jump)
  08043FEC  F87A              LDRB    R0, [R7,#0xB]
  08043FEE  B97A              LDRB    R1, [R7,#0xA]
  08043FF0  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043FF4  0BEB4010          ADD.W   R0, R11, R0,LSL#5
  08043FF8  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08043FFC  0069              LDR     R0, [R0,#0x10]
  08043FFE  ECF78DFB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08044002  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044004  F87A              LDRB    R0, [R7,#0xB]
  08044006  B97A              LDRB    R1, [R7,#0xA]
  08044008  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804400C  0BEB4010          ADD.W   R0, R11, R0,LSL#5
  08044010  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08044014  0069              LDR     R0, [R0,#0x10]
  08044016  28E0              B       loc_804406A  ; XREF OUT: 0x0804406A:loc_804406A
loc_8044018:
  ; XREF IN: 0x08043FCE(Code_Near_Jump)
  08044018  DFF8B4B8          LDR.W   R11, =unk_8065844  ; XREF OUT: 0x080448D0:off_80448D0, 0x08065844:unk_8065844
  0804401C  0728              CMP     R0, #7
  0804401E  0BD1              BNE     loc_8044038  ; XREF OUT: 0x08044038:loc_8044038
  08044020  F87A              LDRB    R0, [R7,#0xB]
  08044022  B97A              LDRB    R1, [R7,#0xA]
  08044024  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044028  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804402C  0BEB8100          ADD.W   R0, R11, R1,LSL#2
  08044030  4078              LDRB    R0, [R0,#1]
  08044032  08B1              CBZ     R0, loc_8044038  ; XREF OUT: 0x08044038:loc_8044038
  08044034  0620              MOVS    R0, #6
  08044036  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8044038:
  ; XREF IN: 0x0804401E(Code_Near_Jump), 0x08044032(Code_Near_Jump)
  08044038  F87A              LDRB    R0, [R7,#0xB]
  0804403A  B97A              LDRB    R1, [R7,#0xA]
  0804403C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044040  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08044044  0BEB8100          ADD.W   R0, R11, R1,LSL#2
  08044048  00EB8800          ADD.W   R0, R0, R8,LSL#2
  0804404C  4068              LDR     R0, [R0,#4]
  0804404E  ECF765FB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08044052  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044054  F87A              LDRB    R0, [R7,#0xB]
  08044056  B97A              LDRB    R1, [R7,#0xA]
  08044058  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804405C  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08044060  0BEB8100          ADD.W   R0, R11, R1,LSL#2
  08044064  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08044068  4068              LDR     R0, [R0,#4]
loc_804406A:
  ; XREF IN: 0x08043FC8(Code_Near_Jump), 0x08044016(Code_Near_Jump)
  0804406A  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804406C  1298              LDR     R0, [SP,#0x40+arg_8]
  0804406E  0190              STR     R0, [SP,#0x40+var_3C]
  08044070  1198              LDR     R0, [SP,#0x40+arg_4]
  08044072  0090              STR     R0, [SP,#0x40+var_40]
  08044074  B378              LDRB    R3, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044076  2246              MOV     R2, R4
  08044078  9DF81810          LDRB.W  R1, [SP,#0x40+var_28]
  0804407C  0020              MOVS    R0, #0
  0804407E  FAF739FA          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044082  1298              LDR     R0, [SP,#0x40+arg_8]
  08044084  0078              LDRB    R0, [R0]
  08044086  0090              STR     R0, [SP,#0x40+var_40]
  08044088  1198              LDR     R0, [SP,#0x40+arg_4]
  0804408A  0378              LDRB    R3, [R0]
  0804408C  0022              MOVS    R2, #0
  0804408E  2146              MOV     R1, R4
  08044090  3046              MOV     R0, R6
  08044092  F6F7E4FA          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08044096  2878              LDRB    R0, [R5]
  08044098  401D              ADDS    R0, R0, #5
  0804409A  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804409C  6878              LDRB    R0, [R5,#1]
  0804409E  401D              ADDS    R0, R0, #5
  080440A0  7070              STRB    R0, [R6,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080440A2  1320              MOVS    R0, #0x13
  080440A4  B070              STRB    R0, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080440A6  F070              STRB    R0, [R6,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080440A8  0398              LDR     R0, [SP,#0x40+var_34]
  080440AA  401C              ADDS    R0, R0, #1
  080440AC  DFF8F41B          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08044CA4:off_8044CA4, 0x20001044:unk_20001044
  080440B0  91F89510          LDRB.W  R1, [R1,#(byte_200010D9 - 0x20001044)]  ; XREF OUT: 0x200010D9:byte_200010D9
  080440B4  8142              CMP     R1, R0
  080440B6  1EBF              ITTT NE
  080440B8  DFF8E81B          LDRNE.W R1, =unk_20001044  ; XREF OUT: 0x08044CA4:off_8044CA4, 0x20001044:unk_20001044
  080440BC  91F89410          LDRBNE.W R1, [R1,#(byte_200010D8 - 0x20001044)]  ; XREF OUT: 0x200010D8:byte_200010D8
  080440C0  8142              CMPNE   R1, R0
  080440C2  38D1              BNE     loc_8044136  ; XREF OUT: 0x08044136:loc_8044136
  080440C4  B9F1000F          CMP.W   R9, #0
  080440C8  20D0              BEQ     loc_804410C  ; XREF OUT: 0x0804410C:loc_804410C
  080440CA  0120              MOVS    R0, #1
  080440CC  0090              STR     R0, [SP,#0x40+var_40]
  080440CE  1B23              MOVS    R3, #0x1B
  080440D0  A878              LDRB    R0, [R5,#2]
  080440D2  821E              SUBS    R2, R0, #2
  080440D4  D2B2              UXTB    R2, R2
  080440D6  6878              LDRB    R0, [R5,#1]
  080440D8  411C              ADDS    R1, R0, #1
  080440DA  C9B2              UXTB    R1, R1
  080440DC  2878              LDRB    R0, [R5]
  080440DE  401C              ADDS    R0, R0, #1
  080440E0  C0B2              UXTB    R0, R0
  080440E2  EBF781FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080440E6  1621              MOVS    R1, #0x16
  080440E8  3046              MOV     R0, R6
  080440EA  F6F7CFF9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080440EE  BAF1000F          CMP.W   R10, #0
  080440F2  26D0              BEQ     loc_8044142  ; XREF OUT: 0x08044142:loc_8044142
  080440F4  0023              MOVS    R3, #0
  080440F6  DFF8F42C          LDR.W   R2, =unk_804CF38  ; XREF OUT: 0x08044DEC:off_8044DEC, 0x0804CF38:unk_804CF38
  080440FA  7078              LDRB    R0, [R6,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080440FC  411C              ADDS    R1, R0, #1
  080440FE  C9B2              UXTB    R1, R1
  08044100  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044102  401C              ADDS    R0, R0, #1
  08044104  C0B2              UXTB    R0, R0
  08044106  F7F7B7FF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  0804410A  1AE0              B       loc_8044142  ; XREF OUT: 0x08044142:loc_8044142
loc_804410C:
  ; XREF IN: 0x080440C8(Code_Near_Jump)
  0804410C  0023              MOVS    R3, #0
  0804410E  5246              MOV     R2, R10
  08044110  0021              MOVS    R1, #0
  08044112  3046              MOV     R0, R6
  08044114  FCF7AFF9          BL      sub_8040476  ; XREF OUT: 0x08040476:sub_8040476
  08044118  0120              MOVS    R0, #1
  0804411A  0090              STR     R0, [SP,#0x40+var_40]
  0804411C  1B23              MOVS    R3, #0x1B
  0804411E  A878              LDRB    R0, [R5,#2]
  08044120  821E              SUBS    R2, R0, #2
  08044122  D2B2              UXTB    R2, R2
  08044124  6878              LDRB    R0, [R5,#1]
  08044126  411C              ADDS    R1, R0, #1
  08044128  C9B2              UXTB    R1, R1
  0804412A  2878              LDRB    R0, [R5]
  0804412C  401C              ADDS    R0, R0, #1
  0804412E  C0B2              UXTB    R0, R0
  08044130  EBF75AFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08044134  05E0              B       loc_8044142  ; XREF OUT: 0x08044142:loc_8044142
loc_8044136:
  ; XREF IN: 0x080440C2(Code_Near_Jump)
  08044136  0023              MOVS    R3, #0
  08044138  5246              MOV     R2, R10
  0804413A  4946              MOV     R1, R9
  0804413C  3046              MOV     R0, R6
  0804413E  FCF79AF9          BL      sub_8040476  ; XREF OUT: 0x08040476:sub_8040476
loc_8044142:
  ; XREF IN: 0x080440F2(Code_Near_Jump), 0x0804410A(Code_Near_Jump), 0x08044134(Code_Near_Jump)
  08044142  07B0              ADD     SP, SP, #0x1C
  08044144  BDE8F08F          POP.W   {R4-R11,PC}
