; ============================================================================
; Function: sub_8042430
; Address:  0x08042430 - 0x080425BE (size=398 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C4B0 (sub_803C1F4) [Code_Near_Call]
; Callees (5):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0804202A (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8042430:
  ; XREF IN: 0x0803C4B0(Code_Near_Call)
  08042430  2DE9F84F          PUSH.W  {R3-R11,LR}
  08042434  84B0              SUB     SP, SP, #0x10
  08042436  0646              MOV     R6, R0
  08042438  8A46              MOV     R10, R1
  0804243A  9346              MOV     R11, R2
  0804243C  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  08042440  0F9D              LDR     R5, [SP,#0x38+arg_4]
  08042442  DDF84090          LDR.W   R9, [SP,#0x38+arg_8]
  08042446  DFF8FC74          LDR.W   R7, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  0804244A  02AA              ADD     R2, SP, #0x38+var_30
  0804244C  0021              MOVS    R1, #0
  0804244E  3846              MOV     R0, R7
  08042450  FEF729F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042454  DFF8F044          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  08042458  9BF80000          LDRB.W  R0, [R11]
  0804245C  401D              ADDS    R0, R0, #5
  0804245E  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042460  9BF80100          LDRB.W  R0, [R11,#1]
  08042464  801C              ADDS    R0, R0, #2
  08042466  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042468  9C20              MOVS    R0, #0x9C
  0804246A  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804246C  0020              MOVS    R0, #0
  0804246E  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042470  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08042474  1921              MOVS    R1, #0x19
  08042476  01FB0066          MLA.W   R6, R1, R0, R6
  0804247A  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804247C  BAF1010F          CMP.W   R10, #1
  08042480  29D1              BNE     loc_80424D6  ; XREF OUT: 0x080424D6:loc_80424D6
  08042482  DFF8D0A6          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08042B54:off_8042B54, 0x0805B75C:unk_805B75C
  08042486  0728              CMP     R0, #7
  08042488  0BD1              BNE     loc_80424A2  ; XREF OUT: 0x080424A2:loc_80424A2
  0804248A  F07A              LDRB    R0, [R6,#0xB]
  0804248C  B17A              LDRB    R1, [R6,#0xA]
  0804248E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042492  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042496  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804249A  8078              LDRB    R0, [R0,#2]
  0804249C  08B1              CBZ     R0, loc_80424A2  ; XREF OUT: 0x080424A2:loc_80424A2
  0804249E  0620              MOVS    R0, #6
  080424A0  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80424A2:
  ; XREF IN: 0x08042488(Code_Near_Jump), 0x0804249C(Code_Near_Jump)
  080424A2  F07A              LDRB    R0, [R6,#0xB]
  080424A4  B17A              LDRB    R1, [R6,#0xA]
  080424A6  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080424AA  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080424AE  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080424B2  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080424B6  8068              LDR     R0, [R0,#8]
  080424B8  EEF730F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080424BC  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080424BE  F07A              LDRB    R0, [R6,#0xB]
  080424C0  B17A              LDRB    R1, [R6,#0xA]
  080424C2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080424C6  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080424CA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080424CE  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080424D2  8068              LDR     R0, [R0,#8]
  080424D4  4FE0              B       loc_8042576  ; XREF OUT: 0x08042576:loc_8042576
loc_80424D6:
  ; XREF IN: 0x08042480(Code_Near_Jump)
  080424D6  BAF1020F          CMP.W   R10, #2
  080424DA  23D1              BNE     loc_8042524  ; XREF OUT: 0x08042524:loc_8042524
  080424DC  DFF86CA4          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804294C:off_804294C, 0x080559A4:unk_80559A4
  080424E0  0728              CMP     R0, #7
  080424E2  09D1              BNE     loc_80424F8  ; XREF OUT: 0x080424F8:loc_80424F8
  080424E4  F07A              LDRB    R0, [R6,#0xB]
  080424E6  B17A              LDRB    R1, [R6,#0xA]
  080424E8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080424EC  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080424F0  C079              LDRB    R0, [R0,#7]
  080424F2  08B1              CBZ     R0, loc_80424F8  ; XREF OUT: 0x080424F8:loc_80424F8
  080424F4  0620              MOVS    R0, #6
  080424F6  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80424F8:
  ; XREF IN: 0x080424E2(Code_Near_Jump), 0x080424F2(Code_Near_Jump)
  080424F8  F07A              LDRB    R0, [R6,#0xB]
  080424FA  B17A              LDRB    R1, [R6,#0xA]
  080424FC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042500  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042504  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042508  0069              LDR     R0, [R0,#0x10]
  0804250A  EEF707F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804250E  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042510  F07A              LDRB    R0, [R6,#0xB]
  08042512  B17A              LDRB    R1, [R6,#0xA]
  08042514  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042518  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  0804251C  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042520  0069              LDR     R0, [R0,#0x10]
  08042522  28E0              B       loc_8042576  ; XREF OUT: 0x08042576:loc_8042576
loc_8042524:
  ; XREF IN: 0x080424DA(Code_Near_Jump)
  08042524  DFF828A6          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08042B50:off_8042B50, 0x08065844:unk_8065844
  08042528  0728              CMP     R0, #7
  0804252A  0BD1              BNE     loc_8042544  ; XREF OUT: 0x08042544:loc_8042544
  0804252C  F07A              LDRB    R0, [R6,#0xB]
  0804252E  B17A              LDRB    R1, [R6,#0xA]
  08042530  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042534  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042538  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804253C  4078              LDRB    R0, [R0,#1]
  0804253E  08B1              CBZ     R0, loc_8042544  ; XREF OUT: 0x08042544:loc_8042544
  08042540  0620              MOVS    R0, #6
  08042542  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042544:
  ; XREF IN: 0x0804252A(Code_Near_Jump), 0x0804253E(Code_Near_Jump)
  08042544  F07A              LDRB    R0, [R6,#0xB]
  08042546  B17A              LDRB    R1, [R6,#0xA]
  08042548  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804254C  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042550  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042554  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08042558  4068              LDR     R0, [R0,#4]
  0804255A  EEF7DFF8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804255E  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042560  F07A              LDRB    R0, [R6,#0xB]
  08042562  B17A              LDRB    R1, [R6,#0xA]
  08042564  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042568  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804256C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042570  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08042574  4068              LDR     R0, [R0,#4]
loc_8042576:
  ; XREF IN: 0x080424D4(Code_Near_Jump), 0x08042522(Code_Near_Jump)
  08042576  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042578  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  0804257C  0095              STR     R5, [SP,#0x38+var_38]
  0804257E  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042580  3A46              MOV     R2, R7
  08042582  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08042586  0020              MOVS    R0, #0
  08042588  FBF7B4FF          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0804258C  99F80000          LDRB.W  R0, [R9]
  08042590  0090              STR     R0, [SP,#0x38+var_38]
  08042592  2B78              LDRB    R3, [R5]
  08042594  0022              MOVS    R2, #0
  08042596  3946              MOV     R1, R7
  08042598  2046              MOV     R0, R4
  0804259A  F8F760F8          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0804259E  0320              MOVS    R0, #3
  080425A0  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  080425A2  9BF80000          LDRB.W  R0, [R11]
  080425A6  1130              ADDS    R0, #0x11
  080425A8  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080425AA  9BF80100          LDRB.W  R0, [R11,#1]
  080425AE  0F30              ADDS    R0, #0xF
  080425B0  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080425B2  9020              MOVS    R0, #0x90
  080425B4  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080425B6  0020              MOVS    R0, #0
  080425B8  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080425BA  0820              MOVS    R0, #8
  080425BC  35E5              B       loc_804202A  ; XREF OUT: 0x0804202A:loc_804202A
