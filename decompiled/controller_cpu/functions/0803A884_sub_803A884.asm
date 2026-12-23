; ============================================================================
; Function: sub_803A884
; Address:  0x0803A884 - 0x0803A8E2 (size=94 bytes, chunks=1)
; Callers (3):
;   <- 0x0804025C (sub_8040234) [Code_Near_Call]
;   <- 0x080403E6 (sub_80403BE) [Code_Near_Call]
;   <- 0x08057CD2 (sub_8057A7A) [Code_Near_Call]
; Callees (3):
;   -> 0x0803A99A (sub_803A99A) [Code_Near_Call]
;   -> 0x0802EF6C (sub_802EF6C) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
; ============================================================================

sub_803A884:
  ; XREF IN: 0x0804025C(Code_Near_Call), 0x080403E6(Code_Near_Call), 0x08057CD2(Code_Near_Call)
  0803A884  7CB5              PUSH    {R2-R6,LR}
  0803A886  0446              MOV     R4, R0
  0803A888  0D46              MOV     R5, R1
  0803A88A  1646              MOV     R6, R2
  0803A88C  1CB9              CBNZ    R4, loc_803A896  ; XREF OUT: 0x0803A896:loc_803A896
  0803A88E  0220              MOVS    R0, #2
  0803A890  0078              LDRB    R0, [R0]
  0803A892  0528              CMP     R0, #5
  0803A894  24D3              BCC     locret_803A8E0  ; XREF OUT: 0x0803A8E0:locret_803A8E0
loc_803A896:
  ; XREF IN: 0x0803A88C(Code_Near_Jump)
  0803A896  012B              CMP     R3, #1
  0803A898  18BF              IT NE
  0803A89A  032B              CMPNE   R3, #3
  0803A89C  20D1              BNE     locret_803A8E0  ; XREF OUT: 0x0803A8E0:locret_803A8E0
  0803A89E  2046              MOV     R0, R4
  0803A8A0  00F07BF8          BL      sub_803A99A  ; XREF OUT: 0x0803A99A:sub_803A99A
  0803A8A4  022D              CMP     R5, #2
  0803A8A6  1BD3              BCC     locret_803A8E0  ; XREF OUT: 0x0803A8E0:locret_803A8E0
  0803A8A8  01A8              ADD     R0, SP, #0x18+var_14
  0803A8AA  0090              STR     R0, [SP,#0x18+var_18]
  0803A8AC  E078              LDRB    R0, [R4,#3]
  0803A8AE  031F              SUBS    R3, R0, #4
  0803A8B0  DBB2              UXTB    R3, R3
  0803A8B2  0122              MOVS    R2, #1
  0803A8B4  711E              SUBS    R1, R6, #1
  0803A8B6  89B2              UXTH    R1, R1
  0803A8B8  2846              MOV     R0, R5
  0803A8BA  F4F757FB          BL      sub_802EF6C  ; XREF OUT: 0x0802EF6C:sub_802EF6C
  0803A8BE  0121              MOVS    R1, #1
  0803A8C0  0091              STR     R1, [SP,#0x18+var_18]
  0803A8C2  0346              MOV     R3, R0
  0803A8C4  A078              LDRB    R0, [R4,#2]
  0803A8C6  021F              SUBS    R2, R0, #4
  0803A8C8  D2B2              UXTB    R2, R2
  0803A8CA  6078              LDRB    R0, [R4,#1]
  0803A8CC  9DF80410          LDRB.W  R1, [SP,#0x18+var_14]
  0803A8D0  0818              ADDS    R0, R1, R0
  0803A8D2  811C              ADDS    R1, R0, #2
  0803A8D4  C9B2              UXTB    R1, R1
  0803A8D6  2078              LDRB    R0, [R4]
  0803A8D8  801C              ADDS    R0, R0, #2
  0803A8DA  C0B2              UXTB    R0, R0
  0803A8DC  F5F784F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
locret_803A8E0:
  ; XREF IN: 0x0803A894(Code_Near_Jump), 0x0803A89C(Code_Near_Jump), 0x0803A8A6(Code_Near_Jump)
  0803A8E0  73BD              POP     {R0,R1,R4-R6,PC}
