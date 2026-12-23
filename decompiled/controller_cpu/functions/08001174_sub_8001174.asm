; ============================================================================
; Function: sub_8001174
; Address:  0x08001174 - 0x080012A6 (size=306 bytes, chunks=1)
; Callers (1):
;   <- 0x08001556 (sub_800151A) [Code_Near_Call]
; Callees (6):
;   -> 0x08001A40 (sub_8001A40) [Code_Near_Call]
;   -> 0x08001A38 (sub_8001A38) [Code_Near_Call]
;   -> 0x08001136 (sub_8001136) [Code_Near_Call]
;   -> 0x08001A9C (sub_8001A9C) [Code_Near_Call]
;   -> 0x08001B60 (sub_8001B60) [Code_Near_Call]
;   -> 0x08001118 (sub_8001118) [Code_Near_Call]
; Strings referenced (1):
;   0x08001694: 'ICOM3393F'
; ============================================================================

sub_8001174:
  ; XREF IN: 0x08001556(Code_Near_Call)
  08001174  2DE9F041          PUSH.W  {R4-R8,LR}
  08001178  82B0              SUB     SP, SP, #8
  0800117A  0646              MOV     R6, R0
  0800117C  0C46              MOV     R4, R1
  0800117E  1746              MOV     R7, R2
  08001180  0125              MOVS    R5, #1
  08001182  DFF8C084          LDR.W   R8, =USART3_SR  ; XREF OUT: 0x08001644:off_8001644, 0x40004800:USART3_SR
loc_8001186:
  ; XREF IN: 0x08001190(Code_Near_Jump)
  08001186  2021              MOVS    R1, #0x20 ; ' '
  08001188  4046              MOV     R0, R8
  0800118A  00F059FC          BL      sub_8001A40  ; XREF OUT: 0x08001A40:sub_8001A40
  0800118E  0028              CMP     R0, #0
  08001190  F9D0              BEQ     loc_8001186  ; XREF OUT: 0x08001186:loc_8001186
  08001192  4046              MOV     R0, R8
  08001194  00F050FC          BL      sub_8001A38  ; XREF OUT: 0x08001A38:sub_8001A38
  08001198  C0B2              UXTB    R0, R0
  0800119A  FE28              CMP     R0, #0xFE
  0800119C  02BF              ITTT EQ
  0800119E  2570              STRBEQ  R5, [R4]
  080011A0  0020              MOVEQ   R0, #0
  080011A2  3870              STRBEQ  R0, [R7]
  080011A4  7CD0              BEQ     loc_80012A0  ; XREF OUT: 0x080012A0:loc_80012A0
  080011A6  2178              LDRB    R1, [R4]
  080011A8  FD28              CMP     R0, #0xFD
  080011AA  35D1              BNE     loc_8001218  ; XREF OUT: 0x08001218:loc_8001218
  080011AC  0229              CMP     R1, #2
  080011AE  46D3              BCC     loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
  080011B0  3878              LDRB    R0, [R7]
  080011B2  0028              CMP     R0, #0
  080011B4  43D1              BNE     loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
  080011B6  3078              LDRB    R0, [R6]
  080011B8  F028              CMP     R0, #0xF0
  080011BA  15D1              BNE     loc_80011E8  ; XREF OUT: 0x080011E8:loc_80011E8
  080011BC  FE20              MOVS    R0, #0xFE
  080011BE  FFF7BAFF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080011C2  F120              MOVS    R0, #0xF1
  080011C4  FFF7B7FF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080011C8  FD20              MOVS    R0, #0xFD
  080011CA  FFF7B4FF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080011CE  FE20              MOVS    R0, #0xFE
  080011D0  FFF7B1FF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080011D4  0020              MOVS    R0, #0
  080011D6  FFF7AEFF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080011DA  0320              MOVS    R0, #3
  080011DC  FFF7ABFF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080011E0  FD20              MOVS    R0, #0xFD
  080011E2  FFF7A8FF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080011E6  2AE0              B       loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
