; ============================================================================
; Function: sub_802F47E
; Address:  0x0802F47E - 0x0802F59E (size=288 bytes, chunks=1)
; Callers (1):
;   <- 0x0803686C (sub_8036142) [Code_Near_Call]
; Callees (3):
;   -> 0x080045D4 (sub_80045D4) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x08004D84 (sub_8004D84) [Code_Near_Call]
; ============================================================================

sub_802F47E:
  ; XREF IN: 0x0803686C(Code_Near_Call)
  0802F47E  2DE9F047          PUSH.W  {R4-R10,LR}
  0802F482  86B0              SUB     SP, SP, #0x18
  0802F484  0546              MOV     R5, R0
  0802F486  0E46              MOV     R6, R1
  0802F488  1746              MOV     R7, R2
  0802F48A  9846              MOV     R8, R3
  0802F48C  0E9C              LDR     R4, [SP,#0x38+arg_0]
  0802F48E  A5F10209          SUB.W   R9, R5, #2
  0802F492  8DF81390          STRB.W  R9, [SP,#0x38+var_25]
  0802F496  281D              ADDS    R0, R5, #4
  0802F498  8DF81200          STRB.W  R0, [SP,#0x38+var_26]
  0802F49C  0021              MOVS    R1, #0
  0802F49E  7878              LDRB    R0, [R7,#1]
  0802F4A0  2138              SUBS    R0, #0x21 ; '!'
  0802F4A2  5FFA80FA          UXTB.W  R10, R0
  0802F4A6  BAF1600F          CMP.W   R10, #0x60 ; '`'
  0802F4AA  47D2              BCS     loc_802F53C  ; XREF OUT: 0x0802F53C:loc_802F53C
  0802F4AC  0FF2F000          ADR.W   R0, unk_802F5A0  ; XREF OUT: 0x0802F5A0:unk_802F5A0
  0802F4B0  00EBCA00          ADD.W   R0, R0, R10,LSL#3
  0802F4B4  4268              LDR     R2, [R0,#4]
  0802F4B6  72B1              CBZ     R2, loc_802F4D6  ; XREF OUT: 0x0802F4D6:loc_802F4D6
  0802F4B8  3A78              LDRB    R2, [R7]
  0802F4BA  2F2A              CMP     R2, #0x2F ; '/'
  0802F4BC  0BD1              BNE     loc_802F4D6  ; XREF OUT: 0x0802F4D6:loc_802F4D6
  0802F4BE  0391              STR     R1, [SP,#0x38+var_2C]
  0802F4C0  0221              MOVS    R1, #2
  0802F4C2  0291              STR     R1, [SP,#0x38+var_30]
  0802F4C4  0021              MOVS    R1, #0
  0802F4C6  0191              STR     R1, [SP,#0x38+var_34]
  0802F4C8  0091              STR     R1, [SP,#0x38+var_38]
  0802F4CA  0023              MOVS    R3, #0
  0802F4CC  3246              MOV     R2, R6
  0802F4CE  2946              MOV     R1, R5
  0802F4D0  D5F780F8          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
  0802F4D4  0121              MOVS    R1, #1
loc_802F4D6:
  ; XREF IN: 0x0802F4B6(Code_Near_Jump), 0x0802F4BC(Code_Near_Jump)
  0802F4D6  0FF2C830          ADR.W   R0, unk_802F8A0  ; XREF OUT: 0x0802F8A0:unk_802F8A0
  0802F4DA  00EBCA00          ADD.W   R0, R0, R10,LSL#3
  0802F4DE  4268              LDR     R2, [R0,#4]
  0802F4E0  5AB3              CBZ     R2, loc_802F53A  ; XREF OUT: 0x0802F53A:loc_802F53A
  0802F4E2  3A78              LDRB    R2, [R7]
  0802F4E4  5C2A              CMP     R2, #0x5C ; '\'
  0802F4E6  06D0              BEQ     loc_802F4F6  ; XREF OUT: 0x0802F4F6:loc_802F4F6
  0802F4E8  A2F14103          SUB.W   R3, R2, #0x41 ; 'A'
  0802F4EC  1A2B              CMP     R3, #0x1A
  0802F4EE  24BF              ITT CS
  0802F4F0  303A              SUBCS   R2, #0x30 ; '0'
  0802F4F2  0A2A              CMPCS   R2, #0xA
  0802F4F4  21D2              BCS     loc_802F53A  ; XREF OUT: 0x0802F53A:loc_802F53A
loc_802F4F6:
  ; XREF IN: 0x0802F4E6(Code_Near_Jump)
  0802F4F6  0021              MOVS    R1, #0
  0802F4F8  0391              STR     R1, [SP,#0x38+var_2C]
  0802F4FA  0221              MOVS    R1, #2
  0802F4FC  0291              STR     R1, [SP,#0x38+var_30]
  0802F4FE  0021              MOVS    R1, #0
  0802F500  0191              STR     R1, [SP,#0x38+var_34]
  0802F502  0091              STR     R1, [SP,#0x38+var_38]
  0802F504  0023              MOVS    R3, #0
  0802F506  3246              MOV     R2, R6
  0802F508  2946              MOV     R1, R5
  0802F50A  D5F763F8          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
  0802F50E  3878              LDRB    R0, [R7]
  0802F510  5C28              CMP     R0, #0x5C ; '\'
  0802F512  41D0              BEQ     loc_802F598  ; XREF OUT: 0x0802F598:loc_802F598
  0802F514  1023              MOVS    R3, #0x10
  0802F516  0E22              MOVS    R2, #0xE
  0802F518  B11E              SUBS    R1, R6, #2
  0802F51A  C9B2              UXTB    R1, R1
  0802F51C  5FFA89F0          UXTB.W  R0, R9
  0802F520  00F09DFD          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0802F524  0020              MOVS    R0, #0
  0802F526  0190              STR     R0, [SP,#0x38+var_34]
  0802F528  B01E              SUBS    R0, R6, #2
  0802F52A  40B2              SXTB    R0, R0
  0802F52C  0090              STR     R0, [SP,#0x38+var_38]
  0802F52E  0DF11303          ADD.W   R3, SP, #0x38+var_25
  0802F532  0122              MOVS    R2, #1
  0802F534  3946              MOV     R1, R7
  0802F536  0120              MOVS    R0, #1
  0802F538  2CE0              B       loc_802F594  ; XREF OUT: 0x0802F594:loc_802F594
loc_802F53A:
  ; XREF IN: 0x0802F4E0(Code_Near_Jump), 0x0802F4F4(Code_Near_Jump)
  0802F53A  69BB              CBNZ    R1, loc_802F598  ; XREF OUT: 0x0802F598:loc_802F598
loc_802F53C:
  ; XREF IN: 0x0802F4AA(Code_Near_Jump)
  0802F53C  B8F1000F          CMP.W   R8, #0
  0802F540  2AD0              BEQ     loc_802F598  ; XREF OUT: 0x0802F598:loc_802F598
  0802F542  0394              STR     R4, [SP,#0x38+var_2C]
  0802F544  0220              MOVS    R0, #2
  0802F546  0290              STR     R0, [SP,#0x38+var_30]
  0802F548  0020              MOVS    R0, #0
  0802F54A  0190              STR     R0, [SP,#0x38+var_34]
  0802F54C  0090              STR     R0, [SP,#0x38+var_38]
  0802F54E  0023              MOVS    R3, #0
  0802F550  721C              ADDS    R2, R6, #1
  0802F552  D2B2              UXTB    R2, R2
  0802F554  691E              SUBS    R1, R5, #1
  0802F556  C9B2              UXTB    R1, R1
  0802F558  0FF24460          ADR.W   R0, unk_802FBA0  ; XREF OUT: 0x0802FBA0:unk_802FBA0
  0802F55C  D5F73AF8          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
  0802F560  3878              LDRB    R0, [R7]
  0802F562  A0F12101          SUB.W   R1, R0, #0x21 ; '!'
  0802F566  5E29              CMP     R1, #0x5E ; '^'
  0802F568  28BF              IT CS
  0802F56A  2020              MOVCS   R0, #0x20 ; ' '
  0802F56C  8DF81000          STRB.W  R0, [SP,#0x38+var_28]
  0802F570  7878              LDRB    R0, [R7,#1]
  0802F572  04A9              ADD     R1, SP, #0x38+var_28
  0802F574  A0F12102          SUB.W   R2, R0, #0x21 ; '!'
  0802F578  5E2A              CMP     R2, #0x5E ; '^'
  0802F57A  28BF              IT CS
  0802F57C  2020              MOVCS   R0, #0x20 ; ' '
  0802F57E  4870              STRB    R0, [R1,#1]
  0802F580  0020              MOVS    R0, #0
  0802F582  0190              STR     R0, [SP,#0x38+var_34]
  0802F584  06F10800          ADD.W   R0, R6, #8
  0802F588  40B2              SXTB    R0, R0
  0802F58A  0090              STR     R0, [SP,#0x38+var_38]
  0802F58C  0DF11203          ADD.W   R3, SP, #0x38+var_26
  0802F590  0222              MOVS    R2, #2
  0802F592  0120              MOVS    R0, #1
loc_802F594:
  ; XREF IN: 0x0802F538(Code_Near_Jump)
  0802F594  D5F7F6FB          BL      sub_8004D84  ; XREF OUT: 0x08004D84:sub_8004D84
loc_802F598:
  ; XREF IN: 0x0802F512(Code_Near_Jump), 0x0802F53A(Code_Near_Jump), 0x0802F540(Code_Near_Jump)
  0802F598  06B0              ADD     SP, SP, #0x18
  0802F59A  BDE8F087          POP.W   {R4-R10,PC}
