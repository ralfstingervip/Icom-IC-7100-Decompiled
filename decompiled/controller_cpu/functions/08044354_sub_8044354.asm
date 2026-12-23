; ============================================================================
; Function: sub_8044354
; Address:  0x08044354 - 0x08044510 (size=444 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C4F8 (sub_803C1F4) [Code_Near_Call]
; Callees (5):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8044354:
  ; XREF IN: 0x0803C4F8(Code_Near_Call)
  08044354  2DE9F64F          PUSH.W  {R1,R2,R4-R11,LR}
  08044358  83B0              SUB     SP, SP, #0xC
  0804435A  0646              MOV     R6, R0
  0804435C  9A46              MOV     R10, R3
  0804435E  0F9C              LDR     R4, [SP,#0x38+arg_4]
  08044360  4FF00009          MOV.W   R9, #0
  08044364  6A4D              LDR     R5, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  08044366  02AA              ADD     R2, SP, #0x38+var_30
  08044368  0021              MOVS    R1, #0
  0804436A  2846              MOV     R0, R5
  0804436C  FCF79BF8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044370  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08044374  1921              MOVS    R1, #0x19
  08044376  01FB0066          MLA.W   R6, R1, R0, R6
  0804437A  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804437C  F17A              LDRB    R1, [R6,#0xB]
  0804437E  B27A              LDRB    R2, [R6,#0xA]
  08044380  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08044384  4FF48272          MOV.W   R2, #0x104
  08044388  89B2              UXTH    R1, R1
  0804438A  9142              CMP     R1, R2
  0804438C  04D3              BCC     loc_8044398  ; XREF OUT: 0x08044398:loc_8044398
  0804438E  0728              CMP     R0, #7
  08044390  10D1              BNE     loc_80443B4  ; XREF OUT: 0x080443B4:loc_80443B4
  08044392  DFF85C0A          LDR.W   R0, =unk_8057A04  ; XREF OUT: 0x08044DF0:off_8044DF0, 0x08057A04:unk_8057A04
  08044396  09E0              B       loc_80443AC  ; XREF OUT: 0x080443AC:loc_80443AC
loc_8044398:
  ; XREF IN: 0x0804438C(Code_Near_Jump)
  08044398  0728              CMP     R0, #7
  0804439A  0BD1              BNE     loc_80443B4  ; XREF OUT: 0x080443B4:loc_80443B4
  0804439C  F07A              LDRB    R0, [R6,#0xB]
  0804439E  B17A              LDRB    R1, [R6,#0xA]
  080443A0  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080443A4  DFF84C1A          LDR.W   R1, =unk_80559A4  ; XREF OUT: 0x08044DF4:off_8044DF4, 0x080559A4:unk_80559A4
  080443A8  01EB4010          ADD.W   R0, R1, R0,LSL#5
loc_80443AC:
  ; XREF IN: 0x08044396(Code_Near_Jump)
  080443AC  C079              LDRB    R0, [R0,#7]
  080443AE  08B1              CBZ     R0, loc_80443B4  ; XREF OUT: 0x080443B4:loc_80443B4
  080443B0  0620              MOVS    R0, #6
  080443B2  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80443B4:
  ; XREF IN: 0x08044390(Code_Near_Jump), 0x0804439A(Code_Near_Jump), 0x080443AE(Code_Near_Jump)
  080443B4  DFF8407A          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08044DF8:off_8044DF8, 0x20001F78:byte_20001F78
  080443B8  0398              LDR     R0, [SP,#0x38+var_2C]
  080443BA  0078              LDRB    R0, [R0]
  080443BC  401D              ADDS    R0, R0, #5
  080443BE  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080443C0  0398              LDR     R0, [SP,#0x38+var_2C]
  080443C2  4078              LDRB    R0, [R0,#1]
  080443C4  801C              ADDS    R0, R0, #2
  080443C6  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080443C8  9C20              MOVS    R0, #0x9C
  080443CA  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080443CC  B07A              LDRB    R0, [R6,#0xA]
  080443CE  F17A              LDRB    R1, [R6,#0xB]
  080443D0  DFF8208A          LDR.W   R8, =unk_80559A4  ; XREF OUT: 0x08044DF4:off_8044DF4, 0x080559A4:unk_80559A4
  080443D4  00EB0122          ADD.W   R2, R0, R1,LSL#8
  080443D8  4FF48273          MOV.W   R3, #0x104
  080443DC  92B2              UXTH    R2, R2
  080443DE  9A42              CMP     R2, R3
  080443E0  0AD3              BCC     loc_80443F8  ; XREF OUT: 0x080443F8:loc_80443F8
  080443E2  42F27000          MOVW    R0, #0x2070
  080443E6  08EBCA01          ADD.W   R1, R8, R10,LSL#3
  080443EA  50F801B0          LDR.W   R11, [R0,R1]
  080443EE  5846              MOV     R0, R11
  080443F0  ECF794F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080443F4  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080443F6  13E0              B       loc_8044420  ; XREF OUT: 0x08044420:loc_8044420
loc_80443F8:
  ; XREF IN: 0x080443E0(Code_Near_Jump)
  080443F8  00EB0120          ADD.W   R0, R0, R1,LSL#8
  080443FC  08EB4010          ADD.W   R0, R8, R0,LSL#5
  08044400  00EBCA00          ADD.W   R0, R0, R10,LSL#3
  08044404  0069              LDR     R0, [R0,#0x10]
  08044406  ECF789F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804440A  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804440C  F07A              LDRB    R0, [R6,#0xB]
  0804440E  B17A              LDRB    R1, [R6,#0xA]
  08044410  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044414  08EB4010          ADD.W   R0, R8, R0,LSL#5
  08044418  00EBCA00          ADD.W   R0, R0, R10,LSL#3
  0804441C  D0F810B0          LDR.W   R11, [R0,#0x10]
loc_8044420:
  ; XREF IN: 0x080443F6(Code_Near_Jump)
  08044420  C5F804B0          STR.W   R11, [R5,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044424  0194              STR     R4, [SP,#0x38+var_34]
  08044426  0E98              LDR     R0, [SP,#0x38+arg_0]
  08044428  0090              STR     R0, [SP,#0x38+var_38]
  0804442A  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804442C  2A46              MOV     R2, R5
  0804442E  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08044432  0020              MOVS    R0, #0
  08044434  FAF75EF8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044438  2078              LDRB    R0, [R4]
  0804443A  0090              STR     R0, [SP,#0x38+var_38]
  0804443C  0E98              LDR     R0, [SP,#0x38+arg_0]
  0804443E  0378              LDRB    R3, [R0]
  08044440  4A46              MOV     R2, R9
  08044442  2946              MOV     R1, R5
  08044444  3846              MOV     R0, R7
  08044446  F6F70AF9          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0804444A  BAF1000F          CMP.W   R10, #0
  0804444E  12D0              BEQ     loc_8044476  ; XREF OUT: 0x08044476:loc_8044476
  08044450  B07A              LDRB    R0, [R6,#0xA]
  08044452  F17A              LDRB    R1, [R6,#0xB]
  08044454  00EB0122          ADD.W   R2, R0, R1,LSL#8
  08044458  4FF48273          MOV.W   R3, #0x104
  0804445C  92B2              UXTH    R2, R2
  0804445E  9A42              CMP     R2, R3
  08044460  2EBF              ITEE CS
  08044462  42F26000          MOVWCS  R0, #0x2060
  08044466  00EB0120          ADDCC.W R0, R0, R1,LSL#8
  0804446A  4001              LSLCC   R0, R0, #5
  0804446C  10F80800          LDRB.W  R0, [R0,R8]
  08044470  401C              ADDS    R0, R0, #1
  08044472  5FFA80F9          UXTB.W  R9, R0
loc_8044476:
  ; XREF IN: 0x0804444E(Code_Near_Jump)
  08044476  307B              LDRB    R0, [R6,#0xC]
  08044478  FF28              CMP     R0, #0xFF
  0804447A  47D0              BEQ     loc_804450C  ; XREF OUT: 0x0804450C:loc_804450C
  0804447C  0398              LDR     R0, [SP,#0x38+var_2C]
  0804447E  0078              LDRB    R0, [R0]
  08044480  1130              ADDS    R0, #0x11
  08044482  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044484  0398              LDR     R0, [SP,#0x38+var_2C]
  08044486  4078              LDRB    R0, [R0,#1]
  08044488  0F30              ADDS    R0, #0xF
  0804448A  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804448C  9020              MOVS    R0, #0x90
  0804448E  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044490  307B              LDRB    R0, [R6,#0xC]
  08044492  4844              ADD     R0, R9
  08044494  B17A              LDRB    R1, [R6,#0xA]
  08044496  F27A              LDRB    R2, [R6,#0xB]
  08044498  01EB0223          ADD.W   R3, R1, R2,LSL#8
  0804449C  4FF4827C          MOV.W   R12, #0x104
  080444A0  9BB2              UXTH    R3, R3
  080444A2  6345              CMP     R3, R12
  080444A4  09D3              BCC     loc_80444BA  ; XREF OUT: 0x080444BA:loc_80444BA
  080444A6  08F50051          ADD.W   R1, R8, #0x2000
  080444AA  6031              ADDS    R1, #0x60 ; '`'
  080444AC  C969              LDR     R1, [R1,#(dword_8057A20 - 0x8057A04)]  ; XREF OUT: 0x08057A20:dword_8057A20
  080444AE  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  080444B2  6860              STR     R0, [R5,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080444B4  307B              LDRB    R0, [R6,#0xC]
  080444B6  4844              ADD     R0, R9
  080444B8  10E0              B       loc_80444DC  ; XREF OUT: 0x080444DC:loc_80444DC
loc_80444BA:
  ; XREF IN: 0x080444A4(Code_Near_Jump)
  080444BA  01EB0221          ADD.W   R1, R1, R2,LSL#8
  080444BE  08EB4111          ADD.W   R1, R8, R1,LSL#5
  080444C2  C969              LDR     R1, [R1,#0x1C]
  080444C4  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  080444C8  6860              STR     R0, [R5,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080444CA  307B              LDRB    R0, [R6,#0xC]
  080444CC  4844              ADD     R0, R9
  080444CE  F17A              LDRB    R1, [R6,#0xB]
  080444D0  B27A              LDRB    R2, [R6,#0xA]
  080444D2  02EB0121          ADD.W   R1, R2, R1,LSL#8
  080444D6  08EB4111          ADD.W   R1, R8, R1,LSL#5
  080444DA  C969              LDR     R1, [R1,#0x1C]
loc_80444DC:
  ; XREF IN: 0x080444B8(Code_Near_Jump)
  080444DC  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  080444E0  ECF71CF9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080444E4  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080444E6  0194              STR     R4, [SP,#0x38+var_34]
  080444E8  0E98              LDR     R0, [SP,#0x38+arg_0]
  080444EA  0090              STR     R0, [SP,#0x38+var_38]
  080444EC  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080444EE  2A46              MOV     R2, R5
  080444F0  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  080444F4  0420              MOVS    R0, #4
  080444F6  F9F7FDFF          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080444FA  2078              LDRB    R0, [R4]
  080444FC  0090              STR     R0, [SP,#0x38+var_38]
  080444FE  0E98              LDR     R0, [SP,#0x38+arg_0]
  08044500  0378              LDRB    R3, [R0]
  08044502  0022              MOVS    R2, #0
  08044504  2946              MOV     R1, R5
  08044506  3846              MOV     R0, R7
  08044508  F6F7A9F8          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_804450C:
  ; XREF IN: 0x0804447A(Code_Near_Jump)
  0804450C  FDF7A4BD          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
