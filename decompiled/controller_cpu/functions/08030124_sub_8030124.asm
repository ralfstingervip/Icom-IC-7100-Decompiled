; ============================================================================
; Function: sub_8030124
; Address:  0x08030124 - 0x0803024E (size=298 bytes, chunks=1)
; Callers (1):
;   <- 0x0803046E (sub_80303B0) [Code_Near_Jump]
; Callees (5):
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Jump]
;   -> 0x0802F0F2 (sub_802F002) [Code_Near_Jump]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
; ============================================================================

sub_8030124:
  ; XREF IN: 0x0803046E(Code_Near_Jump)
  08030124  2DE9F84F          PUSH.W  {R3-R11,LR}
  08030128  0546              MOV     R5, R0
  0803012A  0F46              MOV     R7, R1
  0803012C  501E              SUBS    R0, R2, #1
  0803012E  04D0              BEQ     loc_803013A  ; XREF OUT: 0x0803013A:loc_803013A
  08030130  401E              SUBS    R0, R0, #1
  08030132  0128              CMP     R0, #1
  08030134  1CD9              BLS     loc_8030170  ; XREF OUT: 0x08030170:loc_8030170
  08030136  BDE8F18F          POP.W   {R0,R4-R11,PC}
loc_803013A:
  ; XREF IN: 0x0803012E(Code_Near_Jump)
  0803013A  EC1E              SUBS    R4, R5, #3
  0803013C  FE1E              SUBS    R6, R7, #3
  0803013E  0023              MOVS    R3, #0
  08030140  F2B2              UXTB    R2, R6
  08030142  E1B2              UXTB    R1, R4
  08030144  0FF20810          ADR.W   R0, unk_8030250  ; XREF OUT: 0x08030250:unk_8030250
  08030148  D4F725FA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803014C  0523              MOVS    R3, #5
  0803014E  0322              MOVS    R2, #3
  08030150  711C              ADDS    R1, R6, #1
  08030152  C9B2              UXTB    R1, R1
  08030154  A01C              ADDS    R0, R4, #2
  08030156  C0B2              UXTB    R0, R0
  08030158  FFF781FF          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0803015C  0323              MOVS    R3, #3
  0803015E  0522              MOVS    R2, #5
  08030160  791E              SUBS    R1, R7, #1
  08030162  C9B2              UXTB    R1, R1
  08030164  A81E              SUBS    R0, R5, #2
  08030166  C0B2              UXTB    R0, R0
  08030168  01B0              ADD     SP, SP, #4
  0803016A  BDE8F04F          POP.W   {R4-R11,LR}
  0803016E  76E7              B       sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
