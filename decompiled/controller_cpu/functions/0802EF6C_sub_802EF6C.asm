; ============================================================================
; Function: sub_802EF6C
; Address:  0x0802EF6C - 0x0802EFF2 (size=134 bytes, chunks=1)
; Callers (1):
;   <- 0x0803A8BA (sub_803A884) [Code_Near_Call]
; Callees (1):
;   -> 0x08030754 (sub_8030754) [Code_Near_Call]
; ============================================================================

sub_802EF6C:
  ; XREF IN: 0x0803A8BA(Code_Near_Call)
  0802EF6C  F0B5              PUSH    {R4-R7,LR}
  0802EF6E  85B0              SUB     SP, SP, #0x14
  0802EF70  0C46              MOV     R4, R1
  0802EF72  0A9D              LDR     R5, [SP,#0x28+arg_0]
  0802EF74  90FBF2F6          SDIV.W  R6, R0, R2
  0802EF78  02FB1606          MLS.W   R6, R2, R6, R0
  0802EF7C  1EB1              CBZ     R6, loc_802EF86  ; XREF OUT: 0x0802EF86:loc_802EF86
  0802EF7E  1018              ADDS    R0, R2, R0
  0802EF80  90FBF2F0          SDIV.W  R0, R0, R2
  0802EF84  5043              MULS    R0, R2
loc_802EF86:
  ; XREF IN: 0x0802EF7C(Code_Near_Jump)
  0802EF86  80B2              UXTH    R0, R0
  0802EF88  4608              LSRS    R6, R0, #1
  0802EF8A  02FB0366          MLA.W   R6, R2, R3, R6
  0802EF8E  96FBF0F7          SDIV.W  R7, R6, R0
  0802EF92  FFB2              UXTB    R7, R7
  0802EF94  07B9              CBNZ    R7, loc_802EF98  ; XREF OUT: 0x0802EF98:loc_802EF98
  0802EF96  0127              MOVS    R7, #1
loc_802EF98:
  ; XREF IN: 0x0802EF94(Code_Near_Jump)
  0802EF98  3E46              MOV     R6, R7
  0802EF9A  082E              CMP     R6, #8
  0802EF9C  38BF              IT CC
  0802EF9E  0826              MOVCC   R6, #8
  0802EFA0  9442              CMP     R4, R2
  0802EFA2  38BF              IT CC
  0802EFA4  0020              MOVCC   R0, #0
  0802EFA6  20D3              BCC     loc_802EFEA  ; XREF OUT: 0x0802EFEA:loc_802EFEA
  0802EFA8  811A              SUBS    R1, R0, R2
  0802EFAA  8C42              CMP     R4, R1
  0802EFAC  A8BF              IT GE
  0802EFAE  981B              SUBGE   R0, R3, R6
  0802EFB0  1BDA              BGE     loc_802EFEA  ; XREF OUT: 0x0802EFEA:loc_802EFEA
  0802EFB2  ADF80C20          STRH.W  R2, [SP,#0x28+var_1C]
  0802EFB6  A0EB4200          SUB.W   R0, R0, R2,LSL#1
  0802EFBA  ADF80E00          STRH.W  R0, [SP,#0x28+var_1A]
  0802EFBE  7800              LSLS    R0, R7, #1
  0802EFC0  ADF80800          STRH.W  R0, [SP,#0x28+var_20]
  0802EFC4  981B              SUBS    R0, R3, R6
  0802EFC6  C01B              SUBS    R0, R0, R7
  0802EFC8  4000              LSLS    R0, R0, #1
  0802EFCA  ADF80A00          STRH.W  R0, [SP,#0x28+var_1E]
  0802EFCE  0120              MOVS    R0, #1
  0802EFD0  0190              STR     R0, [SP,#0x28+var_24]
  0802EFD2  0020              MOVS    R0, #0
  0802EFD4  0090              STR     R0, [SP,#0x28+var_28]
  0802EFD6  0223              MOVS    R3, #2
  0802EFD8  02AA              ADD     R2, SP, #0x28+var_20
  0802EFDA  03A9              ADD     R1, SP, #0x28+var_1C
  0802EFDC  2046              MOV     R0, R4
  0802EFDE  01F0B9FB          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  0802EFE2  C0B2              UXTB    R0, R0
  0802EFE4  401C              ADDS    R0, R0, #1
  0802EFE6  0004              LSLS    R0, R0, #0x10
  0802EFE8  400C              LSRS    R0, R0, #0x11
loc_802EFEA:
  ; XREF IN: 0x0802EFA6(Code_Near_Jump), 0x0802EFB0(Code_Near_Jump)
  0802EFEA  2870              STRB    R0, [R5]
  0802EFEC  3046              MOV     R0, R6
  0802EFEE  05B0              ADD     SP, SP, #0x14
  0802EFF0  F0BD              POP     {R4-R7,PC}
