; ============================================================================
; Function: sub_802F270
; Address:  0x0802F270 - 0x0802F2E2 (size=114 bytes, chunks=1)
; Callers (1):
;   <- 0x08033F34 (sub_8033990) [Code_Near_Call]
; Callees (3):
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
;   -> 0x0802EAD4 (sub_802EAD4) [Code_Near_Call]
;   -> 0x0802E3E8 (sub_802E3E8) [Code_Near_Call]
; ============================================================================

sub_802F270:
  ; XREF IN: 0x08033F34(Code_Near_Call)
  0802F270  70B5              PUSH    {R4-R6,LR}
  0802F272  84B0              SUB     SP, SP, #0x10
  0802F274  0546              MOV     R5, R0
  0802F276  0C46              MOV     R4, R1
  0802F278  DFF86809          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0802FBE4:off_802FBE4, 0x20001044:unk_20001044
  0802F27C  90F83B10          LDRB.W  R1, [R0,#(byte_2000107F - 0x20001044)]  ; XREF OUT: 0x2000107F:byte_2000107F
  0802F280  4909              LSRS    R1, R1, #5
  0802F282  0429              CMP     R1, #4
  0802F284  0FD1              BNE     loc_802F2A6  ; XREF OUT: 0x0802F2A6:loc_802F2A6
  0802F286  A5F11001          SUB.W   R1, R5, #0x10
  0802F28A  8DF80810          STRB.W  R1, [SP,#0x20+var_18]
  0802F28E  0121              MOVS    R1, #1
  0802F290  0191              STR     R1, [SP,#0x20+var_1C]
  0802F292  64B2              SXTB    R4, R4
  0802F294  0094              STR     R4, [SP,#0x20+var_20]
  0802F296  02AB              ADD     R3, SP, #0x20+var_18
  0802F298  0522              MOVS    R2, #5
  0802F29A  00F13C01          ADD.W   R1, R0, #0x3C ; '<'
  0802F29E  0420              MOVS    R0, #4
  0802F2A0  D5F77EFC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0802F2A4  1BE0              B       loc_802F2DE  ; XREF OUT: 0x0802F2DE:loc_802F2DE
loc_802F2A6:
  ; XREF IN: 0x0802F284(Code_Near_Jump)
  0802F2A6  00F23B06          ADDW    R6, R0, #0x3B ; ';'
  0802F2AA  E21C              ADDS    R2, R4, #3
  0802F2AC  D2B2              UXTB    R2, R2
  0802F2AE  2946              MOV     R1, R5
  0802F2B0  7078              LDRB    R0, [R6,#(byte_20001080 - 0x2000107F)]  ; XREF OUT: 0x20001080:byte_20001080
  0802F2B2  FFF70FFC          BL      sub_802EAD4  ; XREF OUT: 0x0802EAD4:sub_802EAD4
  0802F2B6  05F10A00          ADD.W   R0, R5, #0xA
  0802F2BA  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0802F2BE  2246              MOV     R2, R4
  0802F2C0  9DF80810          LDRB.W  R1, [SP,#0x20+var_18]
  0802F2C4  B078              LDRB    R0, [R6,#(byte_20001081 - 0x2000107F)]  ; XREF OUT: 0x20001081:byte_20001081
  0802F2C6  FFF78FF8          BL      sub_802E3E8  ; XREF OUT: 0x0802E3E8:sub_802E3E8
  0802F2CA  05F11500          ADD.W   R0, R5, #0x15
  0802F2CE  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0802F2D2  2246              MOV     R2, R4
  0802F2D4  9DF80810          LDRB.W  R1, [SP,#0x20+var_18]
  0802F2D8  F078              LDRB    R0, [R6,#(byte_20001082 - 0x2000107F)]  ; XREF OUT: 0x20001082:byte_20001082
  0802F2DA  FFF785F8          BL      sub_802E3E8  ; XREF OUT: 0x0802E3E8:sub_802E3E8
loc_802F2DE:
  ; XREF IN: 0x0802F2A4(Code_Near_Jump)
  0802F2DE  04B0              ADD     SP, SP, #0x10
  0802F2E0  70BD              POP     {R4-R6,PC}
