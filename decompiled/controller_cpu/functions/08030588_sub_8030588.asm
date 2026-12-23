; ============================================================================
; Function: sub_8030588
; Address:  0x08030588 - 0x080305F2 (size=106 bytes, chunks=1)
; Callers (1):
;   <- 0x080604FA (sub_80603D8) [Code_Near_Call]
; Callees (3):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08030664 (sub_8030664) [Code_Near_Call]
;   -> 0x080310E4 (sub_80310E4) [Code_Near_Call]
; ============================================================================

sub_8030588:
  ; XREF IN: 0x080604FA(Code_Near_Call)
  08030588  2DE9F84F          PUSH.W  {R3-R11,LR}
  0803058C  0446              MOV     R4, R0
  0803058E  8A46              MOV     R10, R1
  08030590  9046              MOV     R8, R2
  08030592  5646              MOV     R6, R10
  08030594  0127              MOVS    R7, #1
  08030596  44B3              CBZ     R4, loc_80305EA  ; XREF OUT: 0x080305EA:loc_80305EA
  08030598  FFF7C6FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803059C  30B3              CBZ     R0, loc_80305EC  ; XREF OUT: 0x080305EC:loc_80305EC
  0803059E  0025              MOVS    R5, #0
  080305A0  0FF25009          ADR.W   R9, unk_80305F4  ; XREF OUT: 0x080305F4:unk_80305F4
  080305A4  BAF1010F          CMP.W   R10, #1
  080305A8  1DDB              BLT     loc_80305E6  ; XREF OUT: 0x080305E6:loc_80305E6
loc_80305AA:
  ; XREF IN: 0x080305E4(Code_Near_Jump)
  080305AA  05EB040B          ADD.W   R11, R5, R4
  080305AE  5846              MOV     R0, R11
  080305B0  00F058F8          BL      sub_8030664  ; XREF OUT: 0x08030664:sub_8030664
  080305B4  0128              CMP     R0, #1
  080305B6  09D0              BEQ     loc_80305CC  ; XREF OUT: 0x080305CC:loc_80305CC
  080305B8  285D              LDRB    R0, [R5,R4]
  080305BA  2028              CMP     R0, #0x20 ; ' '
  080305BC  04D0              BEQ     loc_80305C8  ; XREF OUT: 0x080305C8:loc_80305C8
  080305BE  B8F1000F          CMP.W   R8, #0
  080305C2  0CD0              BEQ     loc_80305DE  ; XREF OUT: 0x080305DE:loc_80305DE
  080305C4  8045              CMP     R8, R0
  080305C6  0AD1              BNE     loc_80305DE  ; XREF OUT: 0x080305DE:loc_80305DE
loc_80305C8:
  ; XREF IN: 0x080305BC(Code_Near_Jump)
  080305C8  761E              SUBS    R6, R6, #1
  080305CA  08E0              B       loc_80305DE  ; XREF OUT: 0x080305DE:loc_80305DE
loc_80305CC:
  ; XREF IN: 0x080305B6(Code_Near_Jump)
  080305CC  0222              MOVS    R2, #2
  080305CE  4946              MOV     R1, R9
  080305D0  5846              MOV     R0, R11
  080305D2  00F087FD          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  080305D6  10B9              CBNZ    R0, loc_80305DE  ; XREF OUT: 0x080305DE:loc_80305DE
  080305D8  B61E              SUBS    R6, R6, #2
  080305DA  681C              ADDS    R0, R5, #1
  080305DC  C5B2              UXTB    R5, R0
loc_80305DE:
  ; XREF IN: 0x080305C2(Code_Near_Jump), 0x080305C6(Code_Near_Jump), 0x080305CA(Code_Near_Jump), 0x080305D6(Code_Near_Jump)
  080305DE  681C              ADDS    R0, R5, #1
  080305E0  C5B2              UXTB    R5, R0
  080305E2  5545              CMP     R5, R10
  080305E4  E1DB              BLT     loc_80305AA  ; XREF OUT: 0x080305AA:loc_80305AA
loc_80305E6:
  ; XREF IN: 0x080305A8(Code_Near_Jump)
  080305E6  F6B2              UXTB    R6, R6
  080305E8  06B1              CBZ     R6, loc_80305EC  ; XREF OUT: 0x080305EC:loc_80305EC
loc_80305EA:
  ; XREF IN: 0x08030596(Code_Near_Jump)
  080305EA  0027              MOVS    R7, #0
loc_80305EC:
  ; XREF IN: 0x0803059C(Code_Near_Jump), 0x080305E8(Code_Near_Jump)
  080305EC  3846              MOV     R0, R7
  080305EE  BDE8F28F          POP.W   {R1,R4-R11,PC}
