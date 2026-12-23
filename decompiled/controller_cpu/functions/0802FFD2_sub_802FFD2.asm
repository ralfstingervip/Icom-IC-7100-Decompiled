; ============================================================================
; Function: sub_802FFD2
; Address:  0x0802FFD2 - 0x08030028 (size=86 bytes, chunks=1)
; Callers (3):
;   <- 0x0802EE20 (sub_802ED60) [Code_Near_Call]
;   <- 0x0802F332 (sub_802F2E2) [Code_Near_Call]
;   <- 0x0802FD26 (sub_802FCD8) [Code_Near_Jump]
; Callees (3):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD98 (sub_802FD98) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

sub_802FFD2:
  ; XREF IN: 0x0802EE20(Code_Near_Call), 0x0802F332(Code_Near_Call)
  0802FFD2  2DE9F043          PUSH.W  {R4-R9,LR}
  0802FFD6  83B0              SUB     SP, SP, #0xC
  0802FFD8  8046              MOV     R8, R0
  0802FFDA  8946              MOV     R9, R1
  0802FFDC  1146              MOV     R1, R2
  0802FFDE  1E46              MOV     R6, R3
  0802FFE0  9DF92870          LDRSB.W R7, [SP,#0x28+arg_0]
  0802FFE4  0B9C              LDR     R4, [SP,#0x28+arg_4]
  0802FFE6  4846              MOV     R0, R9
  0802FFE8  FFF79EFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0802FFEC  0546              MOV     R5, R0
  0802FFEE  C5B1              CBZ     R5, loc_8030022  ; XREF OUT: 0x08030022:loc_8030022
  0802FFF0  0020              MOVS    R0, #0
  0802FFF2  0190              STR     R0, [SP,#0x28+var_24]
  0802FFF4  0090              STR     R0, [SP,#0x28+var_28]
  0802FFF6  0023              MOVS    R3, #0
  0802FFF8  2A46              MOV     R2, R5
  0802FFFA  4946              MOV     R1, R9
  0802FFFC  4046              MOV     R0, R8
  0802FFFE  FFF7CBFE          BL      sub_802FD98  ; XREF OUT: 0x0802FD98:sub_802FD98
  08030002  C0B2              UXTB    R0, R0
  08030004  8642              CMP     R6, R0
  08030006  A6BF              ITTE GE
  08030008  301A              SUBGE   R0, R6, R0
  0803000A  401C              ADDGE   R0, R0, #1
  0803000C  0020              MOVLT   R0, #0
  0803000E  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  08030012  0194              STR     R4, [SP,#0x28+var_24]
  08030014  0097              STR     R7, [SP,#0x28+var_28]
  08030016  02AB              ADD     R3, SP, #0x28+var_20
  08030018  2A46              MOV     R2, R5
  0803001A  4946              MOV     R1, R9
  0803001C  4046              MOV     R0, R8
  0803001E  D4F7BFFD          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
loc_8030022:
  ; XREF IN: 0x0802FD26(Code_Near_Jump), 0x0802FFEE(Code_Near_Jump)
  08030022  03B0              ADD     SP, SP, #0xC
  08030024  BDE8F083          POP.W   {R4-R9,PC}
