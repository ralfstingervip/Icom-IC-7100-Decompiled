; ============================================================================
; Function: sub_802E524
; Address:  0x0802E524 - 0x0802E702 (size=478 bytes, chunks=1)
; Callers (1):
;   <- 0x08041B70 (sub_8041A7A) [Code_Near_Call]
; Callees (4):
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0802F0F0 (sub_802F002) [Code_Near_Jump]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x0800553A (sub_8005496) [Code_Near_Jump]
; ============================================================================

sub_802E524:
  ; XREF IN: 0x08041B70(Code_Near_Call)
  0802E524  2DE9FE4F          PUSH.W  {R1-R11,LR}
  0802E528  0446              MOV     R4, R0
  0802E52A  0D46              MOV     R5, R1
  0802E52C  0C99              LDR     R1, [SP,#0x30+arg_0]
  0802E52E  0D98              LDR     R0, [SP,#0x30+arg_4]
  0802E530  1646              MOV     R6, R2
  0802E532  112A              CMP     R2, #0x11
  0802E534  24BF              ITT CS
  0802E536  1026              MOVCS   R6, #0x10
  0802E538  1022              MOVCS   R2, #0x10
  0802E53A  0123              MOVS    R3, #1
  0802E53C  8DF80430          STRB.W  R3, [SP,#0x30+var_2C]
  0802E540  9A46              MOV     R10, R3
  0802E542  0023              MOVS    R3, #0
  0802E544  0093              STR     R3, [SP,#0x30+var_30]
  0802E546  D046              MOV     R8, R10
  0802E548  4FF00209          MOV.W   R9, #2
  0802E54C  0327              MOVS    R7, #3
  0802E54E  9B46              MOV     R11, R3
  0802E550  9DF80830          LDRB.W  R3, [SP,#0x30+var_28]
  0802E554  012B              CMP     R3, #1
  0802E556  34D1              BNE     loc_802E5C2  ; XREF OUT: 0x0802E5C2:loc_802E5C2
  0802E558  B1BB              CBNZ    R1, loc_802E5C8  ; XREF OUT: 0x0802E5C8:loc_802E5C8
  0802E55A  0026              MOVS    R6, #0
  0802E55C  6AB3              CBZ     R2, loc_802E5BA  ; XREF OUT: 0x0802E5BA:loc_802E5BA
  0802E55E  511E              SUBS    R1, R2, #1
  0802E560  4B10              ASRS    R3, R1, #1
  0802E562  01EB9373          ADD.W   R3, R1, R3,LSR#30
  0802E566  9B10              ASRS    R3, R3, #2
  0802E568  521E              SUBS    R2, R2, #1
  0802E56A  A2EB8302          SUB.W   R2, R2, R3,LSL#2
  0802E56E  D2B2              UXTB    R2, R2
  0802E570  0092              STR     R2, [SP,#0x30+var_30]
  0802E572  5A1C              ADDS    R2, R3, #1
  0802E574  5310              ASRS    R3, R2, #1
  0802E576  02EB9373          ADD.W   R3, R2, R3,LSR#30
  0802E57A  9B10              ASRS    R3, R3, #2
  0802E57C  A2EB8301          SUB.W   R1, R2, R3,LSL#2
  0802E580  5FFA81F8          UXTB.W  R8, R1
  0802E584  08F10102          ADD.W   R2, R8, #1
  0802E588  5310              ASRS    R3, R2, #1
  0802E58A  02EB9373          ADD.W   R3, R2, R3,LSR#30
  0802E58E  9B10              ASRS    R3, R3, #2
  0802E590  A2EB8301          SUB.W   R1, R2, R3,LSL#2
  0802E594  5FFA81F9          UXTB.W  R9, R1
  0802E598  09F10102          ADD.W   R2, R9, #1
  0802E59C  5310              ASRS    R3, R2, #1
  0802E59E  02EB9373          ADD.W   R3, R2, R3,LSR#30
  0802E5A2  9B10              ASRS    R3, R3, #2
  0802E5A4  A2EB8301          SUB.W   R1, R2, R3,LSL#2
  0802E5A8  CFB2              UXTB    R7, R1
  0802E5AA  7A1C              ADDS    R2, R7, #1
  0802E5AC  5310              ASRS    R3, R2, #1
  0802E5AE  02EB9373          ADD.W   R3, R2, R3,LSR#30
  0802E5B2  9B10              ASRS    R3, R3, #2
  0802E5B4  A2EB830B          SUB.W   R11, R2, R3,LSL#2
  0802E5B8  00E0              B       loc_802E5BC  ; XREF OUT: 0x0802E5BC:loc_802E5BC
loc_802E5BA:
  ; XREF IN: 0x0802E55C(Code_Near_Jump)
  0802E5BA  B246              MOV     R10, R6
loc_802E5BC:
  ; XREF IN: 0x0802E5B8(Code_Near_Jump)
  0802E5BC  18B3              CBZ     R0, loc_802E606  ; XREF OUT: 0x0802E606:loc_802E606
  0802E5BE  1026              MOVS    R6, #0x10
  0802E5C0  21E0              B       loc_802E606  ; XREF OUT: 0x0802E606:loc_802E606
loc_802E5C2:
  ; XREF IN: 0x0802E556(Code_Near_Jump)
  0802E5C2  9DF80830          LDRB.W  R3, [SP,#0x30+var_28]
  0802E5C6  CBB1              CBZ     R3, loc_802E5FC  ; XREF OUT: 0x0802E5FC:loc_802E5FC
loc_802E5C8:
  ; XREF IN: 0x0802E558(Code_Near_Jump)
  0802E5C8  5AB1              CBZ     R2, loc_802E5E2  ; XREF OUT: 0x0802E5E2:loc_802E5E2
  0802E5CA  9DF80820          LDRB.W  R2, [SP,#0x30+var_28]
  0802E5CE  032A              CMP     R2, #3
  0802E5D0  05D1              BNE     loc_802E5DE  ; XREF OUT: 0x0802E5DE:loc_802E5DE
  0802E5D2  F61D              ADDS    R6, R6, #7
  0802E5D4  F6B2              UXTB    R6, R6
  0802E5D6  102E              CMP     R6, #0x10
  0802E5D8  08D3              BCC     loc_802E5EC  ; XREF OUT: 0x0802E5EC:loc_802E5EC
  0802E5DA  103E              SUBS    R6, #0x10
  0802E5DC  06E0              B       loc_802E5EC  ; XREF OUT: 0x0802E5EC:loc_802E5EC
loc_802E5DE:
  ; XREF IN: 0x0802E5D0(Code_Near_Jump)
  0802E5DE  761E              SUBS    R6, R6, #1
  0802E5E0  09E0              B       loc_802E5F6  ; XREF OUT: 0x0802E5F6:loc_802E5F6
loc_802E5E2:
  ; XREF IN: 0x0802E5C8(Code_Near_Jump)
  0802E5E2  DA46              MOV     R10, R11
  0802E5E4  9DF80820          LDRB.W  R2, [SP,#0x30+var_28]
  0802E5E8  032A              CMP     R2, #3
  0802E5EA  04D1              BNE     loc_802E5F6  ; XREF OUT: 0x0802E5F6:loc_802E5F6
loc_802E5EC:
  ; XREF IN: 0x0802E5D8(Code_Near_Jump), 0x0802E5DC(Code_Near_Jump)
  0802E5EC  B846              MOV     R8, R7
  0802E5EE  D946              MOV     R9, R11
  0802E5F0  0127              MOVS    R7, #1
  0802E5F2  4FF0020B          MOV.W   R11, #2
loc_802E5F6:
  ; XREF IN: 0x0802E5E0(Code_Near_Jump), 0x0802E5EA(Code_Near_Jump)
  0802E5F6  20B1              CBZ     R0, loc_802E602  ; XREF OUT: 0x0802E602:loc_802E602
  0802E5F8  1026              MOVS    R6, #0x10
  0802E5FA  02E0              B       loc_802E602  ; XREF OUT: 0x0802E602:loc_802E602
loc_802E5FC:
  ; XREF IN: 0x0802E5C6(Code_Near_Jump)
  0802E5FC  8DF804B0          STRB.W  R11, [SP,#0x30+var_2C]
  0802E600  DA46              MOV     R10, R11
loc_802E602:
  ; XREF IN: 0x0802E5F6(Code_Near_Jump), 0x0802E5FA(Code_Near_Jump)
  0802E602  0029              CMP     R1, #0
  0802E604  51D1              BNE     loc_802E6AA  ; XREF OUT: 0x0802E6AA:loc_802E6AA
loc_802E606:
  ; XREF IN: 0x0802E5BC(Code_Near_Jump), 0x0802E5C0(Code_Near_Jump)
  0802E606  0023              MOVS    R3, #0
  0802E608  2A46              MOV     R2, R5
  0802E60A  2146              MOV     R1, R4
  0802E60C  0098              LDR     R0, [SP,#0x30+var_30]
  0802E60E  0FF2DC3C          ADR.W   R12, unk_802E9EC  ; XREF OUT: 0x0802E9EC:unk_802E9EC
  0802E612  0CEBC000          ADD.W   R0, R12, R0,LSL#3
  0802E616  D5F7BEFF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E61A  BAF1000F          CMP.W   R10, #0
  0802E61E  09D0              BEQ     loc_802E634  ; XREF OUT: 0x0802E634:loc_802E634
  0802E620  0023              MOVS    R3, #0
  0802E622  2A46              MOV     R2, R5
  0802E624  2146              MOV     R1, R4
  0802E626  F6B2              UXTB    R6, R6
  0802E628  0FF2E030          ADR.W   R0, unk_802EA0C  ; XREF OUT: 0x0802EA0C:unk_802EA0C
  0802E62C  00EBC600          ADD.W   R0, R0, R6,LSL#3
  0802E630  D5F7B1FF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_802E634:
  ; XREF IN: 0x0802E61E(Code_Near_Jump)
  0802E634  9DF80400          LDRB.W  R0, [SP,#0x30+var_2C]
  0802E638  0028              CMP     R0, #0
  0802E63A  60D0              BEQ     loc_802E6FE  ; XREF OUT: 0x0802E6FE:loc_802E6FE
  0802E63C  0FF2C400          ADR.W   R0, unk_802E704  ; XREF OUT: 0x0802E704:unk_802E704
  0802E640  0099              LDR     R1, [SP,#0x30+var_30]
  0802E642  00EBC106          ADD.W   R6, R0, R1,LSL#3
  0802E646  0FF26C4A          ADR.W   R10, unk_802EAB4  ; XREF OUT: 0x0802EAB4:unk_802EAB4
  0802E64A  0023              MOVS    R3, #0
  0802E64C  7178              LDRB    R1, [R6,#1]
  0802E64E  4A19              ADDS    R2, R1, R5
  0802E650  D2B2              UXTB    R2, R2
  0802E652  0099              LDR     R1, [SP,#0x30+var_30]
  0802E654  10F83100          LDRB.W  R0, [R0,R1,LSL#3]
  0802E658  0119              ADDS    R1, R0, R4
  0802E65A  C9B2              UXTB    R1, R1
  0802E65C  0AEBC800          ADD.W   R0, R10, R8,LSL#3
  0802E660  D5F799FF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E664  0023              MOVS    R3, #0
  0802E666  F078              LDRB    R0, [R6,#3]
  0802E668  4219              ADDS    R2, R0, R5
  0802E66A  D2B2              UXTB    R2, R2
  0802E66C  B078              LDRB    R0, [R6,#2]
  0802E66E  0119              ADDS    R1, R0, R4
  0802E670  C9B2              UXTB    R1, R1
  0802E672  0AEBC900          ADD.W   R0, R10, R9,LSL#3
  0802E676  D5F78EFF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E67A  0023              MOVS    R3, #0
  0802E67C  7079              LDRB    R0, [R6,#5]
  0802E67E  4219              ADDS    R2, R0, R5
  0802E680  D2B2              UXTB    R2, R2
  0802E682  3079              LDRB    R0, [R6,#4]
  0802E684  0119              ADDS    R1, R0, R4
  0802E686  C9B2              UXTB    R1, R1
  0802E688  0AEBC700          ADD.W   R0, R10, R7,LSL#3
  0802E68C  D5F783FF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E690  0023              MOVS    R3, #0
  0802E692  F079              LDRB    R0, [R6,#7]
  0802E694  4219              ADDS    R2, R0, R5
  0802E696  D2B2              UXTB    R2, R2
  0802E698  B079              LDRB    R0, [R6,#6]
  0802E69A  0119              ADDS    R1, R0, R4
  0802E69C  C9B2              UXTB    R1, R1
  0802E69E  5FFA8BF4          UXTB.W  R4, R11
  0802E6A2  0AEBC400          ADD.W   R0, R10, R4,LSL#3
  0802E6A6  00F023BD          B.W     loc_802F0F0  ; XREF OUT: 0x0802F0F0:loc_802F0F0
loc_802E6AA:
  ; XREF IN: 0x0802E604(Code_Near_Jump)
  0802E6AA  0023              MOVS    R3, #0
  0802E6AC  2A46              MOV     R2, R5
  0802E6AE  2146              MOV     R1, R4
  0802E6B0  0FF27000          ADR.W   R0, unk_802E724  ; XREF OUT: 0x0802E724:unk_802E724
  0802E6B4  D5F76FFF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E6B8  BAF1000F          CMP.W   R10, #0
  0802E6BC  09D0              BEQ     loc_802E6D2  ; XREF OUT: 0x0802E6D2:loc_802E6D2
  0802E6BE  0023              MOVS    R3, #0
  0802E6C0  2A46              MOV     R2, R5
  0802E6C2  2146              MOV     R1, R4
  0802E6C4  F6B2              UXTB    R6, R6
  0802E6C6  0FF26400          ADR.W   R0, unk_802E72C  ; XREF OUT: 0x0802E72C:unk_802E72C
  0802E6CA  00EBC600          ADD.W   R0, R0, R6,LSL#3
  0802E6CE  D5F762FF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_802E6D2:
  ; XREF IN: 0x0802E6BC(Code_Near_Jump)
  0802E6D2  9DF80400          LDRB.W  R0, [SP,#0x30+var_2C]
  0802E6D6  90B1              CBZ     R0, loc_802E6FE  ; XREF OUT: 0x0802E6FE:loc_802E6FE
  0802E6D8  241D              ADDS    R4, R4, #4
  0802E6DA  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0802E6DE  0228              CMP     R0, #2
  0802E6E0  18BF              IT NE
  0802E6E2  0A35              ADDNE   R5, #0xA
  0802E6E4  0323              MOVS    R3, #3
  0802E6E6  0722              MOVS    R2, #7
  0802E6E8  E9B2              UXTB    R1, R5
  0802E6EA  E0B2              UXTB    R0, R4
  0802E6EC  01F0B7FC          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0802E6F0  0023              MOVS    R3, #0
  0802E6F2  EAB2              UXTB    R2, R5
  0802E6F4  E1B2              UXTB    R1, R4
  0802E6F6  0FF2BC00          ADR.W   R0, unk_802E7B4  ; XREF OUT: 0x0802E7B4:unk_802E7B4
  0802E6FA  00F0F9BC          B.W     loc_802F0F0  ; XREF OUT: 0x0802F0F0:loc_802F0F0
loc_802E6FE:
  ; XREF IN: 0x0802E63A(Code_Near_Jump), 0x0802E6D6(Code_Near_Jump)
  0802E6FE  D6F71CBF          B.W     loc_800553A  ; XREF OUT: 0x0800553A:loc_800553A
