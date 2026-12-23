; ============================================================================
; Function: sub_8044CA8
; Address:  0x08044CA8 - 0x08044D1A (size=114 bytes, chunks=1)
; Callers (5):
;   <- 0x0803C6C2 (sub_803C1F4) [Code_Near_Call]
;   <- 0x08043708 (sub_8043688) [Code_Near_Jump]
;   <- 0x0804375C (sub_8043710) [Code_Near_Jump]
;   <- 0x0804463A (sub_8044514) [Code_Near_Jump]
;   <- 0x08044CA2 (sub_8044C6A) [Code_Near_Jump]
; Callees (4):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
; ============================================================================

sub_8044CA8:
  ; XREF IN: 0x0803C6C2(Code_Near_Call)
  08044CA8  2DE9F043          PUSH.W  {R4-R9,LR}
  08044CAC  83B0              SUB     SP, SP, #0xC
  08044CAE  9846              MOV     R8, R3
  08044CB0  0A9D              LDR     R5, [SP,#0x28+arg_0]
  08044CB2  0B9E              LDR     R6, [SP,#0x28+arg_4]
  08044CB4  504F              LDR     R7, =byte_20001F78  ; XREF OUT: 0x08044DF8:off_8044DF8, 0x20001F78:byte_20001F78
  08044CB6  1078              LDRB    R0, [R2]
  08044CB8  401D              ADDS    R0, R0, #5
  08044CBA  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044CBC  5078              LDRB    R0, [R2,#1]
  08044CBE  0930              ADDS    R0, #9
  08044CC0  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044CC2  9C20              MOVS    R0, #0x9C
  08044CC4  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044CC6  0C20              MOVS    R0, #0xC
  08044CC8  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08044CCA  4C4C              LDR     R4, =byte_20001F04  ; XREF OUT: 0x08044DFC:off_8044DFC, 0x20001F04:byte_20001F04
  08044CCC  0022              MOVS    R2, #0
  08044CCE  2146              MOV     R1, R4
  08044CD0  0020              MOVS    R0, #0
  08044CD2  FBF7E8FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
loc_8044CD6:
  ; XREF IN: 0x08044CA2(Code_Near_Jump)
  08044CD6  0020              MOVS    R0, #0
  08044CD8  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044CDA  1920              MOVS    R0, #0x19
  08044CDC  4849              LDR     R1, =unk_20001044  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  08044CDE  00FB0819          MLA.W   R9, R0, R8, R1
  08044CE2  1421              MOVS    R1, #0x14
  08044CE4  09F13300          ADD.W   R0, R9, #0x33 ; '3'
  08044CE8  EBF71EF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044CEC  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044CEE  09F23300          ADDW    R0, R9, #0x33 ; '3'
  08044CF2  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
loc_8044CF4:
  ; XREF IN: 0x0804375C(Code_Near_Jump)
  08044CF4  0196              STR     R6, [SP,#0x28+var_24]
  08044CF6  0095              STR     R5, [SP,#0x28+var_28]
  08044CF8  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044CFA  2246              MOV     R2, R4
  08044CFC  4146              MOV     R1, R8
  08044CFE  0020              MOVS    R0, #0
  08044D00  F9F7F8FB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044D04  3078              LDRB    R0, [R6]
  08044D06  0090              STR     R0, [SP,#0x28+var_28]
  08044D08  2B78              LDRB    R3, [R5]
  08044D0A  0022              MOVS    R2, #0
  08044D0C  2146              MOV     R1, R4
  08044D0E  3846              MOV     R0, R7
loc_8044D10:
  ; XREF IN: 0x08043708(Code_Near_Jump)
  08044D10  F5F7A5FC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_8044D14:
  ; XREF IN: 0x0804463A(Code_Near_Jump)
  08044D14  03B0              ADD     SP, SP, #0xC
  08044D16  BDE8F083          POP.W   {R4-R9,PC}
