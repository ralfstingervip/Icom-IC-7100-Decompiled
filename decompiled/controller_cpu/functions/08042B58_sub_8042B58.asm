; ============================================================================
; Function: sub_8042B58
; Address:  0x08042B58 - 0x08042D42 (size=490 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C528 (sub_803C1F4) [Code_Near_Call]
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803310C (sub_803310C) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8042B58:
  ; XREF IN: 0x0803C528(Code_Near_Call)
  08042B58  2DE9F84F          PUSH.W  {R3-R11,LR}
  08042B5C  84B0              SUB     SP, SP, #0x10
  08042B5E  0646              MOV     R6, R0
  08042B60  8A46              MOV     R10, R1
  08042B62  1546              MOV     R5, R2
  08042B64  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  08042B68  DDF83CB0          LDR.W   R11, [SP,#0x38+arg_4]
  08042B6C  DDF84090          LDR.W   R9, [SP,#0x38+arg_8]
  08042B70  DFF80C7B          LDR.W   R7, =byte_20001F04  ; XREF OUT: 0x08043680:off_8043680, 0x20001F04:byte_20001F04
  08042B74  02AA              ADD     R2, SP, #0x38+var_30
  08042B76  0021              MOVS    R1, #0
  08042B78  3846              MOV     R0, R7
  08042B7A  FDF794FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042B7E  DFF8044B          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08043684:off_8043684, 0x20001F78:byte_20001F78
  08042B82  2878              LDRB    R0, [R5]
  08042B84  401D              ADDS    R0, R0, #5
  08042B86  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042B88  6878              LDRB    R0, [R5,#1]
  08042B8A  801C              ADDS    R0, R0, #2
  08042B8C  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042B8E  9C20              MOVS    R0, #0x9C
  08042B90  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042B92  0020              MOVS    R0, #0
  08042B94  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042B96  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08042B9A  1921              MOVS    R1, #0x19
  08042B9C  01FB0066          MLA.W   R6, R1, R0, R6
  08042BA0  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042BA2  BAF1010F          CMP.W   R10, #1
  08042BA6  29D1              BNE     loc_8042BFC  ; XREF OUT: 0x08042BFC:loc_8042BFC
  08042BA8  DFF838AD          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x080438E4:off_80438E4, 0x0805B75C:unk_805B75C
  08042BAC  0728              CMP     R0, #7
  08042BAE  0BD1              BNE     loc_8042BC8  ; XREF OUT: 0x08042BC8:loc_8042BC8
  08042BB0  F07A              LDRB    R0, [R6,#0xB]
  08042BB2  B17A              LDRB    R1, [R6,#0xA]
  08042BB4  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042BB8  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042BBC  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042BC0  8078              LDRB    R0, [R0,#2]
  08042BC2  08B1              CBZ     R0, loc_8042BC8  ; XREF OUT: 0x08042BC8:loc_8042BC8
  08042BC4  0620              MOVS    R0, #6
  08042BC6  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042BC8:
  ; XREF IN: 0x08042BAE(Code_Near_Jump), 0x08042BC2(Code_Near_Jump)
  08042BC8  F07A              LDRB    R0, [R6,#0xB]
  08042BCA  B17A              LDRB    R1, [R6,#0xA]
  08042BCC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042BD0  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042BD4  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042BD8  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042BDC  8068              LDR     R0, [R0,#8]
  08042BDE  EDF79DFD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042BE2  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042BE4  F07A              LDRB    R0, [R6,#0xB]
  08042BE6  B17A              LDRB    R1, [R6,#0xA]
  08042BE8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042BEC  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042BF0  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042BF4  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042BF8  8068              LDR     R0, [R0,#8]
  08042BFA  4FE0              B       loc_8042C9C  ; XREF OUT: 0x08042C9C:loc_8042C9C
loc_8042BFC:
  ; XREF IN: 0x08042BA6(Code_Near_Jump)
  08042BFC  BAF1020F          CMP.W   R10, #2
  08042C00  23D1              BNE     loc_8042C4A  ; XREF OUT: 0x08042C4A:loc_8042C4A
  08042C02  DFF808AB          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804370C:off_804370C, 0x080559A4:unk_80559A4
  08042C06  0728              CMP     R0, #7
  08042C08  09D1              BNE     loc_8042C1E  ; XREF OUT: 0x08042C1E:loc_8042C1E
  08042C0A  F07A              LDRB    R0, [R6,#0xB]
  08042C0C  B17A              LDRB    R1, [R6,#0xA]
  08042C0E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042C12  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042C16  C079              LDRB    R0, [R0,#7]
  08042C18  08B1              CBZ     R0, loc_8042C1E  ; XREF OUT: 0x08042C1E:loc_8042C1E
  08042C1A  0620              MOVS    R0, #6
  08042C1C  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042C1E:
  ; XREF IN: 0x08042C08(Code_Near_Jump), 0x08042C18(Code_Near_Jump)
  08042C1E  F07A              LDRB    R0, [R6,#0xB]
  08042C20  B17A              LDRB    R1, [R6,#0xA]
  08042C22  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042C26  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042C2A  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042C2E  0069              LDR     R0, [R0,#0x10]
  08042C30  EDF774FD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042C34  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042C36  F07A              LDRB    R0, [R6,#0xB]
  08042C38  B17A              LDRB    R1, [R6,#0xA]
  08042C3A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042C3E  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042C42  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042C46  0069              LDR     R0, [R0,#0x10]
  08042C48  28E0              B       loc_8042C9C  ; XREF OUT: 0x08042C9C:loc_8042C9C
loc_8042C4A:
  ; XREF IN: 0x08042C00(Code_Near_Jump)
  08042C4A  DFF82CAD          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08043978:off_8043978, 0x08065844:unk_8065844
  08042C4E  0728              CMP     R0, #7
  08042C50  0BD1              BNE     loc_8042C6A  ; XREF OUT: 0x08042C6A:loc_8042C6A
  08042C52  F07A              LDRB    R0, [R6,#0xB]
  08042C54  B17A              LDRB    R1, [R6,#0xA]
  08042C56  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042C5A  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042C5E  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042C62  4078              LDRB    R0, [R0,#1]
  08042C64  08B1              CBZ     R0, loc_8042C6A  ; XREF OUT: 0x08042C6A:loc_8042C6A
  08042C66  0620              MOVS    R0, #6
  08042C68  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042C6A:
  ; XREF IN: 0x08042C50(Code_Near_Jump), 0x08042C64(Code_Near_Jump)
  08042C6A  F07A              LDRB    R0, [R6,#0xB]
  08042C6C  B17A              LDRB    R1, [R6,#0xA]
  08042C6E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042C72  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042C76  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042C7A  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08042C7E  4068              LDR     R0, [R0,#4]
  08042C80  EDF74CFD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042C84  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042C86  F07A              LDRB    R0, [R6,#0xB]
  08042C88  B17A              LDRB    R1, [R6,#0xA]
  08042C8A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042C8E  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042C92  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042C96  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08042C9A  4068              LDR     R0, [R0,#4]
loc_8042C9C:
  ; XREF IN: 0x08042BFA(Code_Near_Jump), 0x08042C48(Code_Near_Jump)
  08042C9C  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042C9E  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  08042CA2  CDF800B0          STR.W   R11, [SP,#0x38+var_38]
  08042CA6  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042CA8  3A46              MOV     R2, R7
  08042CAA  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08042CAE  0020              MOVS    R0, #0
  08042CB0  FBF720FC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08042CB4  99F80000          LDRB.W  R0, [R9]
  08042CB8  0090              STR     R0, [SP,#0x38+var_38]
  08042CBA  9BF80030          LDRB.W  R3, [R11]
  08042CBE  0022              MOVS    R2, #0
  08042CC0  3946              MOV     R1, R7
  08042CC2  2046              MOV     R0, R4
  08042CC4  F7F7CBFC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08042CC8  307B              LDRB    R0, [R6,#0xC]
  08042CCA  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  08042CCE  2878              LDRB    R0, [R5]
  08042CD0  1130              ADDS    R0, #0x11
  08042CD2  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042CD4  6878              LDRB    R0, [R5,#1]
  08042CD6  0F30              ADDS    R0, #0xF
  08042CD8  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042CDA  0620              MOVS    R0, #6
  08042CDC  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042CDE  0720              MOVS    R0, #7
  08042CE0  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042CE2  0020              MOVS    R0, #0
  08042CE4  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042CE6  0120              MOVS    R0, #1
  08042CE8  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042CEA  00A8              ADD     R0, SP, #0x38+var_38
  08042CEC  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042CEE  0022              MOVS    R2, #0
  08042CF0  3946              MOV     R1, R7
  08042CF2  2046              MOV     R0, R4
  08042CF4  F7F76EFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042CF8  DFF8148E          LDR.W   R8, =unk_20001F34  ; XREF OUT: 0x08043B10:off_8043B10, 0x20001F34:unk_20001F34
  08042CFC  0521              MOVS    R1, #5
  08042CFE  4046              MOV     R0, R8
  08042D00  F0F704FA          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  08042D04  4046              MOV     R0, R8
  08042D06  0521              MOVS    R1, #5
loc_8042D08:
  ; XREF IN: 0x08042D12(Code_Near_Jump)
  08042D08  727B              LDRB    R2, [R6,#0xD]
  08042D0A  00F8012B          STRB.W  R2, [R0],#1
  08042D0E  761C              ADDS    R6, R6, #1
  08042D10  491E              SUBS    R1, R1, #1
  08042D12  F9D1              BNE     loc_8042D08  ; XREF OUT: 0x08042D08:loc_8042D08
  08042D14  2878              LDRB    R0, [R5]
  08042D16  1730              ADDS    R0, #0x17
  08042D18  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042D1A  6878              LDRB    R0, [R5,#1]
  08042D1C  0F30              ADDS    R0, #0xF
  08042D1E  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042D20  2420              MOVS    R0, #0x24 ; '$'
  08042D22  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042D24  0320              MOVS    R0, #3
  08042D26  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042D28  0220              MOVS    R0, #2
  08042D2A  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042D2C  0520              MOVS    R0, #5
  08042D2E  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042D30  C7F80480          STR.W   R8, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042D34  0022              MOVS    R2, #0
  08042D36  3946              MOV     R1, R7
  08042D38  2046              MOV     R0, R4
  08042D3A  F7F74BFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042D3E  FFF78BB9          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
