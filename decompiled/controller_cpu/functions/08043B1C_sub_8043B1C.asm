; ============================================================================
; Function: sub_8043B1C
; Address:  0x08043B1C - 0x08043CB8 (size=412 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C610 (sub_803C1F4) [Code_Near_Call]
; Callees (10):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0802FBA8 (sub_802FBA8) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F358 (sub_802F358) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; Strings referenced (1):
;   0x08043CBC: '[  ]'
; ============================================================================

sub_8043B1C:
  ; XREF IN: 0x0803C610(Code_Near_Call)
  08043B1C  2DE9F44F          PUSH.W  {R2,R4-R11,LR}
  08043B20  84B0              SUB     SP, SP, #0x10
  08043B22  0C46              MOV     R4, R1
  08043B24  DDF83C90          LDR.W   R9, [SP,#0x38+arg_4]
  08043B28  DFF82458          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  08043B2C  2078              LDRB    R0, [R4]
  08043B2E  401D              ADDS    R0, R0, #5
  08043B30  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043B32  6078              LDRB    R0, [R4,#1]
  08043B34  801C              ADDS    R0, R0, #2
  08043B36  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043B38  0C20              MOVS    R0, #0xC
  08043B3A  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043B3C  DFF8D069          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  08043B40  0020              MOVS    R0, #0
  08043B42  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043B44  0C20              MOVS    R0, #0xC
  08043B46  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043B48  0720              MOVS    R0, #7
  08043B4A  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043B4C  0020              MOVS    R0, #0
  08043B4E  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043B50  9DF810A0          LDRB.W  R10, [SP,#0x38+var_28]
  08043B54  DFF860B1          LDR.W   R11, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  08043B58  4E20              MOVS    R0, #0x4E ; 'N'
  08043B5A  00FB0AB8          MLA.W   R8, R0, R10, R11
  08043B5E  08F21217          ADDW    R7, R8, #0x112
  08043B62  0221              MOVS    R1, #2
  08043B64  3846              MOV     R0, R7
  08043B66  ECF7DFF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043B6A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043B6C  7760              STR     R7, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043B6E  0022              MOVS    R2, #0
  08043B70  3146              MOV     R1, R6
  08043B72  2846              MOV     R0, R5
  08043B74  F6F72EFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043B78  02AA              ADD     R2, SP, #0x38+var_30
  08043B7A  0021              MOVS    R1, #0
  08043B7C  3046              MOV     R0, R6
  08043B7E  FCF792FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08043B82  08F21418          ADDW    R8, R8, #0x114
  08043B86  4046              MOV     R0, R8
  08043B88  ECF70EF8          BL      sub_802FBA8  ; XREF OUT: 0x0802FBA8:sub_802FBA8
  08043B8C  0746              MOV     R7, R0
  08043B8E  2078              LDRB    R0, [R4]
  08043B90  1330              ADDS    R0, #0x13
  08043B92  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043B94  6078              LDRB    R0, [R4,#1]
  08043B96  801C              ADDS    R0, R0, #2
  08043B98  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043B9A  7220              MOVS    R0, #0x72 ; 'r'
  08043B9C  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043B9E  0C20              MOVS    R0, #0xC
  08043BA0  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043BA2  0020              MOVS    R0, #0
  08043BA4  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043BA6  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043BA8  0328              CMP     R0, #3
  08043BAA  04D1              BNE     loc_8043BB6  ; XREF OUT: 0x08043BB6:loc_8043BB6
  08043BAC  7868              LDR     R0, [R7,#4]
  08043BAE  ECF7B5FD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043BB2  7968              LDR     R1, [R7,#4]
  08043BB4  07E0              B       loc_8043BC6  ; XREF OUT: 0x08043BC6:loc_8043BC6
loc_8043BB6:
  ; XREF IN: 0x08043BAA(Code_Near_Jump)
  08043BB6  3878              LDRB    R0, [R7]
  08043BB8  08B1              CBZ     R0, loc_8043BBE  ; XREF OUT: 0x08043BBE:loc_8043BBE
  08043BBA  0620              MOVS    R0, #6
  08043BBC  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043BBE:
  ; XREF IN: 0x08043BB8(Code_Near_Jump)
  08043BBE  B868              LDR     R0, [R7,#8]
  08043BC0  ECF7ACFD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043BC4  B968              LDR     R1, [R7,#8]
loc_8043BC6:
  ; XREF IN: 0x08043BB4(Code_Near_Jump)
  08043BC6  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043BC8  7160              STR     R1, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043BCA  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  08043BCE  0E98              LDR     R0, [SP,#0x38+arg_0]
  08043BD0  0090              STR     R0, [SP,#0x38+var_38]
  08043BD2  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043BD4  3246              MOV     R2, R6
  08043BD6  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08043BDA  0020              MOVS    R0, #0
  08043BDC  FAF78AFC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08043BE0  99F80000          LDRB.W  R0, [R9]
  08043BE4  0090              STR     R0, [SP,#0x38+var_38]
  08043BE6  0E98              LDR     R0, [SP,#0x38+arg_0]
  08043BE8  0378              LDRB    R3, [R0]
  08043BEA  0022              MOVS    R2, #0
  08043BEC  3146              MOV     R1, R6
  08043BEE  2846              MOV     R0, R5
  08043BF0  F6F735FD          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08043BF4  2078              LDRB    R0, [R4]
  08043BF6  7030              ADDS    R0, #0x70 ; 'p'
  08043BF8  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043BFA  6078              LDRB    R0, [R4,#1]
  08043BFC  0F30              ADDS    R0, #0xF
  08043BFE  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043C00  1820              MOVS    R0, #0x18
  08043C02  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043C04  0C20              MOVS    R0, #0xC
  08043C06  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043C08  0720              MOVS    R0, #7
  08043C0A  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043C0C  0020              MOVS    R0, #0
  08043C0E  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043C10  0FF2A807          ADR.W   R7, asc_8043CBC; "[  ]"  ; XREF OUT: 0x08043CBC:asc_8043CBC
  08043C14  0521              MOVS    R1, #5
  08043C16  3846              MOV     R0, R7
  08043C18  ECF786F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043C1C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043C1E  7760              STR     R7, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043C20  0022              MOVS    R2, #0
  08043C22  3146              MOV     R1, R6
  08043C24  2846              MOV     R0, R5
  08043C26  F6F7D5FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043C2A  2078              LDRB    R0, [R4]
  08043C2C  7630              ADDS    R0, #0x76 ; 'v'
  08043C2E  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043C30  6078              LDRB    R0, [R4,#1]
  08043C32  1130              ADDS    R0, #0x11
  08043C34  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043C36  0C20              MOVS    R0, #0xC
  08043C38  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043C3A  0720              MOVS    R0, #7
  08043C3C  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043C3E  0120              MOVS    R0, #1
  08043C40  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043C42  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043C44  0221              MOVS    R1, #2
  08043C46  4046              MOV     R0, R8
  08043C48  ECF76EF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043C4C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043C4E  C6F80480          STR.W   R8, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043C52  0022              MOVS    R2, #0
  08043C54  3146              MOV     R1, R6
  08043C56  2846              MOV     R0, R5
  08043C58  F6F7BCFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043C5C  2078              LDRB    R0, [R4]
  08043C5E  7538              SUBS    R0, #0x75 ; 'u'
  08043C60  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043C62  6178              LDRB    R1, [R4,#1]
  08043C64  491D              ADDS    R1, R1, #5
  08043C66  6970              STRB    R1, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043C68  1522              MOVS    R2, #0x15
  08043C6A  AA70              STRB    R2, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043C6C  1322              MOVS    R2, #0x13
  08043C6E  EA70              STRB    R2, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043C70  0AF10102          ADD.W   R2, R10, #1
  08043C74  9BF89530          LDRB.W  R3, [R11,#(byte_200010D9 - 0x20001044)]  ; XREF OUT: 0x200010D9:byte_200010D9
  08043C78  9342              CMP     R3, R2
  08043C7A  1CBF              ITT NE
  08043C7C  9BF89430          LDRBNE.W R3, [R11,#(byte_200010D8 - 0x20001044)]  ; XREF OUT: 0x200010D8:byte_200010D8
  08043C80  9342              CMPNE   R3, R2
  08043C82  0BD1              BNE     loc_8043C9C  ; XREF OUT: 0x08043C9C:loc_8043C9C
  08043C84  0122              MOVS    R2, #1
  08043C86  0092              STR     R2, [SP,#0x38+var_38]
  08043C88  1323              MOVS    R3, #0x13
  08043C8A  1522              MOVS    R2, #0x15
  08043C8C  C9B2              UXTB    R1, R1
  08043C8E  C0B2              UXTB    R0, R0
  08043C90  EBF7AAFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08043C94  0120              MOVS    R0, #1
  08043C96  0090              STR     R0, [SP,#0x38+var_38]
  08043C98  0023              MOVS    R3, #0
  08043C9A  02E0              B       loc_8043CA2  ; XREF OUT: 0x08043CA2:loc_8043CA2
loc_8043C9C:
  ; XREF IN: 0x08043C82(Code_Near_Jump)
  08043C9C  0020              MOVS    R0, #0
  08043C9E  0090              STR     R0, [SP,#0x38+var_38]
  08043CA0  0023              MOVS    R3, #0
loc_8043CA2:
  ; XREF IN: 0x08043C9A(Code_Near_Jump)
  08043CA2  4246              MOV     R2, R8
  08043CA4  6078              LDRB    R0, [R4,#1]
  08043CA6  C11D              ADDS    R1, R0, #7
  08043CA8  C9B2              UXTB    R1, R1
  08043CAA  2078              LDRB    R0, [R4]
  08043CAC  7338              SUBS    R0, #0x73 ; 's'
  08043CAE  C0B2              UXTB    R0, R0
  08043CB0  EBF752FB          BL      sub_802F358  ; XREF OUT: 0x0802F358:sub_802F358
  08043CB4  FEF7D0B9          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