loc_80011E8:
  ; XREF IN: 0x080011BA(Code_Near_Jump)
  080011E8  0028              CMP     R0, #0
  080011EA  04BF              ITT EQ
  080011EC  7278              LDRBEQ  R2, [R6,#1]
  080011EE  012A              CMPEQ   R2, #1
  080011F0  07D1              BNE     loc_8001202  ; XREF OUT: 0x08001202:loc_8001202
  080011F2  B078              LDRB    R0, [R6,#2]
  080011F4  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  080011F8  0098              LDR     R0, [SP,#0x20+var_20]
  080011FA  00F04FFC          BL      sub_8001A9C  ; XREF OUT: 0x08001A9C:sub_8001A9C
  080011FE  0025              MOVS    R5, #0
  08001200  1DE0              B       loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
loc_8001202:
  ; XREF IN: 0x080011F0(Code_Near_Jump)
  08001202  0028              CMP     R0, #0
  08001204  04BF              ITT EQ
  08001206  7078              LDRBEQ  R0, [R6,#1]
  08001208  0428              CMPEQ   R0, #4
  0800120A  18D1              BNE     loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
  0800120C  0329              CMP     R1, #3
  0800120E  16D3              BCC     loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
  08001210  F078              LDRB    R0, [R6,#3]
  08001212  00F0A5FC          BL      sub_8001B60  ; XREF OUT: 0x08001B60:sub_8001B60
  08001216  12E0              B       loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
loc_8001218:
  ; XREF IN: 0x080011AA(Code_Near_Jump)
  08001218  FF28              CMP     R0, #0xFF
  0800121A  06D1              BNE     loc_800122A  ; XREF OUT: 0x0800122A:loc_800122A
  0800121C  0029              CMP     R1, #0
  0800121E  3FD0              BEQ     loc_80012A0  ; XREF OUT: 0x080012A0:loc_80012A0
  08001220  3878              LDRB    R0, [R7]
  08001222  0128              CMP     R0, #1
  08001224  0BD0              BEQ     loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
  08001226  3D70              STRB    R5, [R7]
  08001228  3AE0              B       loc_80012A0  ; XREF OUT: 0x080012A0:loc_80012A0
loc_800122A:
  ; XREF IN: 0x0800121A(Code_Near_Jump)
  0800122A  E9B1              CBZ     R1, loc_8001268  ; XREF OUT: 0x08001268:loc_8001268
  0800122C  0A29              CMP     R1, #0xA
  0800122E  06D2              BCS     loc_800123E  ; XREF OUT: 0x0800123E:loc_800123E
  08001230  3A78              LDRB    R2, [R7]
  08001232  012A              CMP     R2, #1
  08001234  11D1              BNE     loc_800125A  ; XREF OUT: 0x0800125A:loc_800125A
  08001236  A0F10D01          SUB.W   R1, R0, #0xD
  0800123A  0329              CMP     R1, #3
  0800123C  02D3              BCC     loc_8001244  ; XREF OUT: 0x08001244:loc_8001244
loc_800123E:
  ; XREF IN: 0x080011AE(Code_Near_Jump), 0x080011B4(Code_Near_Jump), 0x080011E6(Code_Near_Jump), 0x08001200(Code_Near_Jump), 0x0800120A(Code_Near_Jump), 0x0800120E(Code_Near_Jump), 0x08001216(Code_Near_Jump), 0x08001224(Code_Near_Jump), ... (+1)
  0800123E  0020              MOVS    R0, #0
  08001240  2070              STRB    R0, [R4]
  08001242  2DE0              B       loc_80012A0  ; XREF OUT: 0x080012A0:loc_80012A0
loc_8001244:
  ; XREF IN: 0x0800123C(Code_Near_Jump)
  08001244  0021              MOVS    R1, #0
  08001246  3970              STRB    R1, [R7]
  08001248  2178              LDRB    R1, [R4]
  0800124A  491C              ADDS    R1, R1, #1
  0800124C  2170              STRB    R1, [R4]
  0800124E  C9B2              UXTB    R1, R1
  08001250  8919              ADDS    R1, R1, R6
  08001252  1038              SUBS    R0, #0x10
  08001254  01F8020C          STRB.W  R0, [R1,#-2]
  08001258  22E0              B       loc_80012A0  ; XREF OUT: 0x080012A0:loc_80012A0
loc_800125A:
  ; XREF IN: 0x08001234(Code_Near_Jump)
  0800125A  491C              ADDS    R1, R1, #1
  0800125C  2170              STRB    R1, [R4]
  0800125E  C9B2              UXTB    R1, R1
  08001260  8919              ADDS    R1, R1, R6
  08001262  01F8020C          STRB.W  R0, [R1,#-2]
  08001266  1BE0              B       loc_80012A0  ; XREF OUT: 0x080012A0:loc_80012A0
loc_8001268:
  ; XREF IN: 0x0800122A(Code_Near_Jump)
  08001268  7178              LDRB    R1, [R6,#1]
  0800126A  3170              STRB    R1, [R6]
  0800126C  B178              LDRB    R1, [R6,#2]
  0800126E  7170              STRB    R1, [R6,#1]
  08001270  F178              LDRB    R1, [R6,#3]
  08001272  B170              STRB    R1, [R6,#2]
  08001274  3179              LDRB    R1, [R6,#4]
  08001276  F170              STRB    R1, [R6,#3]
  08001278  7179              LDRB    R1, [R6,#5]
  0800127A  3171              STRB    R1, [R6,#4]
  0800127C  B179              LDRB    R1, [R6,#6]
  0800127E  7171              STRB    R1, [R6,#5]
  08001280  F179              LDRB    R1, [R6,#7]
  08001282  B171              STRB    R1, [R6,#6]
  08001284  317A              LDRB    R1, [R6,#8]
  08001286  F171              STRB    R1, [R6,#7]
  08001288  3072              STRB    R0, [R6,#8]
  0800128A  0922              MOVS    R2, #9
  0800128C  0FF20441          ADR.W   R1, aIcom3393f; "ICOM3393F"  ; XREF OUT: 0x08001694:aIcom3393f
  08001290  3046              MOV     R0, R6
  08001292  FFF741FF          BL      sub_8001118  ; XREF OUT: 0x08001118:sub_8001118
  08001296  18B9              CBNZ    R0, loc_80012A0  ; XREF OUT: 0x080012A0:loc_80012A0
  08001298  0225              MOVS    R5, #2
  0800129A  5520              MOVS    R0, #0x55 ; 'U'
  0800129C  FFF74BFF          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
loc_80012A0:
  ; XREF IN: 0x080011A4(Code_Near_Jump), 0x0800121E(Code_Near_Jump), 0x08001228(Code_Near_Jump), 0x08001242(Code_Near_Jump), 0x08001258(Code_Near_Jump), 0x08001266(Code_Near_Jump), 0x08001296(Code_Near_Jump)
  080012A0  2846              MOV     R0, R5
  080012A2  BDE8F681          POP.W   {R1,R2,R4-R8,PC}
