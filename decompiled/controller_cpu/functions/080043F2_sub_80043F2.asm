; ============================================================================
; Function: sub_80043F2
; Address:  0x080043F2 - 0x08004596 (size=420 bytes, chunks=1)
; Callers (1):
;   <- 0x080045CE (sub_8004596) [Code_Near_Call]
; Callees (1):
;   -> 0x0803060C (sub_803060C) [Code_Near_Call]
; ============================================================================

sub_80043F2:
  ; XREF IN: 0x080045CE(Code_Near_Call)
  080043F2  2DE9FC47          PUSH.W  {R2-R10,LR}
  080043F6  86B0              SUB     SP, SP, #0x18
  080043F8  0546              MOV     R5, R0
  080043FA  9A46              MOV     R10, R3
  080043FC  2F78              LDRB    R7, [R5]
  080043FE  4FF00008          MOV.W   R8, #0
  08004402  012F              CMP     R7, #1
  08004404  C0F2C480          BLT.W   loc_8004590  ; XREF OUT: 0x08004590:loc_8004590
  08004408  0C46              MOV     R4, R1
  0800440A  CAF10809          RSB.W   R9, R10, #8
  0800440E  FF20              MOVS    R0, #0xFF
  08004410  40FA09F0          ASR.W   R0, R0, R9
  08004414  8DF80400          STRB.W  R0, [SP,#0x40+var_3C]
  08004418  9DF81800          LDRB.W  R0, [SP,#0x40+var_28]
  0800441C  0090              STR     R0, [SP,#0x40+var_40]
loc_800441E:
  ; XREF IN: 0x0800458C(Code_Near_Jump)
  0800441E  9DF84000          LDRB.W  R0, [SP,#0x40+arg_0]
  08004422  0228              CMP     R0, #2
  08004424  05D1              BNE     loc_8004432  ; XREF OUT: 0x08004432:loc_8004432
  08004426  FF22              MOVS    R2, #0xFF
  08004428  1021              MOVS    R1, #0x10
  0800442A  02A8              ADD     R0, SP, #0x40+var_38
  0800442C  2CF0EEF8          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  08004430  06E0              B       loc_8004440  ; XREF OUT: 0x08004440:loc_8004440
loc_8004432:
  ; XREF IN: 0x08004424(Code_Near_Jump)
  08004432  02A8              ADD     R0, SP, #0x40+var_38
  08004434  0021              MOVS    R1, #0
  08004436  0022              MOVS    R2, #0
  08004438  0B46              MOV     R3, R1
  0800443A  8C46              MOV     R12, R1
  0800443C  A0E80E10          STM.W   R0!, {R1-R3,R12}
loc_8004440:
  ; XREF IN: 0x08004430(Code_Near_Jump)
  08004440  4046              MOV     R0, R8
  08004442  6978              LDRB    R1, [R5,#1]
  08004444  9DF81820          LDRB.W  R2, [SP,#0x40+var_28]
  08004448  5118              ADDS    R1, R2, R1
  0800444A  C9B2              UXTB    R1, R1
  0800444C  009A              LDR     R2, [SP,#0x40+var_40]
  0800444E  9DF81830          LDRB.W  R3, [SP,#0x40+var_28]
  08004452  8B42              CMP     R3, R1
  08004454  BEBF              ITTT LT
  08004456  02AB              ADDLT   R3, SP, #0x40+var_38
  08004458  D318              ADDLT   R3, R2, R3
  0800445A  8A42              CMPLT   R2, R1
  0800445C  0BDA              BGE     loc_8004476  ; XREF OUT: 0x08004476:loc_8004476
loc_800445E:
  ; XREF IN: 0x08004474(Code_Near_Jump)
  0800445E  86B2              UXTH    R6, R0
  08004460  D5F804E0          LDR.W   LR, [R5,#4]
  08004464  16F80E60          LDRB.W  R6, [R6,LR]
  08004468  03F8016B          STRB.W  R6, [R3],#1
  0800446C  3818              ADDS    R0, R7, R0
  0800446E  80B2              UXTH    R0, R0
  08004470  521C              ADDS    R2, R2, #1
  08004472  8A42              CMP     R2, R1
  08004474  F3DB              BLT     loc_800445E  ; XREF OUT: 0x0800445E:loc_800445E
loc_8004476:
  ; XREF IN: 0x0800445C(Code_Near_Jump)
  08004476  0021              MOVS    R1, #0
  08004478  9DF81800          LDRB.W  R0, [SP,#0x40+var_28]
  0800447C  6A78              LDRB    R2, [R5,#1]
  0800447E  1018              ADDS    R0, R2, R0
  08004480  421C              ADDS    R2, R0, #1
  08004482  D2B2              UXTB    R2, R2
  08004484  102A              CMP     R2, #0x10
  08004486  28BF              IT CS
  08004488  0F22              MOVCS   R2, #0xF
  0800448A  DDF800C0          LDR.W   R12, [SP,#0x40+var_40]
  0800448E  9DF84000          LDRB.W  R0, [SP,#0x40+arg_0]
  08004492  30BB              CBNZ    R0, loc_80044E2  ; XREF OUT: 0x080044E2:loc_80044E2
  08004494  6245              CMP     R2, R12
  08004496  75DB              BLT     loc_8004584  ; XREF OUT: 0x08004584:loc_8004584
  08004498  02A8              ADD     R0, SP, #0x40+var_38
  0800449A  0CEB000E          ADD.W   LR, R12, R0
  0800449E  C820              MOVS    R0, #0xC8
  080044A0  DFF8C86A          LDR.W   R6, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
  080044A4  A619              ADDS    R6, R4, R6
  080044A6  00FB0C66          MLA.W   R6, R0, R12, R6
loc_80044AA:
  ; XREF IN: 0x080044DE(Code_Near_Jump)
  080044AA  9EF80000          LDRB.W  R0, [LR]
  080044AE  00FA0AF3          LSL.W   R3, R0, R10
  080044B2  0B43              ORRS    R3, R1
  080044B4  8EF80030          STRB.W  R3, [LR]
  080044B8  40FA09F1          ASR.W   R1, R0, R9
  080044BC  BCF1100F          CMP.W   R12, #0x10
  080044C0  38BF              IT CC
  080044C2  C82C              CMPCC   R4, #0xC8
  080044C4  02D2              BCS     loc_80044CC  ; XREF OUT: 0x080044CC:loc_80044CC
  080044C6  3078              LDRB    R0, [R6]
  080044C8  1843              ORRS    R0, R3
  080044CA  3070              STRB    R0, [R6]
loc_80044CC:
  ; XREF IN: 0x080044C4(Code_Near_Jump)
  080044CC  0CF10100          ADD.W   R0, R12, #1
  080044D0  5FFA80FC          UXTB.W  R12, R0
  080044D4  06F2C806          ADDW    R6, R6, #0xC8
  080044D8  0EF1010E          ADD.W   LR, LR, #1
  080044DC  6245              CMP     R2, R12
  080044DE  E4DA              BGE     loc_80044AA  ; XREF OUT: 0x080044AA:loc_80044AA
  080044E0  50E0              B       loc_8004584  ; XREF OUT: 0x08004584:loc_8004584
loc_80044E2:
  ; XREF IN: 0x08004492(Code_Near_Jump)
  080044E2  0128              CMP     R0, #1
  080044E4  26D1              BNE     loc_8004534  ; XREF OUT: 0x08004534:loc_8004534
  080044E6  6245              CMP     R2, R12
  080044E8  4CDB              BLT     loc_8004584  ; XREF OUT: 0x08004584:loc_8004584
  080044EA  02A8              ADD     R0, SP, #0x40+var_38
  080044EC  0CEB000E          ADD.W   LR, R12, R0
  080044F0  C820              MOVS    R0, #0xC8
  080044F2  DFF8786A          LDR.W   R6, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
  080044F6  A619              ADDS    R6, R4, R6
  080044F8  00FB0C66          MLA.W   R6, R0, R12, R6
loc_80044FC:
  ; XREF IN: 0x08004530(Code_Near_Jump)
  080044FC  9EF80000          LDRB.W  R0, [LR]
  08004500  00FA0AF3          LSL.W   R3, R0, R10
  08004504  0B43              ORRS    R3, R1
  08004506  8EF80030          STRB.W  R3, [LR]
  0800450A  40FA09F1          ASR.W   R1, R0, R9
  0800450E  BCF1100F          CMP.W   R12, #0x10
  08004512  38BF              IT CC
  08004514  C82C              CMPCC   R4, #0xC8
  08004516  02D2              BCS     loc_800451E  ; XREF OUT: 0x0800451E:loc_800451E
  08004518  3078              LDRB    R0, [R6]
  0800451A  5840              EORS    R0, R3
  0800451C  3070              STRB    R0, [R6]
loc_800451E:
  ; XREF IN: 0x08004516(Code_Near_Jump)
  0800451E  0CF10100          ADD.W   R0, R12, #1
  08004522  5FFA80FC          UXTB.W  R12, R0
  08004526  06F2C806          ADDW    R6, R6, #0xC8
  0800452A  0EF1010E          ADD.W   LR, LR, #1
  0800452E  6245              CMP     R2, R12
  08004530  E4DA              BGE     loc_80044FC  ; XREF OUT: 0x080044FC:loc_80044FC
  08004532  27E0              B       loc_8004584  ; XREF OUT: 0x08004584:loc_8004584
loc_8004534:
  ; XREF IN: 0x080044E4(Code_Near_Jump)
  08004534  9DF80410          LDRB.W  R1, [SP,#0x40+var_3C]
  08004538  6245              CMP     R2, R12
  0800453A  23DB              BLT     loc_8004584  ; XREF OUT: 0x08004584:loc_8004584
  0800453C  02A8              ADD     R0, SP, #0x40+var_38
  0800453E  0CEB000E          ADD.W   LR, R12, R0
  08004542  C820              MOVS    R0, #0xC8
  08004544  DFF8246A          LDR.W   R6, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
  08004548  A619              ADDS    R6, R4, R6
  0800454A  00FB0C66          MLA.W   R6, R0, R12, R6
loc_800454E:
  ; XREF IN: 0x08004582(Code_Near_Jump)
  0800454E  9EF80000          LDRB.W  R0, [LR]
  08004552  00FA0AF3          LSL.W   R3, R0, R10
  08004556  0B43              ORRS    R3, R1
  08004558  8EF80030          STRB.W  R3, [LR]
  0800455C  40FA09F1          ASR.W   R1, R0, R9
  08004560  BCF1100F          CMP.W   R12, #0x10
  08004564  38BF              IT CC
  08004566  C82C              CMPCC   R4, #0xC8
  08004568  02D2              BCS     loc_8004570  ; XREF OUT: 0x08004570:loc_8004570
  0800456A  3078              LDRB    R0, [R6]
  0800456C  1840              ANDS    R0, R3
  0800456E  3070              STRB    R0, [R6]
loc_8004570:
  ; XREF IN: 0x08004568(Code_Near_Jump)
  08004570  0CF10100          ADD.W   R0, R12, #1
  08004574  5FFA80FC          UXTB.W  R12, R0
  08004578  06F2C806          ADDW    R6, R6, #0xC8
  0800457C  0EF1010E          ADD.W   LR, LR, #1
  08004580  6245              CMP     R2, R12
  08004582  E4DA              BGE     loc_800454E  ; XREF OUT: 0x0800454E:loc_800454E
loc_8004584:
  ; XREF IN: 0x08004496(Code_Near_Jump), 0x080044E0(Code_Near_Jump), 0x080044E8(Code_Near_Jump), 0x08004532(Code_Near_Jump), 0x0800453A(Code_Near_Jump)
  08004584  08F10108          ADD.W   R8, R8, #1
  08004588  641C              ADDS    R4, R4, #1
  0800458A  B845              CMP     R8, R7
  0800458C  FFF647AF          BLT.W   loc_800441E  ; XREF OUT: 0x0800441E:loc_800441E
loc_8004590:
  ; XREF IN: 0x08004404(Code_Near_Jump)
  08004590  08B0              ADD     SP, SP, #0x20 ; ' '
  08004592  BDE8F087          POP.W   {R4-R10,PC}
