; ============================================================================
; Function: sub_8041C5C
; Address:  0x08041C5C - 0x08041DEA (size=398 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C428 (sub_803C1F4) [Code_Near_Call]
; Callees (5):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x08042022 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8041C5C:
  ; XREF IN: 0x0803C428(Code_Near_Call)
  08041C5C  2DE9F84F          PUSH.W  {R3-R11,LR}
  08041C60  84B0              SUB     SP, SP, #0x10
  08041C62  0646              MOV     R6, R0
  08041C64  8A46              MOV     R10, R1
  08041C66  9346              MOV     R11, R2
  08041C68  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  08041C6C  0F9D              LDR     R5, [SP,#0x38+arg_4]
  08041C6E  DDF84090          LDR.W   R9, [SP,#0x38+arg_8]
  08041C72  DFF8D07C          LDR.W   R7, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  08041C76  02AA              ADD     R2, SP, #0x38+var_30
  08041C78  0021              MOVS    R1, #0
  08041C7A  3846              MOV     R0, R7
  08041C7C  FEF713FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08041C80  DFF8C44C          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  08041C84  9BF80000          LDRB.W  R0, [R11]
  08041C88  401D              ADDS    R0, R0, #5
  08041C8A  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041C8C  9BF80100          LDRB.W  R0, [R11,#1]
  08041C90  801C              ADDS    R0, R0, #2
  08041C92  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041C94  9C20              MOVS    R0, #0x9C
  08041C96  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041C98  0020              MOVS    R0, #0
  08041C9A  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041C9C  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08041CA0  1921              MOVS    R1, #0x19
  08041CA2  01FB0066          MLA.W   R6, R1, R0, R6
  08041CA6  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041CA8  BAF1010F          CMP.W   R10, #1
  08041CAC  29D1              BNE     loc_8041D02  ; XREF OUT: 0x08041D02:loc_8041D02
  08041CAE  DFF83CA1          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08041DEC:off_8041DEC, 0x0805B75C:unk_805B75C
  08041CB2  0728              CMP     R0, #7
  08041CB4  0BD1              BNE     loc_8041CCE  ; XREF OUT: 0x08041CCE:loc_8041CCE
  08041CB6  F07A              LDRB    R0, [R6,#0xB]
  08041CB8  B17A              LDRB    R1, [R6,#0xA]
  08041CBA  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041CBE  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08041CC2  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041CC6  8078              LDRB    R0, [R0,#2]
  08041CC8  08B1              CBZ     R0, loc_8041CCE  ; XREF OUT: 0x08041CCE:loc_8041CCE
  08041CCA  0620              MOVS    R0, #6
  08041CCC  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041CCE:
  ; XREF IN: 0x08041CB4(Code_Near_Jump), 0x08041CC8(Code_Near_Jump)
  08041CCE  F07A              LDRB    R0, [R6,#0xB]
  08041CD0  B17A              LDRB    R1, [R6,#0xA]
  08041CD2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041CD6  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08041CDA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041CDE  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041CE2  8068              LDR     R0, [R0,#8]
  08041CE4  EEF71AFD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041CE8  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041CEA  F07A              LDRB    R0, [R6,#0xB]
  08041CEC  B17A              LDRB    R1, [R6,#0xA]
  08041CEE  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041CF2  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08041CF6  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041CFA  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041CFE  8068              LDR     R0, [R0,#8]
  08041D00  4FE0              B       loc_8041DA2  ; XREF OUT: 0x08041DA2:loc_8041DA2
loc_8041D02:
  ; XREF IN: 0x08041CAC(Code_Near_Jump)
  08041D02  BAF1020F          CMP.W   R10, #2
  08041D06  23D1              BNE     loc_8041D50  ; XREF OUT: 0x08041D50:loc_8041D50
  08041D08  DFF840AC          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804294C:off_804294C, 0x080559A4:unk_80559A4
  08041D0C  0728              CMP     R0, #7
  08041D0E  09D1              BNE     loc_8041D24  ; XREF OUT: 0x08041D24:loc_8041D24
  08041D10  F07A              LDRB    R0, [R6,#0xB]
  08041D12  B17A              LDRB    R1, [R6,#0xA]
  08041D14  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041D18  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041D1C  C079              LDRB    R0, [R0,#7]
  08041D1E  08B1              CBZ     R0, loc_8041D24  ; XREF OUT: 0x08041D24:loc_8041D24
  08041D20  0620              MOVS    R0, #6
  08041D22  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041D24:
  ; XREF IN: 0x08041D0E(Code_Near_Jump), 0x08041D1E(Code_Near_Jump)
  08041D24  F07A              LDRB    R0, [R6,#0xB]
  08041D26  B17A              LDRB    R1, [R6,#0xA]
  08041D28  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041D2C  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041D30  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041D34  0069              LDR     R0, [R0,#0x10]
  08041D36  EEF7F1FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041D3A  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041D3C  F07A              LDRB    R0, [R6,#0xB]
  08041D3E  B17A              LDRB    R1, [R6,#0xA]
  08041D40  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041D44  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041D48  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041D4C  0069              LDR     R0, [R0,#0x10]
  08041D4E  28E0              B       loc_8041DA2  ; XREF OUT: 0x08041DA2:loc_8041DA2
loc_8041D50:
  ; XREF IN: 0x08041D06(Code_Near_Jump)
  08041D50  DFF8FCAD          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08042B50:off_8042B50, 0x08065844:unk_8065844
  08041D54  0728              CMP     R0, #7
  08041D56  0BD1              BNE     loc_8041D70  ; XREF OUT: 0x08041D70:loc_8041D70
  08041D58  F07A              LDRB    R0, [R6,#0xB]
  08041D5A  B17A              LDRB    R1, [R6,#0xA]
  08041D5C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041D60  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041D64  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041D68  4078              LDRB    R0, [R0,#1]
  08041D6A  08B1              CBZ     R0, loc_8041D70  ; XREF OUT: 0x08041D70:loc_8041D70
  08041D6C  0620              MOVS    R0, #6
  08041D6E  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041D70:
  ; XREF IN: 0x08041D56(Code_Near_Jump), 0x08041D6A(Code_Near_Jump)
  08041D70  F07A              LDRB    R0, [R6,#0xB]
  08041D72  B17A              LDRB    R1, [R6,#0xA]
  08041D74  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041D78  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041D7C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041D80  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08041D84  4068              LDR     R0, [R0,#4]
  08041D86  EEF7C9FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041D8A  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041D8C  F07A              LDRB    R0, [R6,#0xB]
  08041D8E  B17A              LDRB    R1, [R6,#0xA]
  08041D90  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041D94  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041D98  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041D9C  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08041DA0  4068              LDR     R0, [R0,#4]
loc_8041DA2:
  ; XREF IN: 0x08041D00(Code_Near_Jump), 0x08041D4E(Code_Near_Jump)
  08041DA2  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041DA4  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  08041DA8  0095              STR     R5, [SP,#0x38+var_38]
  08041DAA  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041DAC  3A46              MOV     R2, R7
  08041DAE  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08041DB2  0020              MOVS    R0, #0
  08041DB4  FCF79EFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08041DB8  99F80000          LDRB.W  R0, [R9]
  08041DBC  0090              STR     R0, [SP,#0x38+var_38]
  08041DBE  2B78              LDRB    R3, [R5]
  08041DC0  0022              MOVS    R2, #0
  08041DC2  3946              MOV     R1, R7
  08041DC4  2046              MOV     R0, R4
  08041DC6  F8F74AFC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08041DCA  9BF80000          LDRB.W  R0, [R11]
  08041DCE  401D              ADDS    R0, R0, #5
  08041DD0  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041DD2  9BF80100          LDRB.W  R0, [R11,#1]
  08041DD6  0F30              ADDS    R0, #0xF
  08041DD8  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041DDA  9C20              MOVS    R0, #0x9C
  08041DDC  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041DDE  0320              MOVS    R0, #3
  08041DE0  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041DE2  0220              MOVS    R0, #2
  08041DE4  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041DE6  0D21              MOVS    R1, #0xD
  08041DE8  1BE1              B       loc_8042022  ; XREF OUT: 0x08042022:loc_8042022
