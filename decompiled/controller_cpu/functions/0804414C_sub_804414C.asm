; ============================================================================
; Function: sub_804414C
; Address:  0x0804414C - 0x0804434A (size=510 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C3C0 (sub_803C1F4) [Code_Near_Call]
; Callees (5):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_804414C:
  ; XREF IN: 0x0803C3C0(Code_Near_Call)
  0804414C  2DE9F64F          PUSH.W  {R1,R2,R4-R11,LR}
  08044150  83B0              SUB     SP, SP, #0xC
  08044152  0446              MOV     R4, R0
  08044154  9846              MOV     R8, R3
  08044156  DDF83C90          LDR.W   R9, [SP,#0x38+arg_4]
  0804415A  0026              MOVS    R6, #0
  0804415C  DFF8B073          LDR.W   R7, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  08044160  02AA              ADD     R2, SP, #0x38+var_30
  08044162  0021              MOVS    R1, #0
  08044164  3846              MOV     R0, R7
  08044166  FCF79EF9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0804416A  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  0804416E  1921              MOVS    R1, #0x19
  08044170  01FB0044          MLA.W   R4, R1, R0, R4
  08044174  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044176  E17A              LDRB    R1, [R4,#0xB]
  08044178  A27A              LDRB    R2, [R4,#0xA]
  0804417A  02EB0121          ADD.W   R1, R2, R1,LSL#8
  0804417E  4FF48272          MOV.W   R2, #0x104
  08044182  89B2              UXTH    R1, R1
  08044184  9142              CMP     R1, R2
  08044186  04D3              BCC     loc_8044192  ; XREF OUT: 0x08044192:loc_8044192
  08044188  0728              CMP     R0, #7
  0804418A  10D1              BNE     loc_80441AE  ; XREF OUT: 0x080441AE:loc_80441AE
  0804418C  DFF8600C          LDR.W   R0, =unk_8057A04  ; XREF OUT: 0x08044DF0:off_8044DF0, 0x08057A04:unk_8057A04
  08044190  09E0              B       loc_80441A6  ; XREF OUT: 0x080441A6:loc_80441A6
loc_8044192:
  ; XREF IN: 0x08044186(Code_Near_Jump)
  08044192  0728              CMP     R0, #7
  08044194  0BD1              BNE     loc_80441AE  ; XREF OUT: 0x080441AE:loc_80441AE
  08044196  E07A              LDRB    R0, [R4,#0xB]
  08044198  A17A              LDRB    R1, [R4,#0xA]
  0804419A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804419E  DFF8541C          LDR.W   R1, =unk_80559A4  ; XREF OUT: 0x08044DF4:off_8044DF4, 0x080559A4:unk_80559A4
  080441A2  01EB4010          ADD.W   R0, R1, R0,LSL#5
loc_80441A6:
  ; XREF IN: 0x08044190(Code_Near_Jump)
  080441A6  C079              LDRB    R0, [R0,#7]
  080441A8  08B1              CBZ     R0, loc_80441AE  ; XREF OUT: 0x080441AE:loc_80441AE
  080441AA  0620              MOVS    R0, #6
  080441AC  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80441AE:
  ; XREF IN: 0x0804418A(Code_Near_Jump), 0x08044194(Code_Near_Jump), 0x080441A8(Code_Near_Jump)
  080441AE  684D              LDR     R5, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  080441B0  0398              LDR     R0, [SP,#0x38+var_2C]
  080441B2  0078              LDRB    R0, [R0]
  080441B4  401D              ADDS    R0, R0, #5
  080441B6  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080441B8  0398              LDR     R0, [SP,#0x38+var_2C]
  080441BA  4078              LDRB    R0, [R0,#1]
  080441BC  801C              ADDS    R0, R0, #2
  080441BE  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080441C0  9C20              MOVS    R0, #0x9C
  080441C2  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080441C4  EE70              STRB    R6, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080441C6  7E72              STRB    R6, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080441C8  A07A              LDRB    R0, [R4,#0xA]
  080441CA  E17A              LDRB    R1, [R4,#0xB]
  080441CC  DFF824AC          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x08044DF4:off_8044DF4, 0x080559A4:unk_80559A4
  080441D0  00EB0122          ADD.W   R2, R0, R1,LSL#8
  080441D4  4FF48273          MOV.W   R3, #0x104
  080441D8  92B2              UXTH    R2, R2
  080441DA  9A42              CMP     R2, R3
  080441DC  0AD3              BCC     loc_80441F4  ; XREF OUT: 0x080441F4:loc_80441F4
  080441DE  42F27000          MOVW    R0, #0x2070
  080441E2  0AEBC801          ADD.W   R1, R10, R8,LSL#3
  080441E6  50F801B0          LDR.W   R11, [R0,R1]
  080441EA  5846              MOV     R0, R11
  080441EC  ECF796FA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080441F0  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080441F2  13E0              B       loc_804421C  ; XREF OUT: 0x0804421C:loc_804421C
loc_80441F4:
  ; XREF IN: 0x080441DC(Code_Near_Jump)
  080441F4  00EB0120          ADD.W   R0, R0, R1,LSL#8
  080441F8  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080441FC  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08044200  0069              LDR     R0, [R0,#0x10]
  08044202  ECF78BFA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08044206  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044208  E07A              LDRB    R0, [R4,#0xB]
  0804420A  A17A              LDRB    R1, [R4,#0xA]
  0804420C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044210  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08044214  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08044218  D0F810B0          LDR.W   R11, [R0,#0x10]
loc_804421C:
  ; XREF IN: 0x080441F2(Code_Near_Jump)
  0804421C  C7F804B0          STR.W   R11, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044220  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  08044224  0E98              LDR     R0, [SP,#0x38+arg_0]
  08044226  0090              STR     R0, [SP,#0x38+var_38]
  08044228  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804422A  3A46              MOV     R2, R7
  0804422C  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08044230  0020              MOVS    R0, #0
  08044232  FAF75FF9          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044236  99F80000          LDRB.W  R0, [R9]
  0804423A  0090              STR     R0, [SP,#0x38+var_38]
  0804423C  0E98              LDR     R0, [SP,#0x38+arg_0]
  0804423E  0378              LDRB    R3, [R0]
  08044240  3246              MOV     R2, R6
  08044242  3946              MOV     R1, R7
  08044244  2846              MOV     R0, R5
  08044246  F6F70AFA          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0804424A  A17A              LDRB    R1, [R4,#0xA]
  0804424C  E27A              LDRB    R2, [R4,#0xB]
  0804424E  01EB0220          ADD.W   R0, R1, R2,LSL#8
  08044252  B8F1000F          CMP.W   R8, #0
  08044256  0DD0              BEQ     loc_8044274  ; XREF OUT: 0x08044274:loc_8044274
  08044258  4FF48273          MOV.W   R3, #0x104
  0804425C  80B2              UXTH    R0, R0
  0804425E  9842              CMP     R0, R3
  08044260  2EBF              ITEE CS
  08044262  42F26001          MOVWCS  R1, #0x2060
  08044266  01EB0221          ADDCC.W R1, R1, R2,LSL#8
  0804426A  4901              LSLCC   R1, R1, #5
  0804426C  11F80A10          LDRB.W  R1, [R1,R10]
  08044270  4E1C              ADDS    R6, R1, #1
  08044272  F6B2              UXTB    R6, R6
loc_8044274:
  ; XREF IN: 0x08044256(Code_Near_Jump)
  08044274  3978              LDRB    R1, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044276  4FF48272          MOV.W   R2, #0x104
  0804427A  80B2              UXTH    R0, R0
  0804427C  9042              CMP     R0, R2
  0804427E  05D3              BCC     loc_804428C  ; XREF OUT: 0x0804428C:loc_804428C
  08044280  0729              CMP     R1, #7
  08044282  0FD1              BNE     loc_80442A4  ; XREF OUT: 0x080442A4:loc_80442A4
  08044284  0AF50050          ADD.W   R0, R10, #0x2000
  08044288  6030              ADDS    R0, #0x60 ; '`'
  0804428A  07E0              B       loc_804429C  ; XREF OUT: 0x0804429C:loc_804429C
loc_804428C:
  ; XREF IN: 0x0804427E(Code_Near_Jump)
  0804428C  0729              CMP     R1, #7
  0804428E  09D1              BNE     loc_80442A4  ; XREF OUT: 0x080442A4:loc_80442A4
  08044290  E07A              LDRB    R0, [R4,#0xB]
  08044292  A17A              LDRB    R1, [R4,#0xA]
  08044294  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044298  0AEB4010          ADD.W   R0, R10, R0,LSL#5
loc_804429C:
  ; XREF IN: 0x0804428A(Code_Near_Jump)
  0804429C  007A              LDRB    R0, [R0,#8]
  0804429E  08B1              CBZ     R0, loc_80442A4  ; XREF OUT: 0x080442A4:loc_80442A4
  080442A0  0620              MOVS    R0, #6
  080442A2  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80442A4:
  ; XREF IN: 0x08044282(Code_Near_Jump), 0x0804428E(Code_Near_Jump), 0x0804429E(Code_Near_Jump)
  080442A4  207B              LDRB    R0, [R4,#0xC]
  080442A6  FF28              CMP     R0, #0xFF
  080442A8  4DD0              BEQ     loc_8044346  ; XREF OUT: 0x08044346:loc_8044346
  080442AA  0398              LDR     R0, [SP,#0x38+var_2C]
  080442AC  0078              LDRB    R0, [R0]
  080442AE  401D              ADDS    R0, R0, #5
  080442B0  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080442B2  0398              LDR     R0, [SP,#0x38+var_2C]
  080442B4  4078              LDRB    R0, [R0,#1]
  080442B6  1030              ADDS    R0, #0x10
  080442B8  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080442BA  9C20              MOVS    R0, #0x9C
  080442BC  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080442BE  0020              MOVS    R0, #0
  080442C0  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080442C2  0220              MOVS    R0, #2
  080442C4  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080442C6  207B              LDRB    R0, [R4,#0xC]
  080442C8  3018              ADDS    R0, R6, R0
  080442CA  A17A              LDRB    R1, [R4,#0xA]
  080442CC  E27A              LDRB    R2, [R4,#0xB]
  080442CE  01EB0223          ADD.W   R3, R1, R2,LSL#8
  080442D2  4FF48278          MOV.W   R8, #0x104
  080442D6  9BB2              UXTH    R3, R3
  080442D8  4345              CMP     R3, R8
  080442DA  09D3              BCC     loc_80442F0  ; XREF OUT: 0x080442F0:loc_80442F0
  080442DC  0AF50051          ADD.W   R1, R10, #0x2000
  080442E0  6031              ADDS    R1, #0x60 ; '`'
  080442E2  C969              LDR     R1, [R1,#(dword_8057A20 - 0x8057A04)]  ; XREF OUT: 0x08057A20:dword_8057A20
  080442E4  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  080442E8  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080442EA  207B              LDRB    R0, [R4,#0xC]
  080442EC  3018              ADDS    R0, R6, R0
  080442EE  10E0              B       loc_8044312  ; XREF OUT: 0x08044312:loc_8044312
loc_80442F0:
  ; XREF IN: 0x080442DA(Code_Near_Jump)
  080442F0  01EB0221          ADD.W   R1, R1, R2,LSL#8
  080442F4  0AEB4111          ADD.W   R1, R10, R1,LSL#5
  080442F8  C969              LDR     R1, [R1,#0x1C]
  080442FA  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  080442FE  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044300  207B              LDRB    R0, [R4,#0xC]
  08044302  3018              ADDS    R0, R6, R0
  08044304  E17A              LDRB    R1, [R4,#0xB]
  08044306  A27A              LDRB    R2, [R4,#0xA]
  08044308  02EB0121          ADD.W   R1, R2, R1,LSL#8
  0804430C  0AEB4111          ADD.W   R1, R10, R1,LSL#5
  08044310  C969              LDR     R1, [R1,#0x1C]
loc_8044312:
  ; XREF IN: 0x080442EE(Code_Near_Jump)
  08044312  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  08044316  ECF701FA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804431A  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804431C  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  08044320  0E98              LDR     R0, [SP,#0x38+arg_0]
  08044322  0090              STR     R0, [SP,#0x38+var_38]
  08044324  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044326  3A46              MOV     R2, R7
  08044328  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  0804432C  0420              MOVS    R0, #4
  0804432E  FAF7E1F8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044332  99F80000          LDRB.W  R0, [R9]
  08044336  0090              STR     R0, [SP,#0x38+var_38]
  08044338  0E98              LDR     R0, [SP,#0x38+arg_0]
  0804433A  0378              LDRB    R3, [R0]
  0804433C  0022              MOVS    R2, #0
  0804433E  3946              MOV     R1, R7
  08044340  2846              MOV     R0, R5
  08044342  F6F78CF9          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_8044346:
  ; XREF IN: 0x080442A8(Code_Near_Jump)
  08044346  FDF787BE          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
