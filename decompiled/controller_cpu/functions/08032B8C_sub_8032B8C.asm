; ============================================================================
; Function: sub_8032B8C
; Address:  0x08032B8C - 0x08032C9E (size=274 bytes, chunks=1)
; Callers (1):
;   <- 0x08032CD4 (App_USART3_IRQHandler) [Code_Near_Call]
; Callees (2):
;   -> 0x08001A38 (sub_8001A38) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
; ============================================================================

sub_8032B8C:
  ; XREF IN: 0x08032CD4(Code_Near_Call)
  08032B8C  38B5              PUSH    {R3-R5,LR}
  08032B8E  6E48              LDR     R0, =USART3_SR  ; XREF OUT: 0x08032D48:off_8032D48, 0x40004800:USART3_SR
  08032B90  CEF752FF          BL      sub_8001A38  ; XREF OUT: 0x08001A38:sub_8001A38
  08032B94  C0B2              UXTB    R0, R0
  08032B96  6B4C              LDR     R4, =byte_20001F26  ; XREF OUT: 0x08032D44:off_8032D44, 0x20001F26:byte_20001F26
  08032B98  FE28              CMP     R0, #0xFE
  08032B9A  07D1              BNE     loc_8032BAC  ; XREF OUT: 0x08032BAC:loc_8032BAC
  08032B9C  0120              MOVS    R0, #1
  08032B9E  A080              STRH    R0, [R4,#(word_20001F2A - 0x20001F26)]  ; XREF OUT: 0x20001F2A:word_20001F2A
  08032BA0  6749              LDR     R1, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  08032BA2  0878              LDRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032BA4  00F0FE00          AND.W   R0, R0, #0xFE
  08032BA8  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032BAA  31BD              POP     {R0,R4,R5,PC}
loc_8032BAC:
  ; XREF IN: 0x08032B9A(Code_Near_Jump)
  08032BAC  A288              LDRH    R2, [R4,#(word_20001F2A - 0x20001F26)]  ; XREF OUT: 0x20001F2A:word_20001F2A
  08032BAE  FD28              CMP     R0, #0xFD
  08032BB0  46D1              BNE     loc_8032C40  ; XREF OUT: 0x08032C40:loc_8032C40
  08032BB2  022A              CMP     R2, #2
  08032BB4  5DD3              BCC     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032BB6  6249              LDR     R1, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  08032BB8  0878              LDRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032BBA  C007              LSLS    R0, R0, #0x1F
  08032BBC  59D4              BMI     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032BBE  6A48              LDR     R0, =byte_20000C88  ; XREF OUT: 0x08032D68:off_8032D68, 0x20000C88:byte_20000C88
  08032BC0  0378              LDRB    R3, [R0]  ; XREF OUT: 0x20000C88:byte_20000C88
  08032BC2  F02B              CMP     R3, #0xF0
  08032BC4  10D0              BEQ     loc_8032BE8  ; XREF OUT: 0x08032BE8:loc_8032BE8
  08032BC6  F12B              CMP     R3, #0xF1
  08032BC8  09D0              BEQ     loc_8032BDE  ; XREF OUT: 0x08032BDE:loc_8032BDE
  08032BCA  F22B              CMP     R3, #0xF2
  08032BCC  51D0              BEQ     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032BCE  F82B              CMP     R3, #0xF8
  08032BD0  16D1              BNE     loc_8032C00  ; XREF OUT: 0x08032C00:loc_8032C00
  08032BD2  6648              LDR     R0, =byte_20001F8C  ; XREF OUT: 0x08032D6C:off_8032D6C, 0x20001F8C:byte_20001F8C
  08032BD4  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F8C:byte_20001F8C
  08032BD6  41F08001          ORR.W   R1, R1, #0x80
  08032BDA  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F8C:byte_20001F8C
  08032BDC  49E0              B       loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
loc_8032BDE:
  ; XREF IN: 0x08032BC8(Code_Near_Jump)
  08032BDE  0878              LDRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032BE0  00F0BF00          AND.W   R0, R0, #0xBF
  08032BE4  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032BE6  44E0              B       loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
loc_8032BE8:
  ; XREF IN: 0x08032BC4(Code_Near_Jump)
  08032BE8  0878              LDRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032BEA  0090              STR     R0, [SP,#0x10+var_10]
  08032BEC  00F0BF00          AND.W   R0, R0, #0xBF
  08032BF0  40F03000          ORR.W   R0, R0, #0x30 ; '0'
  08032BF4  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  08032BF8  00A8              ADD     R0, SP, #0x10+var_10
  08032BFA  0278              LDRB    R2, [R0,#0x10+var_10]
  08032BFC  0A70              STRB    R2, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032BFE  38E0              B       loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
loc_8032C00:
  ; XREF IN: 0x08032BD0(Code_Near_Jump)
  08032C00  4178              LDRB    R1, [R0,#(byte_20000C89 - 0x20000C88)]  ; XREF OUT: 0x20000C89:byte_20000C89
  08032C02  01EB0323          ADD.W   R3, R1, R3,LSL#8
  08032C06  9BB2              UXTH    R3, R3
  08032C08  4FF46E71          MOV.W   R1, #0x3B8
  08032C0C  8B42              CMP     R3, R1
  08032C0E  30D2              BCS     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032C10  D21E              SUBS    R2, R2, #3
  08032C12  92B2              UXTH    R2, R2
  08032C14  012A              CMP     R2, #1
  08032C16  2CDB              BLT     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032C18  D118              ADDS    R1, R2, R3
  08032C1A  491E              SUBS    R1, R1, #1
  08032C1C  4FF46E75          MOV.W   R5, #0x3B8
  08032C20  A942              CMP     R1, R5
  08032C22  26D2              BCS     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032C24  524D              LDR     R5, =byte_200017B4  ; XREF OUT: 0x08032D70:off_8032D70, 0x200017B4:byte_200017B4
  08032C26  811C              ADDS    R1, R0, #2
  08032C28  5819              ADDS    R0, R3, R5
  08032C2A  FDF72DFD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08032C2E  E879              LDRB    R0, [R5,#(byte_200017BB - 0x200017B4)]  ; XREF OUT: 0x200017BB:byte_200017BB
  08032C30  0228              CMP     R0, #2
  08032C32  1ED1              BNE     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032C34  4648              LDR     R0, =byte_20001FB0  ; XREF OUT: 0x08032D50:off_8032D50, 0x20001FB0:byte_20001FB0
  08032C36  0121              MOVS    R1, #1
  08032C38  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB0:byte_20001FB0
  08032C3A  4648              LDR     R0, =byte_20001FB1  ; XREF OUT: 0x08032D54:off_8032D54, 0x20001FB1:byte_20001FB1
  08032C3C  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB1:byte_20001FB1
  08032C3E  18E0              B       loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
loc_8032C40:
  ; XREF IN: 0x08032BB0(Code_Near_Jump)
  08032C40  FF28              CMP     R0, #0xFF
  08032C42  09D1              BNE     loc_8032C58  ; XREF OUT: 0x08032C58:loc_8032C58
  08032C44  52B3              CBZ     R2, locret_8032C9C  ; XREF OUT: 0x08032C9C:locret_8032C9C
  08032C46  3E49              LDR     R1, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  08032C48  0878              LDRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032C4A  C007              LSLS    R0, R0, #0x1F
  08032C4C  11D4              BMI     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032C4E  0878              LDRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032C50  40F00100          ORR.W   R0, R0, #1
  08032C54  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032C56  31BD              POP     {R0,R4,R5,PC}
loc_8032C58:
  ; XREF IN: 0x08032C42(Code_Near_Jump)
  08032C58  02B3              CBZ     R2, locret_8032C9C  ; XREF OUT: 0x08032C9C:locret_8032C9C
  08032C5A  40F2BB31          MOVW    R1, #0x3BB
  08032C5E  8A42              CMP     R2, R1
  08032C60  07D2              BCS     loc_8032C72  ; XREF OUT: 0x08032C72:loc_8032C72
  08032C62  3749              LDR     R1, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  08032C64  0B78              LDRB    R3, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032C66  DB07              LSLS    R3, R3, #0x1F
  08032C68  11D5              BPL     loc_8032C8E  ; XREF OUT: 0x08032C8E:loc_8032C8E
  08032C6A  A0F10D03          SUB.W   R3, R0, #0xD
  08032C6E  032B              CMP     R3, #3
  08032C70  02D3              BCC     loc_8032C78  ; XREF OUT: 0x08032C78:loc_8032C78
loc_8032C72:
  ; XREF IN: 0x08032BB4(Code_Near_Jump), 0x08032BBC(Code_Near_Jump), 0x08032BCC(Code_Near_Jump), 0x08032BDC(Code_Near_Jump), 0x08032BE6(Code_Near_Jump), 0x08032BFE(Code_Near_Jump), 0x08032C0E(Code_Near_Jump), 0x08032C16(Code_Near_Jump), ... (+5)
  08032C72  0020              MOVS    R0, #0
  08032C74  A080              STRH    R0, [R4,#(word_20001F2A - 0x20001F26)]  ; XREF OUT: 0x20001F2A:word_20001F2A
  08032C76  31BD              POP     {R0,R4,R5,PC}
loc_8032C78:
  ; XREF IN: 0x08032C70(Code_Near_Jump)
  08032C78  0B78              LDRB    R3, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032C7A  03F0FE03          AND.W   R3, R3, #0xFE
  08032C7E  0B70              STRB    R3, [R1]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032C80  511C              ADDS    R1, R2, #1
  08032C82  A180              STRH    R1, [R4,#(word_20001F2A - 0x20001F26)]  ; XREF OUT: 0x20001F2A:word_20001F2A
  08032C84  89B2              UXTH    R1, R1
  08032C86  384A              LDR     R2, =byte_20000C88  ; XREF OUT: 0x08032D68:off_8032D68, 0x20000C88:byte_20000C88
  08032C88  8918              ADDS    R1, R1, R2
  08032C8A  1038              SUBS    R0, #0x10
  08032C8C  04E0              B       loc_8032C98  ; XREF OUT: 0x08032C98:loc_8032C98
loc_8032C8E:
  ; XREF IN: 0x08032C68(Code_Near_Jump)
  08032C8E  511C              ADDS    R1, R2, #1
  08032C90  A180              STRH    R1, [R4,#(word_20001F2A - 0x20001F26)]  ; XREF OUT: 0x20001F2A:word_20001F2A
  08032C92  89B2              UXTH    R1, R1
  08032C94  344A              LDR     R2, =byte_20000C88  ; XREF OUT: 0x08032D68:off_8032D68, 0x20000C88:byte_20000C88
  08032C96  8918              ADDS    R1, R1, R2
loc_8032C98:
  ; XREF IN: 0x08032C8C(Code_Near_Jump)
  08032C98  01F8020C          STRB.W  R0, [R1,#-2]
locret_8032C9C:
  ; XREF IN: 0x08032C44(Code_Near_Jump), 0x08032C58(Code_Near_Jump)
  08032C9C  31BD              POP     {R0,R4,R5,PC}
