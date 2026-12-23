; ============================================================================
; Function: sub_8004F70
; Address:  0x08004F70 - 0x08004FE4 (size=116 bytes, chunks=1)
; Callers (6):
;   <- 0x08036B18 (sub_8036142) [Code_Near_Call]
;   <- 0x08037072 (sub_8036142) [Code_Near_Call]
;   <- 0x0803727A (sub_8036142) [Code_Near_Call]
;   <- 0x0803CC44 (sub_803CA42) [Code_Near_Call]
;   <- 0x0805D0FE (sub_805CF54) [Code_Near_Call]
;   <- 0x0805D18E (sub_805CF54) [Code_Near_Call]
; Callees (3):
;   -> 0x080048F2 (sub_80048F2) [Code_Near_Call]
;   -> 0x080055A4 (sub_80055A4) [Code_Near_Call]
;   -> 0x080045D4 (sub_80045D4) [Code_Near_Call]
; ============================================================================

sub_8004F70:
  ; XREF IN: 0x08036B18(Code_Near_Call), 0x08037072(Code_Near_Call), 0x0803727A(Code_Near_Call), 0x0803CC44(Code_Near_Call), 0x0805D0FE(Code_Near_Call), 0x0805D18E(Code_Near_Call)
  08004F70  2DE9F043          PUSH.W  {R4-R9,LR}
  08004F74  87B0              SUB     SP, SP, #0x1C
  08004F76  0D46              MOV     R5, R1
  08004F78  1646              MOV     R6, R2
  08004F7A  1F46              MOV     R7, R3
  08004F7C  0E9C              LDR     R4, [SP,#0x38+arg_0]
  08004F7E  FFF7B8FC          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
  08004F82  8146              MOV     R9, R0
  08004F84  002F              CMP     R7, #0
  08004F86  14BF              ITE NE
  08004F88  4FF00208          MOVNE.W R8, #2
  08004F8C  4FF00108          MOVEQ.W R8, #1
  08004F90  04AB              ADD     R3, SP, #0x38+var_28
  08004F92  4A46              MOV     R2, R9
  08004F94  0B21              MOVS    R1, #0xB
  08004F96  05A8              ADD     R0, SP, #0x38+var_24
  08004F98  00F004FB          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004F9C  4FF6FF70          MOVW    R0, #0xFFFF
  08004FA0  8145              CMP     R9, R0
  08004FA2  1CBF              ITT NE
  08004FA4  0698              LDRNE   R0, [SP,#0x38+var_20]
  08004FA6  0028              CMPNE   R0, #0
  08004FA8  10D0              BEQ     loc_8004FCC  ; XREF OUT: 0x08004FCC:loc_8004FCC
  08004FAA  0020              MOVS    R0, #0
  08004FAC  002E              CMP     R6, #0
  08004FAE  44BF              ITT MI
  08004FB0  7042              NEGMI   R0, R6
  08004FB2  0026              MOVMI   R6, #0
  08004FB4  0394              STR     R4, [SP,#0x38+var_2C]
  08004FB6  0297              STR     R7, [SP,#0x38+var_30]
  08004FB8  C0B2              UXTB    R0, R0
  08004FBA  0190              STR     R0, [SP,#0x38+var_34]
  08004FBC  0020              MOVS    R0, #0
  08004FBE  0090              STR     R0, [SP,#0x38+var_38]
  08004FC0  0023              MOVS    R3, #0
  08004FC2  F2B2              UXTB    R2, R6
  08004FC4  2978              LDRB    R1, [R5]
  08004FC6  05A8              ADD     R0, SP, #0x38+var_24
  08004FC8  FFF704FB          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
loc_8004FCC:
  ; XREF IN: 0x08004FA8(Code_Near_Jump)
  08004FCC  2878              LDRB    R0, [R5]
  08004FCE  9DF81410          LDRB.W  R1, [SP,#0x38+var_24]
  08004FD2  9DF81020          LDRB.W  R2, [SP,#0x38+var_28]
  08004FD6  5118              ADDS    R1, R2, R1
  08004FD8  08FB0100          MLA.W   R0, R8, R1, R0
  08004FDC  2870              STRB    R0, [R5]
  08004FDE  07B0              ADD     SP, SP, #0x1C
  08004FE0  BDE8F083          POP.W   {R4-R9,PC}
