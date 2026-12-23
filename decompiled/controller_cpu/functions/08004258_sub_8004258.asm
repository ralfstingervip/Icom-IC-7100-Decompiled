; ============================================================================
; Function: sub_8004258
; Address:  0x08004258 - 0x080043F2 (size=410 bytes, chunks=1)
; Callers (1):
;   <- 0x080045C4 (sub_8004596) [Code_Near_Call]
; Callees (3):
;   -> 0x0803060C (sub_803060C) [Code_Near_Call]
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x08004D7E (sub_8004BA0) [Code_Near_Jump]
; ============================================================================

sub_8004258:
  ; XREF IN: 0x080045C4(Code_Near_Call)
  08004258  2DE9F44F          PUSH.W  {R2,R4-R11,LR}
  0800425C  88B0              SUB     SP, SP, #0x20
  0800425E  0546              MOV     R5, R0
  08004260  9946              MOV     R9, R3
  08004262  2878              LDRB    R0, [R5]
  08004264  0190              STR     R0, [SP,#0x48+var_44]
  08004266  4FF0000B          MOV.W   R11, #0
  0800426A  0128              CMP     R0, #1
  0800426C  C0F2BF80          BLT.W   loc_80043EE  ; XREF OUT: 0x080043EE:loc_80043EE
  08004270  0C46              MOV     R4, R1
  08004272  C9F10808          RSB.W   R8, R9, #8
  08004276  FF20              MOVS    R0, #0xFF
  08004278  00FA08F0          LSL.W   R0, R0, R8
  0800427C  8DF80100          STRB.W  R0, [SP,#0x48+var_47]
  08004280  9DF82000          LDRB.W  R0, [SP,#0x48+var_28]
  08004284  401E              SUBS    R0, R0, #1
  08004286  8DF80000          STRB.W  R0, [SP,#0x48+var_48]
  0800428A  9DF82000          LDRB.W  R0, [SP,#0x48+var_28]
  0800428E  0290              STR     R0, [SP,#0x48+var_40]
  08004290  03AE              ADD     R6, SP, #0x48+var_3C
loc_8004292:
  ; XREF IN: 0x080043EA(Code_Near_Jump)
  08004292  9DF84800          LDRB.W  R0, [SP,#0x48+arg_0]
  08004296  0228              CMP     R0, #2
  08004298  05D1              BNE     loc_80042A6  ; XREF OUT: 0x080042A6:loc_80042A6
  0800429A  FF22              MOVS    R2, #0xFF
  0800429C  1121              MOVS    R1, #0x11
  0800429E  03A8              ADD     R0, SP, #0x48+var_3C
  080042A0  2CF0B4F9          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  080042A4  03E0              B       loc_80042AE  ; XREF OUT: 0x080042AE:loc_80042AE
loc_80042A6:
  ; XREF IN: 0x08004298(Code_Near_Jump)
  080042A6  1121              MOVS    R1, #0x11
  080042A8  03A8              ADD     R0, SP, #0x48+var_3C
  080042AA  2CF0CDF9          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
loc_80042AE:
  ; XREF IN: 0x080042A4(Code_Near_Jump)
  080042AE  5846              MOV     R0, R11
  080042B0  6978              LDRB    R1, [R5,#1]
  080042B2  9DF82020          LDRB.W  R2, [SP,#0x48+var_28]
  080042B6  5118              ADDS    R1, R2, R1
  080042B8  C9B2              UXTB    R1, R1
  080042BA  029A              LDR     R2, [SP,#0x48+var_40]
  080042BC  03AB              ADD     R3, SP, #0x48+var_3C
  080042BE  D318              ADDS    R3, R2, R3
  080042C0  0AE0              B       loc_80042D8  ; XREF OUT: 0x080042D8:loc_80042D8
loc_80042C2:
  ; XREF IN: 0x080042DE(Code_Near_Jump)
  080042C2  87B2              UXTH    R7, R0
  080042C4  D5F804E0          LDR.W   LR, [R5,#4]
  080042C8  17F80E70          LDRB.W  R7, [R7,LR]
  080042CC  03F8017B          STRB.W  R7, [R3],#1
  080042D0  019F              LDR     R7, [SP,#0x48+var_44]
  080042D2  3844              ADD     R0, R7
  080042D4  80B2              UXTH    R0, R0
  080042D6  521C              ADDS    R2, R2, #1
loc_80042D8:
  ; XREF IN: 0x080042C0(Code_Near_Jump)
  080042D8  8A42              CMP     R2, R1
  080042DA  01DA              BGE     loc_80042E0  ; XREF OUT: 0x080042E0:loc_80042E0
  080042DC  112A              CMP     R2, #0x11
  080042DE  F0D3              BCC     loc_80042C2  ; XREF OUT: 0x080042C2:loc_80042C2
loc_80042E0:
  ; XREF IN: 0x080042DA(Code_Near_Jump)
  080042E0  0023              MOVS    R3, #0
  080042E2  9DF82000          LDRB.W  R0, [SP,#0x48+var_28]
  080042E6  08B1              CBZ     R0, loc_80042EC  ; XREF OUT: 0x080042EC:loc_80042EC
  080042E8  9DF80000          LDRB.W  R0, [SP,#0x48+var_48]
loc_80042EC:
  ; XREF IN: 0x080042E6(Code_Near_Jump)
  080042EC  6A78              LDRB    R2, [R5,#1]
  080042EE  9DF82010          LDRB.W  R1, [SP,#0x48+var_28]
  080042F2  0A44              ADD     R2, R1
  080042F4  D2B2              UXTB    R2, R2
  080042F6  9DF84810          LDRB.W  R1, [SP,#0x48+arg_0]
  080042FA  09BB              CBNZ    R1, loc_8004340  ; XREF OUT: 0x08004340:loc_8004340
loc_80042FC:
  ; XREF IN: 0x0800433C(Code_Near_Jump)
  080042FC  8242              CMP     R2, R0
  080042FE  6FDB              BLT     loc_80043E0  ; XREF OUT: 0x080043E0:loc_80043E0
  08004300  112A              CMP     R2, #0x11
  08004302  07D2              BCS     loc_8004314  ; XREF OUT: 0x08004314:loc_8004314
  08004304  915D              LDRB    R1, [R2,R6]
  08004306  21FA09FE          LSR.W   LR, R1, R9
  0800430A  43EA0E03          ORR.W   R3, R3, LR
  0800430E  9355              STRB    R3, [R2,R6]
  08004310  01FA08F3          LSL.W   R3, R1, R8
loc_8004314:
  ; XREF IN: 0x08004302(Code_Near_Jump)
  08004314  102A              CMP     R2, #0x10
  08004316  38BF              IT CC
  08004318  C82C              CMPCC   R4, #0xC8
  0800431A  0BD2              BCS     loc_8004334  ; XREF OUT: 0x08004334:loc_8004334
  0800431C  C821              MOVS    R1, #0xC8
  0800431E  01FB02FE          MUL.W   LR, R1, R2
  08004322  DFF848CC          LDR.W   R12, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
  08004326  A444              ADD     R12, R4
  08004328  1EF80C10          LDRB.W  R1, [LR,R12]
  0800432C  975D              LDRB    R7, [R2,R6]
  0800432E  3943              ORRS    R1, R7
  08004330  0EF80C10          STRB.W  R1, [LR,R12]
loc_8004334:
  ; XREF IN: 0x0800431A(Code_Near_Jump)
  08004334  002A              CMP     R2, #0
  08004336  1CBF              ITT NE
  08004338  521E              SUBNE   R2, R2, #1
  0800433A  D2B2              UXTBNE  R2, R2
  0800433C  DED1              BNE     loc_80042FC  ; XREF OUT: 0x080042FC:loc_80042FC
  0800433E  4FE0              B       loc_80043E0  ; XREF OUT: 0x080043E0:loc_80043E0
loc_8004340:
  ; XREF IN: 0x080042FA(Code_Near_Jump)
  08004340  0129              CMP     R1, #1
  08004342  21D1              BNE     loc_8004388  ; XREF OUT: 0x08004388:loc_8004388
loc_8004344:
  ; XREF IN: 0x08004384(Code_Near_Jump)
  08004344  8242              CMP     R2, R0
  08004346  4BDB              BLT     loc_80043E0  ; XREF OUT: 0x080043E0:loc_80043E0
  08004348  112A              CMP     R2, #0x11
  0800434A  07D2              BCS     loc_800435C  ; XREF OUT: 0x0800435C:loc_800435C
  0800434C  915D              LDRB    R1, [R2,R6]
  0800434E  21FA09FE          LSR.W   LR, R1, R9
  08004352  43EA0E03          ORR.W   R3, R3, LR
  08004356  9355              STRB    R3, [R2,R6]
  08004358  01FA08F3          LSL.W   R3, R1, R8
loc_800435C:
  ; XREF IN: 0x0800434A(Code_Near_Jump)
  0800435C  102A              CMP     R2, #0x10
  0800435E  38BF              IT CC
  08004360  C82C              CMPCC   R4, #0xC8
  08004362  0BD2              BCS     loc_800437C  ; XREF OUT: 0x0800437C:loc_800437C
  08004364  C821              MOVS    R1, #0xC8
  08004366  01FB02FE          MUL.W   LR, R1, R2
  0800436A  DFF800CC          LDR.W   R12, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
  0800436E  A444              ADD     R12, R4
  08004370  1EF80C10          LDRB.W  R1, [LR,R12]
  08004374  975D              LDRB    R7, [R2,R6]
  08004376  7940              EORS    R1, R7
  08004378  0EF80C10          STRB.W  R1, [LR,R12]
loc_800437C:
  ; XREF IN: 0x08004362(Code_Near_Jump)
  0800437C  002A              CMP     R2, #0
  0800437E  1CBF              ITT NE
  08004380  521E              SUBNE   R2, R2, #1
  08004382  D2B2              UXTBNE  R2, R2
  08004384  DED1              BNE     loc_8004344  ; XREF OUT: 0x08004344:loc_8004344
  08004386  2BE0              B       loc_80043E0  ; XREF OUT: 0x080043E0:loc_80043E0
loc_8004388:
  ; XREF IN: 0x08004342(Code_Near_Jump)
  08004388  9DF80130          LDRB.W  R3, [SP,#0x48+var_47]
  0800438C  03A9              ADD     R1, SP, #0x48+var_3C
  0800438E  02EB010E          ADD.W   LR, R2, R1
  08004392  C821              MOVS    R1, #0xC8
  08004394  DFF8D4AB          LDR.W   R10, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
  08004398  A244              ADD     R10, R4
  0800439A  01FB02AA          MLA.W   R10, R1, R2, R10
  0800439E  05E0              B       loc_80043AC  ; XREF OUT: 0x080043AC:loc_80043AC
loc_80043A0:
  ; XREF IN: 0x080043DE(Code_Near_Jump)
  080043A0  521E              SUBS    R2, R2, #1
  080043A2  D2B2              UXTB    R2, R2
  080043A4  AAF1C80A          SUB.W   R10, R10, #0xC8
  080043A8  AEF1010E          SUB.W   LR, LR, #1
loc_80043AC:
  ; XREF IN: 0x0800439E(Code_Near_Jump)
  080043AC  8242              CMP     R2, R0
  080043AE  17DB              BLT     loc_80043E0  ; XREF OUT: 0x080043E0:loc_80043E0
  080043B0  112A              CMP     R2, #0x11
  080043B2  08D2              BCS     loc_80043C6  ; XREF OUT: 0x080043C6:loc_80043C6
  080043B4  9EF80010          LDRB.W  R1, [LR]
  080043B8  21FA09F7          LSR.W   R7, R1, R9
  080043BC  3B43              ORRS    R3, R7
  080043BE  8EF80030          STRB.W  R3, [LR]
  080043C2  01FA08F3          LSL.W   R3, R1, R8
loc_80043C6:
  ; XREF IN: 0x080043B2(Code_Near_Jump)
  080043C6  102A              CMP     R2, #0x10
  080043C8  38BF              IT CC
  080043CA  C82C              CMPCC   R4, #0xC8
  080043CC  06D2              BCS     loc_80043DC  ; XREF OUT: 0x080043DC:loc_80043DC
  080043CE  9AF80010          LDRB.W  R1, [R10]
  080043D2  9EF80070          LDRB.W  R7, [LR]
  080043D6  3940              ANDS    R1, R7
  080043D8  8AF80010          STRB.W  R1, [R10]
loc_80043DC:
  ; XREF IN: 0x080043CC(Code_Near_Jump)
  080043DC  002A              CMP     R2, #0
  080043DE  DFD1              BNE     loc_80043A0  ; XREF OUT: 0x080043A0:loc_80043A0
loc_80043E0:
  ; XREF IN: 0x080042FE(Code_Near_Jump), 0x0800433E(Code_Near_Jump), 0x08004346(Code_Near_Jump), 0x08004386(Code_Near_Jump), 0x080043AE(Code_Near_Jump)
  080043E0  0BF1010B          ADD.W   R11, R11, #1
  080043E4  641C              ADDS    R4, R4, #1
  080043E6  0198              LDR     R0, [SP,#0x48+var_44]
  080043E8  8345              CMP     R11, R0
  080043EA  FFF652AF          BLT.W   loc_8004292  ; XREF OUT: 0x08004292:loc_8004292
loc_80043EE:
  ; XREF IN: 0x0800426C(Code_Near_Jump)
  080043EE  00F0C6BC          B.W     loc_8004D7E  ; XREF OUT: 0x08004D7E:loc_8004D7E
