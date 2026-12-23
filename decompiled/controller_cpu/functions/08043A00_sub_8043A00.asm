; ============================================================================
; Function: sub_8043A00
; Address:  0x08043A00 - 0x08043B0E (size=270 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C5F8 (sub_803C1F4) [Code_Near_Call]
; Callees (8):
;   -> 0x08040B4C (sub_8040B4C) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x080438F2 (sub_8043764) [Code_Near_Jump]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8043A00:
  ; XREF IN: 0x0803C5F8(Code_Near_Call)
  08043A00  2DE9FC4F          PUSH.W  {R2-R11,LR}
  08043A04  83B0              SUB     SP, SP, #0xC
  08043A06  0D46              MOV     R5, R1
  08043A08  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  08043A0C  DFF84079          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  08043A10  2878              LDRB    R0, [R5]
  08043A12  401D              ADDS    R0, R0, #5
  08043A14  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043A16  6878              LDRB    R0, [R5,#1]
  08043A18  801C              ADDS    R0, R0, #2
  08043A1A  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043A1C  9820              MOVS    R0, #0x98
  08043A1E  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043A20  DFF8EC6A          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  08043A24  0020              MOVS    R0, #0
  08043A26  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043A28  DFF8E84C          LDR.W   R4, =byte_20001EA0  ; XREF OUT: 0x08044714:off_8044714, 0x20001EA0:byte_20001EA0
  08043A2C  2022              MOVS    R2, #0x20 ; ' '
  08043A2E  1421              MOVS    R1, #0x14
  08043A30  2046              MOV     R0, R4
  08043A32  FDF78BF8          BL      sub_8040B4C  ; XREF OUT: 0x08040B4C:sub_8040B4C
  08043A36  2A20              MOVS    R0, #0x2A ; '*'
  08043A38  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001EA0:byte_20001EA0
  08043A3A  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  08043A3E  4E21              MOVS    R1, #0x4E ; 'N'
  08043A40  9D4A              LDR     R2, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  08043A42  01FB0029          MLA.W   R9, R1, R0, R2
  08043A46  09F2121A          ADDW    R10, R9, #0x112
  08043A4A  99F81201          LDRB.W  R0, [R9,#0x112]
  08043A4E  0128              CMP     R0, #1
  08043A50  0BD1              BNE     loc_8043A6A  ; XREF OUT: 0x08043A6A:loc_8043A6A
  08043A52  0320              MOVS    R0, #3
  08043A54  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043A56  09F2231B          ADDW    R11, R9, #0x123
  08043A5A  9AF81900          LDRB.W  R0, [R10,#0x19]
  08043A5E  0128              CMP     R0, #1
  08043A60  08BF              IT EQ
  08043A62  0822              MOVEQ   R2, #8
  08043A64  0DD0              BEQ     loc_8043A82  ; XREF OUT: 0x08043A82:loc_8043A82
  08043A66  0821              MOVS    R1, #8
  08043A68  16E0              B       loc_8043A98  ; XREF OUT: 0x08043A98:loc_8043A98
loc_8043A6A:
  ; XREF IN: 0x08043A50(Code_Near_Jump)
  08043A6A  0022              MOVS    R2, #0
  08043A6C  3146              MOV     R1, R6
  08043A6E  0020              MOVS    R0, #0
  08043A70  FCF719FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08043A74  09F2131B          ADDW    R11, R9, #0x113
  08043A78  9AF81900          LDRB.W  R0, [R10,#0x19]
  08043A7C  0128              CMP     R0, #1
  08043A7E  0AD1              BNE     loc_8043A96  ; XREF OUT: 0x08043A96:loc_8043A96
  08043A80  1022              MOVS    R2, #0x10
loc_8043A82:
  ; XREF IN: 0x08043A64(Code_Near_Jump)
  08043A82  5946              MOV     R1, R11
  08043A84  601C              ADDS    R0, R4, #1
  08043A86  ECF7FFFD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08043A8A  1421              MOVS    R1, #0x14
  08043A8C  2046              MOV     R0, R4
  08043A8E  ECF74BF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043A92  A346              MOV     R11, R4
  08043A94  03E0              B       loc_8043A9E  ; XREF OUT: 0x08043A9E:loc_8043A9E
loc_8043A96:
  ; XREF IN: 0x08043A7E(Code_Near_Jump)
  08043A96  1021              MOVS    R1, #0x10
loc_8043A98:
  ; XREF IN: 0x08043A68(Code_Near_Jump)
  08043A98  5846              MOV     R0, R11
  08043A9A  ECF745F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
loc_8043A9E:
  ; XREF IN: 0x08043A94(Code_Near_Jump)
  08043A9E  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043AA0  C6F804B0          STR.W   R11, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043AA4  CDF80480          STR.W   R8, [SP,#0x38+var_34]
  08043AA8  0498              LDR     R0, [SP,#0x38+var_28]
  08043AAA  0090              STR     R0, [SP,#0x38+var_38]
  08043AAC  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043AAE  3246              MOV     R2, R6
  08043AB0  9DF80C10          LDRB.W  R1, [SP,#0x38+var_2C]
  08043AB4  0020              MOVS    R0, #0
  08043AB6  FAF71DFD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08043ABA  98F80000          LDRB.W  R0, [R8]
  08043ABE  0090              STR     R0, [SP,#0x38+var_38]
  08043AC0  0498              LDR     R0, [SP,#0x38+var_28]
  08043AC2  0378              LDRB    R3, [R0]
  08043AC4  0022              MOVS    R2, #0
  08043AC6  3146              MOV     R1, R6
  08043AC8  3846              MOV     R0, R7
  08043ACA  F6F7C8FD          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08043ACE  99F81201          LDRB.W  R0, [R9,#0x112]
  08043AD2  0128              CMP     R0, #1
  08043AD4  19D0              BEQ     loc_8043B0A  ; XREF OUT: 0x08043B0A:loc_8043B0A
  08043AD6  2878              LDRB    R0, [R5]
  08043AD8  5130              ADDS    R0, #0x51 ; 'Q'
  08043ADA  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043ADC  6878              LDRB    R0, [R5,#1]
  08043ADE  1230              ADDS    R0, #0x12
  08043AE0  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043AE2  3020              MOVS    R0, #0x30 ; '0'
  08043AE4  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043AE6  0120              MOVS    R0, #1
  08043AE8  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043AEA  0020              MOVS    R0, #0
  08043AEC  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043AEE  09F2231B          ADDW    R11, R9, #0x123
  08043AF2  0821              MOVS    R1, #8
  08043AF4  5846              MOV     R0, R11
  08043AF6  ECF717F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043AFA  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043AFC  C6F804B0          STR.W   R11, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043B00  0022              MOVS    R2, #0
  08043B02  3146              MOV     R1, R6
  08043B04  3846              MOV     R0, R7
  08043B06  05B0              ADD     SP, SP, #0x14
  08043B08  F3E6              B       loc_80438F2  ; XREF OUT: 0x080438F2:loc_80438F2
loc_8043B0A:
  ; XREF IN: 0x08043AD4(Code_Near_Jump)
  08043B0A  FEF7A5BA          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
