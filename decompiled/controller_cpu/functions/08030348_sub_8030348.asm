; ============================================================================
; Function: sub_8030348
; Address:  0x08030348 - 0x080303A6 (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0x0803A0C6 (sub_8039EB0) [Code_Near_Call]
; Callees (2):
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x080303B0 (sub_80303B0) [Code_Near_Call]
; ============================================================================

sub_8030348:
  ; XREF IN: 0x0803A0C6(Code_Near_Call)
  08030348  2DE9F047          PUSH.W  {R4-R10,LR}
  0803034C  82B0              SUB     SP, SP, #8
  0803034E  0446              MOV     R4, R0
  08030350  0D46              MOV     R5, R1
  08030352  00A8              ADD     R0, SP, #0x28+var_28
  08030354  0FF2B021          ADR.W   R1, dword_8030608  ; XREF OUT: 0x08030608:dword_8030608
  08030358  0A68              LDR     R2, [R1]  ; XREF OUT: 0x08030608:dword_8030608
  0803035A  0260              STR     R2, [R0,#0x28+var_28]
  0803035C  0023              MOVS    R3, #0
  0803035E  2A46              MOV     R2, R5
  08030360  2146              MOV     R1, R4
  08030362  0FF24400          ADR.W   R0, unk_80303A8  ; XREF OUT: 0x080303A8:unk_80303A8
  08030366  D4F716F9          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803036A  3234              ADDS    R4, #0x32 ; '2'
  0803036C  3335              ADDS    R5, #0x33 ; '3'
  0803036E  00AE              ADD     R6, SP, #0x28+var_28
  08030370  0327              MOVS    R7, #3
  08030372  DFF89082          LDR.W   R8, =unk_200010F3  ; XREF OUT: 0x08030604:off_8030604, 0x200010F3:unk_200010F3
loc_8030376:
  ; XREF IN: 0x080303A0(Code_Near_Jump)
  08030376  C146              MOV     R9, R8
  08030378  4FF0240A          MOV.W   R10, #0x24 ; '$'
loc_803037C:
  ; XREF IN: 0x0803039A(Code_Near_Jump)
  0803037C  99F81501          LDRB.W  R0, [R9,#0x115]
  08030380  3178              LDRB    R1, [R6]
  08030382  8842              CMP     R0, R1
  08030384  05D1              BNE     loc_8030392  ; XREF OUT: 0x08030392:loc_8030392
  08030386  09F21412          ADDW    R2, R9, #0x114
  0803038A  E9B2              UXTB    R1, R5
  0803038C  E0B2              UXTB    R0, R4
  0803038E  00F00FF8          BL      sub_80303B0  ; XREF OUT: 0x080303B0:sub_80303B0
loc_8030392:
  ; XREF IN: 0x08030384(Code_Near_Jump)
  08030392  A9F10509          SUB.W   R9, R9, #5
  08030396  BAF1010A          SUBS.W  R10, R10, #1
  0803039A  EFD1              BNE     loc_803037C  ; XREF OUT: 0x0803037C:loc_803037C
  0803039C  761C              ADDS    R6, R6, #1
  0803039E  7F1E              SUBS    R7, R7, #1
  080303A0  E9D1              BNE     loc_8030376  ; XREF OUT: 0x08030376:loc_8030376
  080303A2  BDE8F387          POP.W   {R0,R1,R4-R10,PC}
