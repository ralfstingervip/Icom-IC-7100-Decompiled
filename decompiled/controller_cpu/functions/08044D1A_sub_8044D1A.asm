; ============================================================================
; Function: sub_8044D1A
; Address:  0x08044D1A - 0x08044DEA (size=208 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C6D8 (sub_803C1F4) [Code_Near_Call]
; Callees (7):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080438EE (sub_8043764) [Code_Near_Jump]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x080421CE (sub_80420DE) [Code_Near_Jump]
; ============================================================================

sub_8044D1A:
  ; XREF IN: 0x0803C6D8(Code_Near_Call)
  08044D1A  2DE9F04F          PUSH.W  {R4-R11,LR}
  08044D1E  83B0              SUB     SP, SP, #0xC
  08044D20  1446              MOV     R4, R2
  08044D22  9846              MOV     R8, R3
  08044D24  0C9E              LDR     R6, [SP,#0x30+arg_0]
  08044D26  DDF83490          LDR.W   R9, [SP,#0x30+arg_4]
  08044D2A  334D              LDR     R5, =byte_20001F78  ; XREF OUT: 0x08044DF8:off_8044DF8, 0x20001F78:byte_20001F78
  08044D2C  2078              LDRB    R0, [R4]
  08044D2E  401D              ADDS    R0, R0, #5
  08044D30  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044D32  6078              LDRB    R0, [R4,#1]
  08044D34  0930              ADDS    R0, #9
  08044D36  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044D38  9C20              MOVS    R0, #0x9C
  08044D3A  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044D3C  0C20              MOVS    R0, #0xC
  08044D3E  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08044D40  2E4F              LDR     R7, =byte_20001F04  ; XREF OUT: 0x08044DFC:off_8044DFC, 0x20001F04:byte_20001F04
  08044D42  0020              MOVS    R0, #0
  08044D44  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044D46  4E20              MOVS    R0, #0x4E ; 'N'
  08044D48  2D49              LDR     R1, =unk_20001044  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  08044D4A  00FB081A          MLA.W   R10, R0, R8, R1
  08044D4E  9AF81201          LDRB.W  R0, [R10,#0x112]
  08044D52  B8B9              CBNZ    R0, loc_8044D84  ; XREF OUT: 0x08044D84:loc_8044D84
  08044D54  0C20              MOVS    R0, #0xC
  08044D56  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044D58  0720              MOVS    R0, #7
  08044D5A  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044D5C  0AF2261B          ADDW    R11, R10, #0x126
  08044D60  0221              MOVS    R1, #2
  08044D62  5846              MOV     R0, R11
  08044D64  EAF7E0FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044D68  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044D6A  C7F804B0          STR.W   R11, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044D6E  0022              MOVS    R2, #0
  08044D70  3946              MOV     R1, R7
  08044D72  2846              MOV     R0, R5
  08044D74  F5F72EFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08044D78  2078              LDRB    R0, [R4]
  08044D7A  1330              ADDS    R0, #0x13
  08044D7C  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044D7E  8A20              MOVS    R0, #0x8A
  08044D80  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044D82  11E0              B       loc_8044DA8  ; XREF OUT: 0x08044DA8:loc_8044DA8
loc_8044D84:
  ; XREF IN: 0x08044D52(Code_Near_Jump)
  08044D84  0128              CMP     R0, #1
  08044D86  0DD1              BNE     loc_8044DA4  ; XREF OUT: 0x08044DA4:loc_8044DA4
  08044D88  0720              MOVS    R0, #7
  08044D8A  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044D8C  0AF21314          ADDW    R4, R10, #0x113
  08044D90  1321              MOVS    R1, #0x13
  08044D92  2046              MOV     R0, R4
  08044D94  EAF7C8FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044D98  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044D9A  7C60              STR     R4, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044D9C  0022              MOVS    R2, #0
  08044D9E  3946              MOV     R1, R7
  08044DA0  FEF7A5BD          B.W     loc_80438EE  ; XREF OUT: 0x080438EE:loc_80438EE
loc_8044DA4:
  ; XREF IN: 0x08044D86(Code_Near_Jump)
  08044DA4  0228              CMP     R0, #2
  08044DA6  1ED1              BNE     loc_8044DE6  ; XREF OUT: 0x08044DE6:loc_8044DE6
loc_8044DA8:
  ; XREF IN: 0x08044D82(Code_Near_Jump)
  08044DA8  0022              MOVS    R2, #0
  08044DAA  3946              MOV     R1, R7
  08044DAC  0020              MOVS    R0, #0
  08044DAE  FBF77AFB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044DB2  0AF21314          ADDW    R4, R10, #0x113
  08044DB6  1321              MOVS    R1, #0x13
  08044DB8  2046              MOV     R0, R4
  08044DBA  EAF7B5FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044DBE  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044DC0  7C60              STR     R4, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044DC2  CDF80490          STR.W   R9, [SP,#0x30+var_2C]
  08044DC6  0096              STR     R6, [SP,#0x30+var_30]
  08044DC8  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044DCA  3A46              MOV     R2, R7
  08044DCC  4146              MOV     R1, R8
  08044DCE  0020              MOVS    R0, #0
  08044DD0  F9F790FB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044DD4  99F80000          LDRB.W  R0, [R9]
  08044DD8  0090              STR     R0, [SP,#0x30+var_30]
  08044DDA  3378              LDRB    R3, [R6]
  08044DDC  0022              MOVS    R2, #0
  08044DDE  3946              MOV     R1, R7
  08044DE0  2846              MOV     R0, R5
  08044DE2  F5F73CFC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_8044DE6:
  ; XREF IN: 0x08044DA6(Code_Near_Jump)
  08044DE6  FDF7F2B9          B.W     loc_80421CE  ; XREF OUT: 0x080421CE:loc_80421CE
