; ============================================================================
; Function: sub_804229C
; Address:  0x0804229C - 0x08042430 (size=404 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C498 (sub_803C1F4) [Code_Near_Call]
; Callees (5):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0804202A (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_804229C:
  ; XREF IN: 0x0803C498(Code_Near_Call)
  0804229C  2DE9F84F          PUSH.W  {R3-R11,LR}
  080422A0  84B0              SUB     SP, SP, #0x10
  080422A2  0646              MOV     R6, R0
  080422A4  8A46              MOV     R10, R1
  080422A6  9346              MOV     R11, R2
  080422A8  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  080422AC  0F9D              LDR     R5, [SP,#0x38+arg_4]
  080422AE  DDF84090          LDR.W   R9, [SP,#0x38+arg_8]
  080422B2  DFF89076          LDR.W   R7, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  080422B6  02AA              ADD     R2, SP, #0x38+var_30
  080422B8  0021              MOVS    R1, #0
  080422BA  3846              MOV     R0, R7
  080422BC  FEF7F3F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080422C0  DFF88446          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  080422C4  9BF80000          LDRB.W  R0, [R11]
  080422C8  401D              ADDS    R0, R0, #5
  080422CA  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080422CC  9BF80100          LDRB.W  R0, [R11,#1]
  080422D0  801C              ADDS    R0, R0, #2
  080422D2  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080422D4  9C20              MOVS    R0, #0x9C
  080422D6  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080422D8  0020              MOVS    R0, #0
  080422DA  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080422DC  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  080422E0  1921              MOVS    R1, #0x19
  080422E2  01FB0066          MLA.W   R6, R1, R0, R6
  080422E6  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  080422E8  BAF1010F          CMP.W   R10, #1
  080422EC  29D1              BNE     loc_8042342  ; XREF OUT: 0x08042342:loc_8042342
  080422EE  DFF864A8          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08042B54:off_8042B54, 0x0805B75C:unk_805B75C
  080422F2  0728              CMP     R0, #7
  080422F4  0BD1              BNE     loc_804230E  ; XREF OUT: 0x0804230E:loc_804230E
  080422F6  F07A              LDRB    R0, [R6,#0xB]
  080422F8  B17A              LDRB    R1, [R6,#0xA]
  080422FA  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080422FE  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042302  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042306  8078              LDRB    R0, [R0,#2]
  08042308  08B1              CBZ     R0, loc_804230E  ; XREF OUT: 0x0804230E:loc_804230E
  0804230A  0620              MOVS    R0, #6
  0804230C  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_804230E:
  ; XREF IN: 0x080422F4(Code_Near_Jump), 0x08042308(Code_Near_Jump)
  0804230E  F07A              LDRB    R0, [R6,#0xB]
  08042310  B17A              LDRB    R1, [R6,#0xA]
  08042312  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042316  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804231A  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804231E  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042322  8068              LDR     R0, [R0,#8]
  08042324  EEF7FAF9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042328  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804232A  F07A              LDRB    R0, [R6,#0xB]
  0804232C  B17A              LDRB    R1, [R6,#0xA]
  0804232E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042332  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042336  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804233A  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0804233E  8068              LDR     R0, [R0,#8]
  08042340  4FE0              B       loc_80423E2  ; XREF OUT: 0x080423E2:loc_80423E2
loc_8042342:
  ; XREF IN: 0x080422EC(Code_Near_Jump)
  08042342  BAF1020F          CMP.W   R10, #2
  08042346  23D1              BNE     loc_8042390  ; XREF OUT: 0x08042390:loc_8042390
  08042348  DFF800A6          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804294C:off_804294C, 0x080559A4:unk_80559A4
  0804234C  0728              CMP     R0, #7
  0804234E  09D1              BNE     loc_8042364  ; XREF OUT: 0x08042364:loc_8042364
  08042350  F07A              LDRB    R0, [R6,#0xB]
  08042352  B17A              LDRB    R1, [R6,#0xA]
  08042354  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042358  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  0804235C  C079              LDRB    R0, [R0,#7]
  0804235E  08B1              CBZ     R0, loc_8042364  ; XREF OUT: 0x08042364:loc_8042364
  08042360  0620              MOVS    R0, #6
  08042362  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042364:
  ; XREF IN: 0x0804234E(Code_Near_Jump), 0x0804235E(Code_Near_Jump)
  08042364  F07A              LDRB    R0, [R6,#0xB]
  08042366  B17A              LDRB    R1, [R6,#0xA]
  08042368  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804236C  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042370  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042374  0069              LDR     R0, [R0,#0x10]
  08042376  EEF7D1F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804237A  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804237C  F07A              LDRB    R0, [R6,#0xB]
  0804237E  B17A              LDRB    R1, [R6,#0xA]
  08042380  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042384  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042388  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0804238C  0069              LDR     R0, [R0,#0x10]
  0804238E  28E0              B       loc_80423E2  ; XREF OUT: 0x080423E2:loc_80423E2
loc_8042390:
  ; XREF IN: 0x08042346(Code_Near_Jump)
  08042390  DFF8BCA7          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08042B50:off_8042B50, 0x08065844:unk_8065844
  08042394  0728              CMP     R0, #7
  08042396  0BD1              BNE     loc_80423B0  ; XREF OUT: 0x080423B0:loc_80423B0
  08042398  F07A              LDRB    R0, [R6,#0xB]
  0804239A  B17A              LDRB    R1, [R6,#0xA]
  0804239C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080423A0  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080423A4  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080423A8  4078              LDRB    R0, [R0,#1]
  080423AA  08B1              CBZ     R0, loc_80423B0  ; XREF OUT: 0x080423B0:loc_80423B0
  080423AC  0620              MOVS    R0, #6
  080423AE  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80423B0:
  ; XREF IN: 0x08042396(Code_Near_Jump), 0x080423AA(Code_Near_Jump)
  080423B0  F07A              LDRB    R0, [R6,#0xB]
  080423B2  B17A              LDRB    R1, [R6,#0xA]
  080423B4  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080423B8  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080423BC  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080423C0  00EB8800          ADD.W   R0, R0, R8,LSL#2
  080423C4  4068              LDR     R0, [R0,#4]
  080423C6  EEF7A9F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080423CA  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080423CC  F07A              LDRB    R0, [R6,#0xB]
  080423CE  B17A              LDRB    R1, [R6,#0xA]
  080423D0  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080423D4  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080423D8  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080423DC  00EB8800          ADD.W   R0, R0, R8,LSL#2
  080423E0  4068              LDR     R0, [R0,#4]
loc_80423E2:
  ; XREF IN: 0x08042340(Code_Near_Jump), 0x0804238E(Code_Near_Jump)
  080423E2  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080423E4  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  080423E8  0095              STR     R5, [SP,#0x38+var_38]
  080423EA  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080423EC  3A46              MOV     R2, R7
  080423EE  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  080423F2  0020              MOVS    R0, #0
  080423F4  FCF77EF8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080423F8  99F80000          LDRB.W  R0, [R9]
  080423FC  0090              STR     R0, [SP,#0x38+var_38]
  080423FE  2B78              LDRB    R3, [R5]
  08042400  0022              MOVS    R2, #0
  08042402  3946              MOV     R1, R7
  08042404  2046              MOV     R0, R4
  08042406  F8F72AF9          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0804240A  0022              MOVS    R2, #0
  0804240C  3946              MOV     R1, R7
  0804240E  0020              MOVS    R0, #0
  08042410  FEF749F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042414  9BF80000          LDRB.W  R0, [R11]
  08042418  1130              ADDS    R0, #0x11
  0804241A  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804241C  9BF80100          LDRB.W  R0, [R11,#1]
  08042420  0F30              ADDS    R0, #0xF
  08042422  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042424  9020              MOVS    R0, #0x90
  08042426  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042428  0020              MOVS    R0, #0
  0804242A  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804242C  1020              MOVS    R0, #0x10
  0804242E  FCE5              B       loc_804202A  ; XREF OUT: 0x0804202A:loc_804202A
