; ============================================================================
; Function: sub_8064E9C
; Address:  0x08064E9C - 0x08064F6A (size=206 bytes, chunks=1)
; Callers (1):
;   <- 0x08064D54 (sub_8064C28) [Code_Near_Call]
; Callees (5):
;   -> 0x08001E5C (sub_8001E5C) [Code_Near_Call]
;   -> 0x08065312 (sub_8065312) [Code_Near_Call]
;   -> 0x080652EE (sub_80652EE) [Code_Near_Call]
;   -> 0x08001E2E (sub_8001E2E) [Code_Near_Call]
;   -> 0x0806533C (sub_806533C) [Code_Near_Call]
; ============================================================================

sub_8064E9C:
  ; XREF IN: 0x08064D54(Code_Near_Call)
  08064E9C  2DE9F041          PUSH.W  {R4-R8,LR}
  08064EA0  82B0              SUB     SP, SP, #8
  08064EA2  DFF87455          LDR.W   R5, =GPIOA_CRL  ; XREF OUT: 0x08065418:off_8065418, 0x40010800:GPIOA_CRL
  08064EA6  DFF85865          LDR.W   R6, =byte_20001F64  ; XREF OUT: 0x08065400:off_8065400, 0x20001F64:byte_20001F64
  08064EAA  DFF85C85          LDR.W   R8, =GPIOE_CRL  ; XREF OUT: 0x08065408:off_8065408, 0x40011800:GPIOE_CRL
  08064EAE  DFF85C75          LDR.W   R7, =byte_20001FBA  ; XREF OUT: 0x0806540C:off_806540C, 0x20001FBA:byte_20001FBA
  08064EB2  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064EB4  2D28              CMP     R0, #0x2D ; '-'
  08064EB6  56D2              BCS     locret_8064F66  ; XREF OUT: 0x08064F66:locret_8064F66
loc_8064EB8:
  ; XREF IN: 0x08064F64(Code_Near_Jump)
  08064EB8  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064EBA  0446              MOV     R4, R0
  08064EBC  2A38              SUBS    R0, #0x2A ; '*'
  08064EBE  03D0              BEQ     loc_8064EC8  ; XREF OUT: 0x08064EC8:loc_8064EC8
  08064EC0  0228              CMP     R0, #2
  08064EC2  08D0              BEQ     loc_8064ED6  ; XREF OUT: 0x08064ED6:loc_8064ED6
  08064EC4  07D3              BCC     loc_8064ED6  ; XREF OUT: 0x08064ED6:loc_8064ED6
  08064EC6  10E0              B       loc_8064EEA  ; XREF OUT: 0x08064EEA:loc_8064EEA
loc_8064EC8:
  ; XREF IN: 0x08064EBE(Code_Near_Jump)
  08064EC8  0022              MOVS    R2, #0
  08064ECA  0121              MOVS    R1, #1
  08064ECC  4046              MOV     R0, R8
  08064ECE  9CF7C5FF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064ED2  0122              MOVS    R2, #1
  08064ED4  05E0              B       loc_8064EE2  ; XREF OUT: 0x08064EE2:loc_8064EE2
loc_8064ED6:
  ; XREF IN: 0x08064EC2(Code_Near_Jump), 0x08064EC4(Code_Near_Jump)
  08064ED6  0122              MOVS    R2, #1
  08064ED8  0121              MOVS    R1, #1
  08064EDA  4046              MOV     R0, R8
  08064EDC  9CF7BEFF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064EE0  0022              MOVS    R2, #0
loc_8064EE2:
  ; XREF IN: 0x08064ED4(Code_Near_Jump)
  08064EE2  0221              MOVS    R1, #2
  08064EE4  4046              MOV     R0, R8
  08064EE6  9CF7B9FF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
loc_8064EEA:
  ; XREF IN: 0x08064EC6(Code_Near_Jump), 0x08064F5A(Code_Near_Jump)
  08064EEA  00F012FA          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08064EEE  00F0FEF9          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  08064EF2  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F64:byte_20001F64
  08064EF4  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08064EF8  0006              LSLS    R0, R0, #0x18
  08064EFA  23D5              BPL     loc_8064F44  ; XREF OUT: 0x08064F44:loc_8064F44
  08064EFC  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064EFE  2A38              SUBS    R0, #0x2A ; '*'
  08064F00  03D0              BEQ     loc_8064F0A  ; XREF OUT: 0x08064F0A:loc_8064F0A
  08064F02  0228              CMP     R0, #2
  08064F04  14D0              BEQ     loc_8064F30  ; XREF OUT: 0x08064F30:loc_8064F30
  08064F06  09D3              BCC     loc_8064F1C  ; XREF OUT: 0x08064F1C:loc_8064F1C
  08064F08  25E0              B       loc_8064F56  ; XREF OUT: 0x08064F56:loc_8064F56
