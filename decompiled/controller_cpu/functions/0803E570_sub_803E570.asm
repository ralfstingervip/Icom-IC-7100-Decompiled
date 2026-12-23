; ============================================================================
; Function: sub_803E570
; Address:  0x0803E570 - 0x0803E606 (size=150 bytes, chunks=1)
; Callers (4):
;   <- 0x08038E94 (sub_8036142) [Code_Near_Call]
;   <- 0x0803DCB0 (sub_803DB9E) [Code_Near_Jump]
;   <- 0x0803E914 (sub_803E6F2) [Code_Near_Jump]
;   <- 0x0803EBEE (sub_803E930) [Code_Near_Jump]
; Callees (3):
;   -> 0x08005496 (sub_8005496) [Code_Near_Call]
;   -> 0x0804500C (sub_804500C) [Code_Near_Call]
;   -> 0x08045044 (sub_8045044) [Code_Near_Call]
; ============================================================================

sub_803E570:
  ; XREF IN: 0x08038E94(Code_Near_Call)
  0803E570  2DE9F043          PUSH.W  {R4-R9,LR}
  0803E574  87B0              SUB     SP, SP, #0x1C
  0803E576  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  0803E57A  0F9D              LDR     R5, [SP,#0x38+arg_4]
  0803E57C  109E              LDR     R6, [SP,#0x38+arg_8]
  0803E57E  5768              LDR     R7, [R2,#4]
  0803E580  0597              STR     R7, [SP,#0x38+var_24]
  0803E582  1778              LDRB    R7, [R2]
  0803E584  8DF81870          STRB.W  R7, [SP,#0x38+var_20]
  0803E588  127A              LDRB    R2, [R2,#8]
  0803E58A  8DF81920          STRB.W  R2, [SP,#0x38+var_1F]
  0803E58E  5A68              LDR     R2, [R3,#4]
  0803E590  0392              STR     R2, [SP,#0x38+var_2C]
  0803E592  1A78              LDRB    R2, [R3]
  0803E594  8DF81020          STRB.W  R2, [SP,#0x38+var_28]
  0803E598  1A7A              LDRB    R2, [R3,#8]
  0803E59A  8DF81120          STRB.W  R2, [SP,#0x38+var_27]
  0803E59E  0F18              ADDS    R7, R1, R0
  0803E5A0  DFF89028          LDR.W   R2, =byte_20001E64  ; XREF OUT: 0x0803EE34:off_803EE34, 0x20001E64:byte_20001E64
  0803E5A4  BA5C              LDRB    R2, [R7,R2]
  0803E5A6  0C18              ADDS    R4, R1, R0
  0803E5A8  DFF8880D          LDR.W   R0, =unk_20001E78  ; XREF OUT: 0x0803F334:off_803F334, 0x20001E78:unk_20001E78
  0803E5AC  395C              LDRB    R1, [R7,R0]
  0803E5AE  8A42              CMP     R2, R1
  0803E5B0  19D0              BEQ     loc_803E5E6  ; XREF OUT: 0x0803E5E6:loc_803E5E6
  0803E5B2  3A54              STRB    R2, [R7,R0]
  0803E5B4  DFF82C9E          LDR.W   R9, =unk_20001DDC  ; XREF OUT: 0x0803F3E4:off_803F3E4, 0x20001DDC:unk_20001DDC
  0803E5B8  FF20              MOVS    R0, #0xFF
  0803E5BA  09F81700          STRB.W  R0, [R9,R7,LSL#1]
  0803E5BE  09EB4700          ADD.W   R0, R9, R7,LSL#1
  0803E5C2  0021              MOVS    R1, #0
  0803E5C4  4170              STRB    R1, [R0,#1]
  0803E5C6  0296              STR     R6, [SP,#0x38+var_30]
  0803E5C8  0195              STR     R5, [SP,#0x38+var_34]
  0803E5CA  E4B2              UXTB    R4, R4
  0803E5CC  0094              STR     R4, [SP,#0x38+var_38]
  0803E5CE  0023              MOVS    R3, #0
  0803E5D0  4246              MOV     R2, R8
  0803E5D2  03A9              ADD     R1, SP, #0x38+var_2C
  0803E5D4  05A8              ADD     R0, SP, #0x38+var_24
  0803E5D6  C6F75EFF          BL      sub_8005496  ; XREF OUT: 0x08005496:sub_8005496
  0803E5DA  0222              MOVS    R2, #2
  0803E5DC  19F81710          LDRB.W  R1, [R9,R7,LSL#1]
  0803E5E0  2046              MOV     R0, R4
  0803E5E2  06F013FD          BL      sub_804500C  ; XREF OUT: 0x0804500C:sub_804500C
loc_803E5E6:
  ; XREF IN: 0x0803E5B0(Code_Near_Jump)
  0803E5E6  E0B2              UXTB    R0, R4
  0803E5E8  06F02CFD          BL      sub_8045044  ; XREF OUT: 0x08045044:sub_8045044
  0803E5EC  0296              STR     R6, [SP,#0x38+var_30]
  0803E5EE  0195              STR     R5, [SP,#0x38+var_34]
  0803E5F0  E1B2              UXTB    R1, R4
  0803E5F2  0091              STR     R1, [SP,#0x38+var_38]
  0803E5F4  0346              MOV     R3, R0
  0803E5F6  4246              MOV     R2, R8
  0803E5F8  03A9              ADD     R1, SP, #0x38+var_2C
  0803E5FA  05A8              ADD     R0, SP, #0x38+var_24
  0803E5FC  C6F74BFF          BL      sub_8005496  ; XREF OUT: 0x08005496:sub_8005496
loc_803E600:
  ; XREF IN: 0x0803DCB0(Code_Near_Jump), 0x0803E914(Code_Near_Jump), 0x0803EBEE(Code_Near_Jump)
  0803E600  07B0              ADD     SP, SP, #0x1C
  0803E602  BDE8F083          POP.W   {R4-R9,PC}
