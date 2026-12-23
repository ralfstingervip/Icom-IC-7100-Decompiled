; ============================================================================
; Function: sub_8044514
; Address:  0x08044514 - 0x0804463C (size=296 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C634 (sub_803C1F4) [Code_Near_Call]
; Callees (5):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A76A (sub_803A76A) [Code_Near_Call]
;   -> 0x08044D14 (sub_8044CA8) [Code_Near_Jump]
; ============================================================================

sub_8044514:
  ; XREF IN: 0x0803C634(Code_Near_Call)
  08044514  2DE9F043          PUSH.W  {R4-R9,LR}
  08044518  83B0              SUB     SP, SP, #0xC
  0804451A  0C46              MOV     R4, R1
  0804451C  0020              MOVS    R0, #0
  0804451E  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  08044522  DFF8D458          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08044DF8:off_8044DF8, 0x20001F78:byte_20001F78
  08044526  2078              LDRB    R0, [R4]
  08044528  401D              ADDS    R0, R0, #5
  0804452A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804452C  6078              LDRB    R0, [R4,#1]
  0804452E  801C              ADDS    R0, R0, #2
  08044530  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044532  1220              MOVS    R0, #0x12
  08044534  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044536  DFF8C468          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08044DFC:off_8044DFC, 0x20001F04:byte_20001F04
  0804453A  0720              MOVS    R0, #7
  0804453C  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804453E  0020              MOVS    R0, #0
  08044540  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044542  4E20              MOVS    R0, #0x4E ; 'N'
  08044544  DFF8B818          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  08044548  00FB0217          MLA.W   R7, R0, R2, R1
  0804454C  07F21218          ADDW    R8, R7, #0x112
  08044550  0321              MOVS    R1, #3
  08044552  4046              MOV     R0, R8
  08044554  EBF7E8FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044558  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804455A  C6F80480          STR.W   R8, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804455E  0022              MOVS    R2, #0
  08044560  3146              MOV     R1, R6
  08044562  2846              MOV     R0, R5
  08044564  F6F736F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08044568  2078              LDRB    R0, [R4]
  0804456A  1930              ADDS    R0, #0x19
  0804456C  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804456E  6078              LDRB    R0, [R4,#1]
  08044570  801C              ADDS    R0, R0, #2
  08044572  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044574  8A20              MOVS    R0, #0x8A
  08044576  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044578  0C20              MOVS    R0, #0xC
  0804457A  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  0804457C  0320              MOVS    R0, #3
  0804457E  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044580  07F21518          ADDW    R8, R7, #0x115
  08044584  1821              MOVS    R1, #0x18
  08044586  4046              MOV     R0, R8
  08044588  EBF7CEFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0804458C  0746              MOV     R7, R0
  0804458E  3772              STRB    R7, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044590  C6F80480          STR.W   R8, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044594  C146              MOV     R9, R8
  08044596  95F80080          LDRB.W  R8, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804459A  01A8              ADD     R0, SP, #0x28+var_24
  0804459C  0090              STR     R0, [SP,#0x28+var_28]
  0804459E  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080445A0  3A46              MOV     R2, R7
  080445A2  4946              MOV     R1, R9
  080445A4  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080445A6  EBF7EFFB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  080445AA  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  080445AE  8742              CMP     R7, R0
  080445B0  98BF              IT LS
  080445B2  3846              MOVLS   R0, R7
  080445B4  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  080445B8  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  080445BC  48B3              CBZ     R0, loc_8044612  ; XREF OUT: 0x08044612:loc_8044612
  080445BE  85F80080          STRB.W  R8, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080445C2  6878              LDRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080445C4  E978              LDRB    R1, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080445C6  491C              ADDS    R1, R1, #1
  080445C8  0818              ADDS    R0, R1, R0
  080445CA  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080445CC  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  080445D0  3F1A              SUBS    R7, R7, R0
  080445D2  01A8              ADD     R0, SP, #0x28+var_24
  080445D4  0090              STR     R0, [SP,#0x28+var_28]
  080445D6  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080445D8  327A              LDRB    R2, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080445DA  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  080445DE  00EB0901          ADD.W   R1, R0, R9
  080445E2  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080445E4  EBF7D0FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  080445E8  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  080445EC  FFB2              UXTB    R7, R7
  080445EE  8742              CMP     R7, R0
  080445F0  98BF              IT LS
  080445F2  3846              MOVLS   R0, R7
  080445F4  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  080445F8  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  080445FC  48B1              CBZ     R0, loc_8044612  ; XREF OUT: 0x08044612:loc_8044612
  080445FE  85F80080          STRB.W  R8, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044602  6878              LDRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044604  E978              LDRB    R1, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08044606  491C              ADDS    R1, R1, #1
  08044608  0818              ADDS    R0, R1, R0
  0804460A  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804460C  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  08044610  3F1A              SUBS    R7, R7, R0
loc_8044612:
  ; XREF IN: 0x080445BC(Code_Near_Jump), 0x080445FC(Code_Near_Jump)
  08044612  FFB2              UXTB    R7, R7
  08044614  8FB9              CBNZ    R7, loc_804463A  ; XREF OUT: 0x0804463A:loc_804463A
  08044616  2078              LDRB    R0, [R4]
  08044618  1930              ADDS    R0, #0x19
  0804461A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804461C  6078              LDRB    R0, [R4,#1]
  0804461E  801C              ADDS    R0, R0, #2
  08044620  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044622  8A20              MOVS    R0, #0x8A
  08044624  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044626  0C20              MOVS    R0, #0xC
  08044628  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  0804462A  0020              MOVS    R0, #0
  0804462C  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804462E  0123              MOVS    R3, #1
  08044630  0222              MOVS    R2, #2
  08044632  3146              MOV     R1, R6
  08044634  2846              MOV     R0, R5
  08044636  F6F798F8          BL      sub_803A76A  ; XREF OUT: 0x0803A76A:sub_803A76A
loc_804463A:
  ; XREF IN: 0x08044614(Code_Near_Jump)
  0804463A  6BE3              B       loc_8044D14  ; XREF OUT: 0x08044D14:loc_8044D14