loc_8064F0A:
  ; XREF IN: 0x08064F00(Code_Near_Jump)
  08064F0A  4FF48071          MOV.W   R1, #0x100
  08064F0E  2846              MOV     R0, R5
  08064F10  9CF78DFF          BL      sub_8001E2E  ; XREF OUT: 0x08001E2E:sub_8001E2E
  08064F14  F8B9              CBNZ    R0, loc_8064F56  ; XREF OUT: 0x08064F56:loc_8064F56
  08064F16  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064F18  401C              ADDS    R0, R0, #1
  08064F1A  1BE0              B       loc_8064F54  ; XREF OUT: 0x08064F54:loc_8064F54
loc_8064F1C:
  ; XREF IN: 0x08064F06(Code_Near_Jump)
  08064F1C  4FF48071          MOV.W   R1, #0x100
  08064F20  2846              MOV     R0, R5
  08064F22  9CF784FF          BL      sub_8001E2E  ; XREF OUT: 0x08001E2E:sub_8001E2E
  08064F26  0128              CMP     R0, #1
  08064F28  15D1              BNE     loc_8064F56  ; XREF OUT: 0x08064F56:loc_8064F56
  08064F2A  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064F2C  401C              ADDS    R0, R0, #1
  08064F2E  11E0              B       loc_8064F54  ; XREF OUT: 0x08064F54:loc_8064F54
loc_8064F30:
  ; XREF IN: 0x08064F04(Code_Near_Jump)
  08064F30  4FF48071          MOV.W   R1, #0x100
  08064F34  2846              MOV     R0, R5
  08064F36  9CF77AFF          BL      sub_8001E2E  ; XREF OUT: 0x08001E2E:sub_8001E2E
  08064F3A  0128              CMP     R0, #1
  08064F3C  0BD1              BNE     loc_8064F56  ; XREF OUT: 0x08064F56:loc_8064F56
  08064F3E  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064F40  401C              ADDS    R0, R0, #1
  08064F42  07E0              B       loc_8064F54  ; XREF OUT: 0x08064F54:loc_8064F54
loc_8064F44:
  ; XREF IN: 0x08064EFA(Code_Near_Jump)
  08064F44  9DF80000          LDRB.W  R0, [SP,#0x20+var_20]
  08064F48  4006              LSLS    R0, R0, #0x19
  08064F4A  04D5              BPL     loc_8064F56  ; XREF OUT: 0x08064F56:loc_8064F56
  08064F4C  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064F4E  2B28              CMP     R0, #0x2B ; '+'
  08064F50  01D3              BCC     loc_8064F56  ; XREF OUT: 0x08064F56:loc_8064F56
  08064F52  401E              SUBS    R0, R0, #1
loc_8064F54:
  ; XREF IN: 0x08064F1A(Code_Near_Jump), 0x08064F2E(Code_Near_Jump), 0x08064F42(Code_Near_Jump)
  08064F54  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
loc_8064F56:
  ; XREF IN: 0x08064F08(Code_Near_Jump), 0x08064F14(Code_Near_Jump), 0x08064F28(Code_Near_Jump), 0x08064F3C(Code_Near_Jump), 0x08064F4A(Code_Near_Jump), 0x08064F50(Code_Near_Jump)
  08064F56  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064F58  A042              CMP     R0, R4
  08064F5A  C6D0              BEQ     loc_8064EEA  ; XREF OUT: 0x08064EEA:loc_8064EEA
  08064F5C  00F0EEF9          BL      sub_806533C  ; XREF OUT: 0x0806533C:sub_806533C
  08064F60  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064F62  2D28              CMP     R0, #0x2D ; '-'
  08064F64  A8D3              BCC     loc_8064EB8  ; XREF OUT: 0x08064EB8:loc_8064EB8
locret_8064F66:
  ; XREF IN: 0x08064EB6(Code_Near_Jump)
  08064F66  BDE8F381          POP.W   {R0,R1,R4-R8,PC}
