; ============================================================================
; Function: sub_803A6F0
; Address:  0x0803A6F0 - 0x0803A74A (size=90 bytes, chunks=1)
; Callers (3):
;   <- 0x08038EAC (sub_8036142) [Code_Near_Call]
;   <- 0x0805FE4A (sub_805FAA0) [Code_Near_Call]
;   <- 0x08066EBE (sub_8066D40) [Code_Near_Call]
; Callees (1):
;   -> 0x08004FE4 (sub_8004FE4) [Code_Near_Call]
; ============================================================================

sub_803A6F0:
  ; XREF IN: 0x08038EAC(Code_Near_Call), 0x0805FE4A(Code_Near_Call), 0x08066EBE(Code_Near_Call)
  0803A6F0  70B5              PUSH    {R4-R6,LR}
  0803A6F2  8AB0              SUB     SP, SP, #0x28
  0803A6F4  0E9C              LDR     R4, [SP,#0x38+arg_0]
  0803A6F6  0F9D              LDR     R5, [SP,#0x38+arg_4]
  0803A6F8  0026              MOVS    R6, #0
  0803A6FA  8DF81060          STRB.W  R6, [SP,#0x38+var_28]
  0803A6FE  0028              CMP     R0, #0
  0803A700  18BF              IT NE
  0803A702  0029              CMPNE   R1, #0
  0803A704  1FD0              BEQ     loc_803A746  ; XREF OUT: 0x0803A746:loc_803A746
  0803A706  F2B1              CBZ     R2, loc_803A746  ; XREF OUT: 0x0803A746:loc_803A746
  0803A708  0678              LDRB    R6, [R0]
  0803A70A  8DF81060          STRB.W  R6, [SP,#0x38+var_28]
  0803A70E  4E68              LDR     R6, [R1,#4]
  0803A710  0796              STR     R6, [SP,#0x38+var_1C]
  0803A712  0E7A              LDRB    R6, [R1,#8]
  0803A714  8DF82160          STRB.W  R6, [SP,#0x38+var_17]
  0803A718  0978              LDRB    R1, [R1]
  0803A71A  8DF82010          STRB.W  R1, [SP,#0x38+var_18]
  0803A71E  5168              LDR     R1, [R2,#4]
  0803A720  0591              STR     R1, [SP,#0x38+var_24]
  0803A722  117A              LDRB    R1, [R2,#8]
  0803A724  8DF81910          STRB.W  R1, [SP,#0x38+var_1F]
  0803A728  1178              LDRB    R1, [R2]
  0803A72A  8DF81810          STRB.W  R1, [SP,#0x38+var_20]
  0803A72E  0393              STR     R3, [SP,#0x38+var_2C]
  0803A730  8178              LDRB    R1, [R0,#2]
  0803A732  0291              STR     R1, [SP,#0x38+var_30]
  0803A734  0195              STR     R5, [SP,#0x38+var_34]
  0803A736  0094              STR     R4, [SP,#0x38+var_38]
  0803A738  90F90130          LDRSB.W R3, [R0,#1]
  0803A73C  04AA              ADD     R2, SP, #0x38+var_28
  0803A73E  05A9              ADD     R1, SP, #0x38+var_24
  0803A740  07A8              ADD     R0, SP, #0x38+var_1C
  0803A742  CAF74FFC          BL      sub_8004FE4  ; XREF OUT: 0x08004FE4:sub_8004FE4
loc_803A746:
  ; XREF IN: 0x0803A704(Code_Near_Jump), 0x0803A706(Code_Near_Jump)
  0803A746  0AB0              ADD     SP, SP, #0x28 ; '('
  0803A748  70BD              POP     {R4-R6,PC}
