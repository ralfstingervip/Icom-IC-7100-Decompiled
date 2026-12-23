; ============================================================================
; Function: sub_803B1EC
; Address:  0x0803B1EC - 0x0803B280 (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0x080582B2 (sub_8058200) [Code_Near_Call]
; Callees (2):
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0802E3E8 (sub_802E3E8) [Code_Near_Call]
; ============================================================================

sub_803B1EC:
  ; XREF IN: 0x080582B2(Code_Near_Call)
  0803B1EC  2DE9F043          PUSH.W  {R4-R9,LR}
  0803B1F0  85B0              SUB     SP, SP, #0x14
  0803B1F2  0446              MOV     R4, R0
  0803B1F4  0D46              MOV     R5, R1
  0803B1F6  0026              MOVS    R6, #0
  0803B1F8  002C              CMP     R4, #0
  0803B1FA  1EBF              ITTT NE
  0803B1FC  002D              CMPNE   R5, #0
  0803B1FE  6968              LDRNE   R1, [R5,#4]
  0803B200  0029              CMPNE   R1, #0
  0803B202  3AD0              BEQ     loc_803B27A  ; XREF OUT: 0x0803B27A:loc_803B27A
  0803B204  287A              LDRB    R0, [R5,#8]
  0803B206  0828              CMP     R0, #8
  0803B208  37D1              BNE     loc_803B27A  ; XREF OUT: 0x0803B27A:loc_803B27A
  0803B20A  0322              MOVS    R2, #3
  0803B20C  00A8              ADD     R0, SP, #0x30+var_30
  0803B20E  F5F73BFA          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803B212  00AF              ADD     R7, SP, #0x30+var_30
  0803B214  2E20              MOVS    R0, #0x2E ; '.'
  0803B216  F870              STRB    R0, [R7,#0x30+var_2D]
  0803B218  0322              MOVS    R2, #3
  0803B21A  6868              LDR     R0, [R5,#4]
  0803B21C  C11C              ADDS    R1, R0, #3
  0803B21E  01A8              ADD     R0, SP, #0x30+var_2C
  0803B220  F5F732FA          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803B224  2E20              MOVS    R0, #0x2E ; '.'
  0803B226  F871              STRB    R0, [R7,#0x30+var_29]
  0803B228  0322              MOVS    R2, #3
  0803B22A  6868              LDR     R0, [R5,#4]
  0803B22C  811D              ADDS    R1, R0, #6
  0803B22E  02A8              ADD     R0, SP, #0x30+var_28
  0803B230  F5F72AFA          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803B234  287A              LDRB    R0, [R5,#8]
  0803B236  871C              ADDS    R7, R0, #2
  0803B238  FFB2              UXTB    R7, R7
  0803B23A  B046              MOV     R8, R6
  0803B23C  012F              CMP     R7, #1
  0803B23E  1CDB              BLT     loc_803B27A  ; XREF OUT: 0x0803B27A:loc_803B27A
  0803B240  0DF10009          ADD.W   R9, SP, #0x30+var_30
loc_803B244:
  ; XREF IN: 0x0803B278(Code_Near_Jump)
  0803B244  6278              LDRB    R2, [R4,#1]
  0803B246  2078              LDRB    R0, [R4]
  0803B248  A97A              LDRB    R1, [R5,#0xA]
  0803B24A  0931              ADDS    R1, #9
  0803B24C  08FB0100          MLA.W   R0, R8, R1, R0
  0803B250  F6B2              UXTB    R6, R6
  0803B252  C6EBC601          RSB.W   R1, R6, R6,LSL#3
  0803B256  411A              SUBS    R1, R0, R1
  0803B258  C9B2              UXTB    R1, R1
  0803B25A  99F80000          LDRB.W  R0, [R9]
  0803B25E  F3F7C3F8          BL      sub_802E3E8  ; XREF OUT: 0x0802E3E8:sub_802E3E8
  0803B262  B8F1030F          CMP.W   R8, #3
  0803B266  14BF              ITE NE
  0803B268  B8F1070F          CMPNE.W R8, #7
  0803B26C  761C              ADDEQ   R6, R6, #1
  0803B26E  08F10108          ADD.W   R8, R8, #1
  0803B272  09F10109          ADD.W   R9, R9, #1
  0803B276  B845              CMP     R8, R7
  0803B278  E4DB              BLT     loc_803B244  ; XREF OUT: 0x0803B244:loc_803B244
loc_803B27A:
  ; XREF IN: 0x0803B202(Code_Near_Jump), 0x0803B208(Code_Near_Jump), 0x0803B23E(Code_Near_Jump)
  0803B27A  05B0              ADD     SP, SP, #0x14
  0803B27C  BDE8F083          POP.W   {R4-R9,PC}
