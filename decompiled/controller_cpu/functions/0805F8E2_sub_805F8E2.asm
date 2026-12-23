; ============================================================================
; Function: sub_805F8E2
; Address:  0x0805F8E2 - 0x0805FA46 (size=356 bytes, chunks=1)
; Callees (5):
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
; Strings referenced (1):
;   0x0805FA78: 'Function is active.'
; ============================================================================

sub_805F8E2:
  ; XREF IN: 0x08040954(Data_Offset)
  0805F8E2  2DE9F041          PUSH.W  {R4-R8,LR}
  0805F8E6  94B0              SUB     SP, SP, #0x50
  0805F8E8  DFF86805          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0805FE54:off_805FE54, 0x20001044:unk_20001044
  0805F8EC  90F81F03          LDRB.W  R0, [R0,#(byte_20001363 - 0x20001044)]  ; XREF OUT: 0x20001363:byte_20001363
  0805F8F0  C109              LSRS    R1, R0, #7
  0805F8F2  8DF81410          STRB.W  R1, [SP,#0x68+var_54]
  0805F8F6  C0F38014          UBFX.W  R4, R0, #6, #1
  0805F8FA  05A9              ADD     R1, SP, #0x68+var_54
  0805F8FC  4C70              STRB    R4, [R1,#1]
  0805F8FE  C0F34015          UBFX.W  R5, R0, #5, #1
  0805F902  8D70              STRB    R5, [R1,#2]
  0805F904  C0F30016          UBFX.W  R6, R0, #4, #1
  0805F908  CE70              STRB    R6, [R1,#3]
  0805F90A  C0F3C007          UBFX.W  R7, R0, #3, #1
  0805F90E  0F71              STRB    R7, [R1,#4]
  0805F910  C0F38008          UBFX.W  R8, R0, #2, #1
  0805F914  81F80580          STRB.W  R8, [R1,#5]
  0805F918  07A8              ADD     R0, SP, #0x68+var_4C
  0805F91A  0FF22C11          ADR.W   R1, unk_805FA48  ; XREF OUT: 0x0805FA48:unk_805FA48
  0805F91E  3022              MOVS    R2, #0x30 ; '0'
  0805F920  D0F7C2FE          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  0805F924  0DF10502          ADD.W   R2, SP, #0x68+var_63
  0805F928  0021              MOVS    R1, #0
  0805F92A  01A8              ADD     R0, SP, #0x68+var_64
  0805F92C  E0F7BBFD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805F930  9DF80400          LDRB.W  R0, [SP,#0x68+var_64]
  0805F934  8DF80800          STRB.W  R0, [SP,#0x68+var_60]
  0805F938  0020              MOVS    R0, #0
  0805F93A  8DF81200          STRB.W  R0, [SP,#0x68+var_56]
  0805F93E  8DF81100          STRB.W  R0, [SP,#0x68+var_57]
  0805F942  9DF81410          LDRB.W  R1, [SP,#0x68+var_54]
  0805F946  01B1              CBZ     R1, loc_805F94A  ; XREF OUT: 0x0805F94A:loc_805F94A
  0805F948  0120              MOVS    R0, #1
loc_805F94A:
  ; XREF IN: 0x0805F946(Code_Near_Jump)
  0805F94A  04B1              CBZ     R4, loc_805F94E  ; XREF OUT: 0x0805F94E:loc_805F94E
  0805F94C  401C              ADDS    R0, R0, #1
loc_805F94E:
  ; XREF IN: 0x0805F94A(Code_Near_Jump)
  0805F94E  05B1              CBZ     R5, loc_805F952  ; XREF OUT: 0x0805F952:loc_805F952
  0805F950  401C              ADDS    R0, R0, #1
loc_805F952:
  ; XREF IN: 0x0805F94E(Code_Near_Jump)
  0805F952  06B1              CBZ     R6, loc_805F956  ; XREF OUT: 0x0805F956:loc_805F956
  0805F954  401C              ADDS    R0, R0, #1
loc_805F956:
  ; XREF IN: 0x0805F952(Code_Near_Jump)
  0805F956  07B1              CBZ     R7, loc_805F95A  ; XREF OUT: 0x0805F95A:loc_805F95A
  0805F958  401C              ADDS    R0, R0, #1
loc_805F95A:
  ; XREF IN: 0x0805F956(Code_Near_Jump)
  0805F95A  B8F1000F          CMP.W   R8, #0
  0805F95E  18BF              IT NE
  0805F960  401C              ADDNE   R0, R0, #1
  0805F962  C0B2              UXTB    R0, R0
  0805F964  0628              CMP     R0, #6
  0805F966  0AD2              BCS     loc_805F97E  ; XREF OUT: 0x0805F97E:loc_805F97E
  0805F968  0620              MOVS    R0, #6
  0805F96A  8DF80000          STRB.W  R0, [SP,#0x68+var_68]
  0805F96E  1320              MOVS    R0, #0x13
  0805F970  8DF80100          STRB.W  R0, [SP,#0x68+var_67]
  0805F974  BE20              MOVS    R0, #0xBE
  0805F976  8DF80200          STRB.W  R0, [SP,#0x68+var_66]
  0805F97A  5B20              MOVS    R0, #0x5B ; '['
  0805F97C  09E0              B       loc_805F992  ; XREF OUT: 0x0805F992:loc_805F992
loc_805F97E:
  ; XREF IN: 0x0805F966(Code_Near_Jump)
  0805F97E  0620              MOVS    R0, #6
  0805F980  8DF80000          STRB.W  R0, [SP,#0x68+var_68]
  0805F984  1320              MOVS    R0, #0x13
  0805F986  8DF80100          STRB.W  R0, [SP,#0x68+var_67]
  0805F98A  BE20              MOVS    R0, #0xBE
  0805F98C  8DF80200          STRB.W  R0, [SP,#0x68+var_66]
  0805F990  6920              MOVS    R0, #0x69 ; 'i'
loc_805F992:
  ; XREF IN: 0x0805F97C(Code_Near_Jump)
  0805F992  8DF80300          STRB.W  R0, [SP,#0x68+var_65]
  0805F996  0022              MOVS    R2, #0
  0805F998  0221              MOVS    R1, #2
  0805F99A  00A8              ADD     R0, SP, #0x68+var_68
  0805F99C  DBF75EF9          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  0805F9A0  0C20              MOVS    R0, #0xC
  0805F9A2  8DF80000          STRB.W  R0, [SP,#0x68+var_68]
  0805F9A6  1720              MOVS    R0, #0x17
  0805F9A8  8DF80100          STRB.W  R0, [SP,#0x68+var_67]
  0805F9AC  AE20              MOVS    R0, #0xAE
  0805F9AE  8DF80200          STRB.W  R0, [SP,#0x68+var_66]
  0805F9B2  0C20              MOVS    R0, #0xC
  0805F9B4  8DF80300          STRB.W  R0, [SP,#0x68+var_65]
  0805F9B8  9DF80800          LDRB.W  R0, [SP,#0x68+var_60]
  0805F9BC  0328              CMP     R0, #3
  0805F9BE  02BF              ITTT EQ
  0805F9C0  1320              MOVEQ   R0, #0x13
  0805F9C2  8DF81000          STRBEQ.W R0, [SP,#0x68+var_58]
  0805F9C6  0FF2B000          ADREQ.W R0, aFunctionIsActi; "Function is active."  ; XREF OUT: 0x0805FA78:aFunctionIsActi
  0805F9CA  04D0              BEQ     loc_805F9D6  ; XREF OUT: 0x0805F9D6:loc_805F9D6
  0805F9CC  1220              MOVS    R0, #0x12
  0805F9CE  8DF81000          STRB.W  R0, [SP,#0x68+var_58]
  0805F9D2  0FF2B800          ADR.W   R0, unk_805FA8C  ; XREF OUT: 0x0805FA8C:unk_805FA8C
loc_805F9D6:
  ; XREF IN: 0x0805F9CA(Code_Near_Jump)
  0805F9D6  0390              STR     R0, [SP,#0x68+var_5C]
  0805F9D8  0022              MOVS    R2, #0
  0805F9DA  02A9              ADD     R1, SP, #0x68+var_60
  0805F9DC  00A8              ADD     R0, SP, #0x68+var_68
  0805F9DE  DAF7F9FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805F9E2  0024              MOVS    R4, #0
  0805F9E4  05AD              ADD     R5, SP, #0x68+var_54
  0805F9E6  07AE              ADD     R6, SP, #0x68+var_4C
  0805F9E8  0627              MOVS    R7, #6
loc_805F9EA:
  ; XREF IN: 0x0805FA3E(Code_Near_Jump)
  0805F9EA  2878              LDRB    R0, [R5]
  0805F9EC  20B3              CBZ     R0, loc_805FA38  ; XREF OUT: 0x0805FA38:loc_805FA38
  0805F9EE  1820              MOVS    R0, #0x18
  0805F9F0  8DF80000          STRB.W  R0, [SP,#0x68+var_68]
  0805F9F4  E4B2              UXTB    R4, R4
  0805F9F6  C4EBC400          RSB.W   R0, R4, R4,LSL#3
  0805F9FA  4000              LSLS    R0, R0, #1
  0805F9FC  2530              ADDS    R0, #0x25 ; '%'
  0805F9FE  8DF80100          STRB.W  R0, [SP,#0x68+var_67]
  0805FA02  A220              MOVS    R0, #0xA2
  0805FA04  8DF80200          STRB.W  R0, [SP,#0x68+var_66]
  0805FA08  9DF80800          LDRB.W  R0, [SP,#0x68+var_60]
  0805FA0C  0328              CMP     R0, #3
  0805FA0E  06D1              BNE     loc_805FA1E  ; XREF OUT: 0x0805FA1E:loc_805FA1E
  0805FA10  3068              LDR     R0, [R6]
  0805FA12  D0F783FE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805FA16  8DF81000          STRB.W  R0, [SP,#0x68+var_58]
  0805FA1A  3068              LDR     R0, [R6]
  0805FA1C  05E0              B       loc_805FA2A  ; XREF OUT: 0x0805FA2A:loc_805FA2A
loc_805FA1E:
  ; XREF IN: 0x0805FA0E(Code_Near_Jump)
  0805FA1E  7068              LDR     R0, [R6,#4]
  0805FA20  D0F77CFE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805FA24  8DF81000          STRB.W  R0, [SP,#0x68+var_58]
  0805FA28  7068              LDR     R0, [R6,#4]
loc_805FA2A:
  ; XREF IN: 0x0805FA1C(Code_Near_Jump)
  0805FA2A  0390              STR     R0, [SP,#0x68+var_5C]
  0805FA2C  0022              MOVS    R2, #0
  0805FA2E  02A9              ADD     R1, SP, #0x68+var_60
  0805FA30  00A8              ADD     R0, SP, #0x68+var_68
  0805FA32  DAF7CFFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FA36  641C              ADDS    R4, R4, #1
loc_805FA38:
  ; XREF IN: 0x0805F9EC(Code_Near_Jump)
  0805FA38  0836              ADDS    R6, #8
  0805FA3A  6D1C              ADDS    R5, R5, #1
  0805FA3C  7F1E              SUBS    R7, R7, #1
  0805FA3E  D4D1              BNE     loc_805F9EA  ; XREF OUT: 0x0805F9EA:loc_805F9EA
  0805FA40  14B0              ADD     SP, SP, #0x50 ; 'P'
  0805FA42  BDE8F081          POP.W   {R4-R8,PC}