loc_8030170:
  ; XREF IN: 0x08030134(Code_Near_Jump)
  08030170  072D              CMP     R5, #7
  08030172  2CBF              ITE CS
  08030174  A81F              SUBCS   R0, R5, #6
  08030176  0020              MOVCC   R0, #0
  08030178  052F              CMP     R7, #5
  0803017A  2CBF              ITE CS
  0803017C  391F              SUBCS   R1, R7, #4
  0803017E  0021              MOVCC   R1, #0
  08030180  4E1C              ADDS    R6, R1, #1
  08030182  441C              ADDS    R4, R0, #1
  08030184  1D46              MOV     R5, R3
  08030186  0FF2D007          ADR.W   R7, unk_8030258  ; XREF OUT: 0x08030258:unk_8030258
  0803018A  4FF00A08          MOV.W   R8, #0xA
  0803018E  4FF0640A          MOV.W   R10, #0x64 ; 'd'
  08030192  022A              CMP     R2, #2
  08030194  35D1              BNE     loc_8030202  ; XREF OUT: 0x08030202:loc_8030202
  08030196  8146              MOV     R9, R0
  08030198  8B46              MOV     R11, R1
  0803019A  95FBFAF2          SDIV.W  R2, R5, R10
  0803019E  0AFB1252          MLS.W   R2, R10, R2, R5
  080301A2  92FBF8FA          SDIV.W  R10, R2, R8
  080301A6  5FFA8AFA          UXTB.W  R10, R10
  080301AA  0223              MOVS    R3, #2
  080301AC  CAB2              UXTB    R2, R1
  080301AE  C1B2              UXTB    R1, R0
  080301B0  0FF2F400          ADR.W   R0, unk_80302A8  ; XREF OUT: 0x080302A8:unk_80302A8
  080301B4  00EBCA00          ADD.W   R0, R0, R10,LSL#3
  080301B8  D4F7EDF9          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  080301BC  0023              MOVS    R3, #0
  080301BE  F2B2              UXTB    R2, R6
  080301C0  E1B2              UXTB    R1, R4
  080301C2  07EBCA00          ADD.W   R0, R7, R10,LSL#3
  080301C6  D4F7E6F9          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  080301CA  95FBF8F0          SDIV.W  R0, R5, R8
  080301CE  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080301D2  A5EB4105          SUB.W   R5, R5, R1,LSL#1
  080301D6  EDB2              UXTB    R5, R5
  080301D8  0223              MOVS    R3, #2
  080301DA  5FFA8BF2          UXTB.W  R2, R11
  080301DE  09F10701          ADD.W   R1, R9, #7
  080301E2  C9B2              UXTB    R1, R1
  080301E4  0FF21010          ADR.W   R0, unk_80302F8  ; XREF OUT: 0x080302F8:unk_80302F8
  080301E8  00EBC500          ADD.W   R0, R0, R5,LSL#3
  080301EC  D4F7D3F9          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  080301F0  0023              MOVS    R3, #0
  080301F2  F2B2              UXTB    R2, R6
  080301F4  A11D              ADDS    R1, R4, #6
  080301F6  C9B2              UXTB    R1, R1
  080301F8  07EBC500          ADD.W   R0, R7, R5,LSL#3
  080301FC  01B0              ADD     SP, SP, #4
  080301FE  FEF778BF          B.W     loc_802F0F2  ; XREF OUT: 0x0802F0F2:loc_802F0F2
loc_8030202:
  ; XREF IN: 0x08030194(Code_Near_Jump)
  08030202  0022              MOVS    R2, #0
  08030204  0092              STR     R2, [SP,#0x28+var_28]
  08030206  0923              MOVS    R3, #9
  08030208  0D22              MOVS    R2, #0xD
  0803020A  C9B2              UXTB    R1, R1
  0803020C  C0B2              UXTB    R0, R0
  0803020E  FFF7EBFC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08030212  0123              MOVS    R3, #1
  08030214  F2B2              UXTB    R2, R6
  08030216  E1B2              UXTB    R1, R4
  08030218  95FBFAF0          SDIV.W  R0, R5, R10
  0803021C  0AFB1050          MLS.W   R0, R10, R0, R5
  08030220  90FBF8F0          SDIV.W  R0, R0, R8
  08030224  C0B2              UXTB    R0, R0
  08030226  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803022A  D4F7B4F9          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803022E  0123              MOVS    R3, #1
  08030230  F2B2              UXTB    R2, R6
  08030232  A11D              ADDS    R1, R4, #6
  08030234  C9B2              UXTB    R1, R1
  08030236  95FBF8F0          SDIV.W  R0, R5, R8
  0803023A  00EB8004          ADD.W   R4, R0, R0,LSL#2
  0803023E  A5EB4400          SUB.W   R0, R5, R4,LSL#1
  08030242  C0B2              UXTB    R0, R0
  08030244  07EBC000          ADD.W   R0, R7, R0,LSL#3
  08030248  01B0              ADD     SP, SP, #4
  0803024A  FEF752BF          B.W     loc_802F0F2  ; XREF OUT: 0x0802F0F2:loc_802F0F2
