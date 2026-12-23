; ============================================================================
; Function: sub_803B280
; Address:  0x0803B280 - 0x0803B380 (size=256 bytes, chunks=1)
; Callers (4):
;   <- 0x08033B58 (sub_8033990) [Code_Near_Call]
;   <- 0x08034258 (sub_8034050) [Code_Near_Call]
;   <- 0x08037A92 (sub_8036142) [Code_Near_Call]
;   <- 0x08037C04 (sub_8036142) [Code_Near_Call]
; Callees (4):
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
; ============================================================================

sub_803B280:
  ; XREF IN: 0x08033B58(Code_Near_Call), 0x08034258(Code_Near_Call), 0x08037A92(Code_Near_Call), 0x08037C04(Code_Near_Call)
  0803B280  70B5              PUSH    {R4-R6,LR}
  0803B282  86B0              SUB     SP, SP, #0x18
  0803B284  0446              MOV     R4, R0
  0803B286  1546              MOV     R5, R2
  0803B288  1E46              MOV     R6, R3
  0803B28A  00A8              ADD     R0, SP, #0x28+var_28
  0803B28C  0022              MOVS    R2, #0
  0803B28E  0260              STR     R2, [R0,#0x28+var_28]
  0803B290  4868              LDR     R0, [R1,#4]
  0803B292  0078              LDRB    R0, [R0]
  0803B294  8DF80600          STRB.W  R0, [SP,#0x28+var_22]
  0803B298  4868              LDR     R0, [R1,#4]
  0803B29A  4078              LDRB    R0, [R0,#1]
  0803B29C  8DF80700          STRB.W  R0, [SP,#0x28+var_21]
  0803B2A0  4868              LDR     R0, [R1,#4]
  0803B2A2  8078              LDRB    R0, [R0,#2]
  0803B2A4  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  0803B2A8  4868              LDR     R0, [R1,#4]
  0803B2AA  C078              LDRB    R0, [R0,#3]
  0803B2AC  8DF80500          STRB.W  R0, [SP,#0x28+var_23]
  0803B2B0  0121              MOVS    R1, #1
  0803B2B2  0DF10600          ADD.W   R0, SP, #0x28+var_22
  0803B2B6  F4F7C6FE          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0803B2BA  0121              MOVS    R1, #1
  0803B2BC  0DF10700          ADD.W   R0, SP, #0x28+var_21
  0803B2C0  F4F7C1FE          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0803B2C4  2078              LDRB    R0, [R4]
  0803B2C6  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B2CA  6078              LDRB    R0, [R4,#1]
  0803B2CC  8DF80100          STRB.W  R0, [SP,#0x28+var_28+1]
  0803B2D0  0C20              MOVS    R0, #0xC
  0803B2D2  8DF80200          STRB.W  R0, [SP,#0x28+var_28+2]
  0803B2D6  0220              MOVS    R0, #2
  0803B2D8  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803B2DC  0221              MOVS    R1, #2
  0803B2DE  0DF10600          ADD.W   R0, SP, #0x28+var_22
  0803B2E2  F4F721FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803B2E6  8DF81000          STRB.W  R0, [SP,#0x28+var_18]
  0803B2EA  0DF10600          ADD.W   R0, SP, #0x28+var_22
  0803B2EE  0390              STR     R0, [SP,#0x28+var_1C]
  0803B2F0  0220              MOVS    R0, #2
  0803B2F2  8DF81100          STRB.W  R0, [SP,#0x28+var_17]
  0803B2F6  0020              MOVS    R0, #0
  0803B2F8  8DF81200          STRB.W  R0, [SP,#0x28+var_16]
  0803B2FC  3246              MOV     R2, R6
  0803B2FE  02A9              ADD     R1, SP, #0x28+var_20
  0803B300  00A8              ADD     R0, SP, #0x28+var_28
  0803B302  FFF767F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803B306  8DB1              CBZ     R5, loc_803B32C  ; XREF OUT: 0x0803B32C:loc_803B32C
  0803B308  2078              LDRB    R0, [R4]
  0803B30A  0C30              ADDS    R0, #0xC
  0803B30C  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B310  6078              LDRB    R0, [R4,#1]
  0803B312  8DF80100          STRB.W  R0, [SP,#0x28+var_28+1]
  0803B316  0320              MOVS    R0, #3
  0803B318  8DF80200          STRB.W  R0, [SP,#0x28+var_28+2]
  0803B31C  DFF8980E          LDR.W   R0, =unk_804AC94  ; XREF OUT: 0x0803C1B8:off_803C1B8, 0x0804AC94:unk_804AC94
  0803B320  0590              STR     R0, [SP,#0x28+var_14]
  0803B322  3246              MOV     R2, R6
  0803B324  05A9              ADD     R1, SP, #0x28+var_14
  0803B326  00A8              ADD     R0, SP, #0x28+var_28
  0803B328  FFF70FFA          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803B32C:
  ; XREF IN: 0x0803B306(Code_Near_Jump)
  0803B32C  0121              MOVS    R1, #1
  0803B32E  01A8              ADD     R0, SP, #0x28+var_24
  0803B330  F4F789FE          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0803B334  0121              MOVS    R1, #1
  0803B336  0DF10500          ADD.W   R0, SP, #0x28+var_23
  0803B33A  F4F784FE          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0803B33E  2078              LDRB    R0, [R4]
  0803B340  0F30              ADDS    R0, #0xF
  0803B342  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B346  6078              LDRB    R0, [R4,#1]
  0803B348  8DF80100          STRB.W  R0, [SP,#0x28+var_28+1]
  0803B34C  0C20              MOVS    R0, #0xC
  0803B34E  8DF80200          STRB.W  R0, [SP,#0x28+var_28+2]
  0803B352  0220              MOVS    R0, #2
  0803B354  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803B358  0221              MOVS    R1, #2
  0803B35A  01A8              ADD     R0, SP, #0x28+var_24
  0803B35C  F4F7E4FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803B360  8DF81000          STRB.W  R0, [SP,#0x28+var_18]
  0803B364  01A8              ADD     R0, SP, #0x28+var_24
  0803B366  0390              STR     R0, [SP,#0x28+var_1C]
  0803B368  0020              MOVS    R0, #0
  0803B36A  8DF81100          STRB.W  R0, [SP,#0x28+var_17]
  0803B36E  8DF81200          STRB.W  R0, [SP,#0x28+var_16]
  0803B372  3246              MOV     R2, R6
  0803B374  02A9              ADD     R1, SP, #0x28+var_20
  0803B376  00A8              ADD     R0, SP, #0x28+var_28
  0803B378  FFF72CF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803B37C  06B0              ADD     SP, SP, #0x18
  0803B37E  70BD              POP     {R4-R6,PC}
