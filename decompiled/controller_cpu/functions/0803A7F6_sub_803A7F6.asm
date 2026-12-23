; ============================================================================
; Function: sub_803A7F6
; Address:  0x0803A7F6 - 0x0803A884 (size=142 bytes, chunks=1)
; Callers (5):
;   <- 0x080414D0 (sub_8041338) [Code_Near_Call]
;   <- 0x08058758 (sub_80585AC) [Code_Near_Call]
;   <- 0x0805877E (sub_80585AC) [Code_Near_Call]
;   <- 0x08058C3A (sub_8058B68) [Code_Near_Call]
;   <- 0x0805F8DC (sub_805F8B0) [Code_Near_Call]
; Callees (2):
;   -> 0x0803A99A (sub_803A99A) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
; ============================================================================

sub_803A7F6:
  ; XREF IN: 0x080414D0(Code_Near_Call), 0x08058758(Code_Near_Call), 0x0805877E(Code_Near_Call), 0x08058C3A(Code_Near_Call), 0x0805F8DC(Code_Near_Call)
  0803A7F6  70B5              PUSH    {R4-R6,LR}
  0803A7F8  82B0              SUB     SP, SP, #8
  0803A7FA  0446              MOV     R4, R0
  0803A7FC  0E46              MOV     R6, R1
  0803A7FE  1546              MOV     R5, R2
  0803A800  002C              CMP     R4, #0
  0803A802  3ED0              BEQ     locret_803A882  ; XREF OUT: 0x0803A882:locret_803A882
  0803A804  00F0C9F8          BL      sub_803A99A  ; XREF OUT: 0x0803A99A:sub_803A99A
  0803A808  012E              CMP     R6, #1
  0803A80A  12D0              BEQ     loc_803A832  ; XREF OUT: 0x0803A832:loc_803A832
  0803A80C  2AD3              BCC     loc_803A864  ; XREF OUT: 0x0803A864:loc_803A864
  0803A80E  032E              CMP     R6, #3
  0803A810  01D0              BEQ     loc_803A816  ; XREF OUT: 0x0803A816:loc_803A816
  0803A812  1AD3              BCC     loc_803A84A  ; XREF OUT: 0x0803A84A:loc_803A84A
  0803A814  26E0              B       loc_803A864  ; XREF OUT: 0x0803A864:loc_803A864
loc_803A816:
  ; XREF IN: 0x0803A810(Code_Near_Jump)
  0803A816  E078              LDRB    R0, [R4,#3]
  0803A818  811E              SUBS    R1, R0, #2
  0803A81A  A942              CMP     R1, R5
  0803A81C  B8BF              IT LT
  0803A81E  851E              SUBLT   R5, R0, #2
  0803A820  0021              MOVS    R1, #0
  0803A822  0091              STR     R1, [SP,#0x18+var_18]
  0803A824  EBB2              UXTB    R3, R5
  0803A826  A278              LDRB    R2, [R4,#2]
  0803A828  6178              LDRB    R1, [R4,#1]
  0803A82A  091A              SUBS    R1, R1, R0
  0803A82C  C9B2              UXTB    R1, R1
  0803A82E  2078              LDRB    R0, [R4]
  0803A830  25E0              B       loc_803A87E  ; XREF OUT: 0x0803A87E:loc_803A87E
loc_803A832:
  ; XREF IN: 0x0803A80A(Code_Near_Jump)
  0803A832  E078              LDRB    R0, [R4,#3]
  0803A834  811E              SUBS    R1, R0, #2
  0803A836  A942              CMP     R1, R5
  0803A838  B8BF              IT LT
  0803A83A  851E              SUBLT   R5, R0, #2
  0803A83C  0020              MOVS    R0, #0
  0803A83E  0090              STR     R0, [SP,#0x18+var_18]
  0803A840  EBB2              UXTB    R3, R5
  0803A842  A278              LDRB    R2, [R4,#2]
  0803A844  6178              LDRB    R1, [R4,#1]
  0803A846  2078              LDRB    R0, [R4]
  0803A848  19E0              B       loc_803A87E  ; XREF OUT: 0x0803A87E:loc_803A87E
loc_803A84A:
  ; XREF IN: 0x0803A812(Code_Near_Jump)
  0803A84A  A078              LDRB    R0, [R4,#2]
  0803A84C  811E              SUBS    R1, R0, #2
  0803A84E  A942              CMP     R1, R5
  0803A850  B8BF              IT LT
  0803A852  851E              SUBLT   R5, R0, #2
  0803A854  0020              MOVS    R0, #0
  0803A856  0090              STR     R0, [SP,#0x18+var_18]
  0803A858  E378              LDRB    R3, [R4,#3]
  0803A85A  EAB2              UXTB    R2, R5
  0803A85C  6178              LDRB    R1, [R4,#1]
  0803A85E  2078              LDRB    R0, [R4]
  0803A860  401B              SUBS    R0, R0, R5
  0803A862  0BE0              B       loc_803A87C  ; XREF OUT: 0x0803A87C:loc_803A87C
loc_803A864:
  ; XREF IN: 0x0803A80C(Code_Near_Jump), 0x0803A814(Code_Near_Jump)
  0803A864  A078              LDRB    R0, [R4,#2]
  0803A866  811E              SUBS    R1, R0, #2
  0803A868  A942              CMP     R1, R5
  0803A86A  B8BF              IT LT
  0803A86C  851E              SUBLT   R5, R0, #2
  0803A86E  0020              MOVS    R0, #0
  0803A870  0090              STR     R0, [SP,#0x18+var_18]
  0803A872  E378              LDRB    R3, [R4,#3]
  0803A874  EAB2              UXTB    R2, R5
  0803A876  6178              LDRB    R1, [R4,#1]
  0803A878  2078              LDRB    R0, [R4]
  0803A87A  401C              ADDS    R0, R0, #1
loc_803A87C:
  ; XREF IN: 0x0803A862(Code_Near_Jump)
  0803A87C  C0B2              UXTB    R0, R0
loc_803A87E:
  ; XREF IN: 0x0803A830(Code_Near_Jump), 0x0803A848(Code_Near_Jump)
  0803A87E  F5F7B3F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
locret_803A882:
  ; XREF IN: 0x0803A802(Code_Near_Jump)
  0803A882  73BD              POP     {R0,R1,R4-R6,PC}
