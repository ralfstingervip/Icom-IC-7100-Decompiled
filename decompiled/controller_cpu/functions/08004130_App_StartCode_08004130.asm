; ============================================================================
; Function: App_StartCode_08004130
; Address:  0x08004130 - 0x08004258 (size=296 bytes, chunks=1)
; Callers (1):
;   <- 0x080045AC (sub_8004596) [Code_Near_Jump]
; ============================================================================

App_StartCode_08004130:
  ; XREF IN: 0x080045AC(Code_Near_Jump)
  08004130  2DE9F04F          PUSH.W  {R4-R11,LR}
  08004134  0478              LDRB    R4, [R0]
  08004136  73BB              CBNZ    R3, loc_8004196  ; XREF OUT: 0x08004196:loc_8004196
  08004138  012C              CMP     R4, #1
  0800413A  C0F28B80          BLT.W   locret_8004254  ; XREF OUT: 0x08004254:locret_8004254
  0800413E  DFF82C8E          LDR.W   R8, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
loc_8004142:
  ; XREF IN: 0x08004194(Code_Near_Jump)
  08004142  4678              LDRB    R6, [R0,#1]
  08004144  9619              ADDS    R6, R2, R6
  08004146  5FFA86F9          UXTB.W  R9, R6
  0800414A  9E46              MOV     LR, R3
  0800414C  1646              MOV     R6, R2
  0800414E  4A45              CMP     R2, R9
  08004150  BFBF              ITTTT LT
  08004152  C825              MOVLT   R5, #0xC8
  08004154  01EB0807          ADDLT.W R7, R1, R8
  08004158  05FB0675          MLALT.W R5, R5, R6, R7
  0800415C  4E45              CMPLT   R6, R9
  0800415E  15DA              BGE     loc_800418C  ; XREF OUT: 0x0800418C:loc_800418C
loc_8004160:
  ; XREF IN: 0x0800418A(Code_Near_Jump)
  08004160  102E              CMP     R6, #0x10
  08004162  38BF              IT CC
  08004164  C829              CMPCC   R1, #0xC8
  08004166  09D2              BCS     loc_800417C  ; XREF OUT: 0x0800417C:loc_800417C
  08004168  2F78              LDRB    R7, [R5]
  0800416A  1FFA8EFA          UXTH.W  R10, LR
  0800416E  D0F804B0          LDR.W   R11, [R0,#4]
  08004172  1AF80BA0          LDRB.W  R10, [R10,R11]
  08004176  4AEA0707          ORR.W   R7, R10, R7
  0800417A  2F70              STRB    R7, [R5]
loc_800417C:
  ; XREF IN: 0x08004166(Code_Near_Jump)
  0800417C  A644              ADD     LR, R4
  0800417E  1FFA8EFE          UXTH.W  LR, LR
  08004182  761C              ADDS    R6, R6, #1
  08004184  05F2C805          ADDW    R5, R5, #0xC8
  08004188  4E45              CMP     R6, R9
  0800418A  E9DB              BLT     loc_8004160  ; XREF OUT: 0x08004160:loc_8004160
loc_800418C:
  ; XREF IN: 0x0800415E(Code_Near_Jump)
  0800418C  5B1C              ADDS    R3, R3, #1
  0800418E  491C              ADDS    R1, R1, #1
  08004190  A342              CMP     R3, R4
  08004192  5FDA              BGE     locret_8004254  ; XREF OUT: 0x08004254:locret_8004254
  08004194  D5E7              B       loc_8004142  ; XREF OUT: 0x08004142:loc_8004142
loc_8004196:
  ; XREF IN: 0x08004136(Code_Near_Jump)
  08004196  012B              CMP     R3, #1
  08004198  2ED1              BNE     loc_80041F8  ; XREF OUT: 0x080041F8:loc_80041F8
  0800419A  0023              MOVS    R3, #0
  0800419C  012C              CMP     R4, #1
  0800419E  59DB              BLT     locret_8004254  ; XREF OUT: 0x08004254:locret_8004254
  080041A0  DFF8C88D          LDR.W   R8, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
loc_80041A4:
  ; XREF IN: 0x080041F6(Code_Near_Jump)
  080041A4  4678              LDRB    R6, [R0,#1]
  080041A6  9619              ADDS    R6, R2, R6
  080041A8  5FFA86F9          UXTB.W  R9, R6
  080041AC  9E46              MOV     LR, R3
  080041AE  1646              MOV     R6, R2
  080041B0  4A45              CMP     R2, R9
  080041B2  BFBF              ITTTT LT
  080041B4  C825              MOVLT   R5, #0xC8
  080041B6  01EB0807          ADDLT.W R7, R1, R8
  080041BA  05FB0675          MLALT.W R5, R5, R6, R7
  080041BE  4E45              CMPLT   R6, R9
  080041C0  15DA              BGE     loc_80041EE  ; XREF OUT: 0x080041EE:loc_80041EE
loc_80041C2:
  ; XREF IN: 0x080041EC(Code_Near_Jump)
  080041C2  102E              CMP     R6, #0x10
  080041C4  38BF              IT CC
  080041C6  C829              CMPCC   R1, #0xC8
  080041C8  09D2              BCS     loc_80041DE  ; XREF OUT: 0x080041DE:loc_80041DE
  080041CA  2F78              LDRB    R7, [R5]
  080041CC  1FFA8EFA          UXTH.W  R10, LR
  080041D0  D0F804B0          LDR.W   R11, [R0,#4]
  080041D4  1AF80BA0          LDRB.W  R10, [R10,R11]
  080041D8  8AEA0707          EOR.W   R7, R10, R7
  080041DC  2F70              STRB    R7, [R5]
loc_80041DE:
  ; XREF IN: 0x080041C8(Code_Near_Jump)
  080041DE  A644              ADD     LR, R4
  080041E0  1FFA8EFE          UXTH.W  LR, LR
  080041E4  761C              ADDS    R6, R6, #1
  080041E6  05F2C805          ADDW    R5, R5, #0xC8
  080041EA  4E45              CMP     R6, R9
  080041EC  E9DB              BLT     loc_80041C2  ; XREF OUT: 0x080041C2:loc_80041C2
loc_80041EE:
  ; XREF IN: 0x080041C0(Code_Near_Jump)
  080041EE  5B1C              ADDS    R3, R3, #1
  080041F0  491C              ADDS    R1, R1, #1
  080041F2  A342              CMP     R3, R4
  080041F4  2EDA              BGE     locret_8004254  ; XREF OUT: 0x08004254:locret_8004254
  080041F6  D5E7              B       loc_80041A4  ; XREF OUT: 0x080041A4:loc_80041A4
loc_80041F8:
  ; XREF IN: 0x08004198(Code_Near_Jump)
  080041F8  0023              MOVS    R3, #0
  080041FA  012C              CMP     R4, #1
  080041FC  2ADB              BLT     locret_8004254  ; XREF OUT: 0x08004254:locret_8004254
  080041FE  DFF86C8D          LDR.W   R8, =unk_20000008  ; XREF OUT: 0x08004F6C:off_8004F6C, 0x20000008:unk_20000008
loc_8004202:
  ; XREF IN: 0x08004252(Code_Near_Jump)
  08004202  4678              LDRB    R6, [R0,#1]
  08004204  9619              ADDS    R6, R2, R6
  08004206  5FFA86F9          UXTB.W  R9, R6
  0800420A  9E46              MOV     LR, R3
  0800420C  1646              MOV     R6, R2
  0800420E  4A45              CMP     R2, R9
  08004210  BFBF              ITTTT LT
  08004212  C825              MOVLT   R5, #0xC8
  08004214  01EB0807          ADDLT.W R7, R1, R8
  08004218  05FB0675          MLALT.W R5, R5, R6, R7
  0800421C  4E45              CMPLT   R6, R9
  0800421E  15DA              BGE     loc_800424C  ; XREF OUT: 0x0800424C:loc_800424C
loc_8004220:
  ; XREF IN: 0x0800424A(Code_Near_Jump)
  08004220  102E              CMP     R6, #0x10
  08004222  38BF              IT CC
  08004224  C829              CMPCC   R1, #0xC8
  08004226  09D2              BCS     loc_800423C  ; XREF OUT: 0x0800423C:loc_800423C
  08004228  2F78              LDRB    R7, [R5]
  0800422A  1FFA8EFA          UXTH.W  R10, LR
  0800422E  D0F804B0          LDR.W   R11, [R0,#4]
  08004232  1AF80BA0          LDRB.W  R10, [R10,R11]
  08004236  0AEA0707          AND.W   R7, R10, R7
  0800423A  2F70              STRB    R7, [R5]
loc_800423C:
  ; XREF IN: 0x08004226(Code_Near_Jump)
  0800423C  A644              ADD     LR, R4
  0800423E  1FFA8EFE          UXTH.W  LR, LR
  08004242  761C              ADDS    R6, R6, #1
  08004244  05F2C805          ADDW    R5, R5, #0xC8
  08004248  4E45              CMP     R6, R9
  0800424A  E9DB              BLT     loc_8004220  ; XREF OUT: 0x08004220:loc_8004220
loc_800424C:
  ; XREF IN: 0x0800421E(Code_Near_Jump)
  0800424C  5B1C              ADDS    R3, R3, #1
  0800424E  491C              ADDS    R1, R1, #1
  08004250  A342              CMP     R3, R4
  08004252  D6DB              BLT     loc_8004202  ; XREF OUT: 0x08004202:loc_8004202
locret_8004254:
  ; XREF IN: 0x0800413A(Code_Near_Jump), 0x08004192(Code_Near_Jump), 0x0800419E(Code_Near_Jump), 0x080041F4(Code_Near_Jump), 0x080041FC(Code_Near_Jump)
  08004254  BDE8F08F          POP.W   {R4-R11,PC}
