; ============================================================================
; Function: sub_802E7BC
; Address:  0x0802E7BC - 0x0802E9CA (size=526 bytes, chunks=1)
; Callers (6):
;   <- 0x080387AC (sub_8036142) [Code_Near_Call]
;   <- 0x0803F30E (sub_803EEA4) [Code_Near_Call]
;   <- 0x0803F886 (sub_803F45C) [Code_Near_Call]
;   <- 0x0803FD26 (sub_803F890) [Code_Near_Call]
;   <- 0x080400E4 (sub_803FD7C) [Code_Near_Call]
;   <- 0x0805FD22 (sub_805FAA0) [Code_Near_Call]
; Callees (2):
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x08004D7E (sub_8004BA0) [Code_Near_Jump]
; ============================================================================

sub_802E7BC:
  ; XREF IN: 0x080387AC(Code_Near_Call), 0x0803F30E(Code_Near_Call), 0x0803F886(Code_Near_Call), 0x0803FD26(Code_Near_Call), 0x080400E4(Code_Near_Call), 0x0805FD22(Code_Near_Call)
  0802E7BC  2DE9F04F          PUSH.W  {R4-R11,LR}
  0802E7C0  89B0              SUB     SP, SP, #0x24
  0802E7C2  0446              MOV     R4, R0
  0802E7C4  0D46              MOV     R5, R1
  0802E7C6  1298              LDR     R0, [SP,#0x24+arg_0]
  0802E7C8  1399              LDR     R1, [SP,#0x24+arg_4]
  0802E7CA  01AF              ADD     R7, SP, #4
  0802E7CC  0FF2FC16          ADR.W   R6, unk_802E9CC  ; XREF OUT: 0x0802E9CC:unk_802E9CC
  0802E7D0  B6E8005F          LDM.W   R6!, {R8-R12,LR}  ; XREF OUT: 0x0802E9CC:unk_802E9CC
  0802E7D4  A7E8005F          STM.W   R7!, {R8-R12,LR}
  0802E7D8  B6E80050          LDM.W   R6!, {R12,LR}  ; XREF OUT: 0x0802E9E4:unk_802E9E4
  0802E7DC  A7E80050          STM.W   R7!, {R12,LR}
  0802E7E0  1646              MOV     R6, R2
  0802E7E2  112A              CMP     R2, #0x11
  0802E7E4  24BF              ITT CS
  0802E7E6  1026              MOVCS   R6, #0x10
  0802E7E8  1022              MOVCS   R2, #0x10
  0802E7EA  0127              MOVS    R7, #1
  0802E7EC  8DF80170          STRB.W  R7, [SP,#0x24+var_23]
  0802E7F0  8DF80070          STRB.W  R7, [SP,#0x24+var_24]
  0802E7F4  4FF00208          MOV.W   R8, #2
  0802E7F8  4FF00309          MOV.W   R9, #3
  0802E7FC  4FF0000A          MOV.W   R10, #0
  0802E800  5B1E              SUBS    R3, R3, #1
  0802E802  012B              CMP     R3, #1
  0802E804  18BF              IT NE
  0802E806  052B              CMPNE   R3, #5
  0802E808  03D0              BEQ     loc_802E812  ; XREF OUT: 0x0802E812:loc_802E812
  0802E80A  092B              CMP     R3, #9
  0802E80C  18BF              IT NE
  0802E80E  0D2B              CMPNE   R3, #0xD
  0802E810  08D1              BNE     loc_802E824  ; XREF OUT: 0x0802E824:loc_802E824
loc_802E812:
  ; XREF IN: 0x0802E808(Code_Near_Jump)
  0802E812  CB46              MOV     R11, R9
  0802E814  012B              CMP     R3, #1
  0802E816  22D0              BEQ     loc_802E85E  ; XREF OUT: 0x0802E85E:loc_802E85E
  0802E818  052B              CMP     R3, #5
  0802E81A  2CD0              BEQ     loc_802E876  ; XREF OUT: 0x0802E876:loc_802E876
  0802E81C  092B              CMP     R3, #9
  0802E81E  35D0              BEQ     loc_802E88C  ; XREF OUT: 0x0802E88C:loc_802E88C
  0802E820  0D2B              CMP     R3, #0xD
  0802E822  0FE0              B       loc_802E844  ; XREF OUT: 0x0802E844:loc_802E844
loc_802E824:
  ; XREF IN: 0x0802E810(Code_Near_Jump)
  0802E824  022B              CMP     R3, #2
  0802E826  18BF              IT NE
  0802E828  062B              CMPNE   R3, #6
  0802E82A  03D0              BEQ     loc_802E834  ; XREF OUT: 0x0802E834:loc_802E834
  0802E82C  0A2B              CMP     R3, #0xA
  0802E82E  18BF              IT NE
  0802E830  0E2B              CMPNE   R3, #0xE
  0802E832  09D1              BNE     loc_802E848  ; XREF OUT: 0x0802E848:loc_802E848
loc_802E834:
  ; XREF IN: 0x0802E82A(Code_Near_Jump)
  0802E834  C346              MOV     R11, R8
  0802E836  022B              CMP     R3, #2
  0802E838  11D0              BEQ     loc_802E85E  ; XREF OUT: 0x0802E85E:loc_802E85E
  0802E83A  062B              CMP     R3, #6
  0802E83C  1BD0              BEQ     loc_802E876  ; XREF OUT: 0x0802E876:loc_802E876
  0802E83E  0A2B              CMP     R3, #0xA
  0802E840  24D0              BEQ     loc_802E88C  ; XREF OUT: 0x0802E88C:loc_802E88C
  0802E842  0E2B              CMP     R3, #0xE
loc_802E844:
  ; XREF IN: 0x0802E822(Code_Near_Jump)
  0802E844  61D1              BNE     loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
  0802E846  2CE0              B       loc_802E8A2  ; XREF OUT: 0x0802E8A2:loc_802E8A2
loc_802E848:
  ; XREF IN: 0x0802E832(Code_Near_Jump)
  0802E848  032B              CMP     R3, #3
  0802E84A  18BF              IT NE
  0802E84C  072B              CMPNE   R3, #7
  0802E84E  03D0              BEQ     loc_802E858  ; XREF OUT: 0x0802E858:loc_802E858
  0802E850  0B2B              CMP     R3, #0xB
  0802E852  18BF              IT NE
  0802E854  0F2B              CMPNE   R3, #0xF
  0802E856  2DD1              BNE     loc_802E8B4  ; XREF OUT: 0x0802E8B4:loc_802E8B4
loc_802E858:
  ; XREF IN: 0x0802E84E(Code_Near_Jump)
  0802E858  BB46              MOV     R11, R7
  0802E85A  032B              CMP     R3, #3
  0802E85C  09D1              BNE     loc_802E872  ; XREF OUT: 0x0802E872:loc_802E872
loc_802E85E:
  ; XREF IN: 0x0802E816(Code_Near_Jump), 0x0802E838(Code_Near_Jump)
  0802E85E  9DF80470          LDRB.W  R7, [SP,#0x24+var_20]
  0802E862  01AB              ADD     R3, SP, #0x24+var_20
  0802E864  93F80180          LDRB.W  R8, [R3,#1]
  0802E868  93F80290          LDRB.W  R9, [R3,#2]
  0802E86C  93F803A0          LDRB.W  R10, [R3,#3]
  0802E870  4BE0              B       loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
loc_802E872:
  ; XREF IN: 0x0802E85C(Code_Near_Jump)
  0802E872  072B              CMP     R3, #7
  0802E874  08D1              BNE     loc_802E888  ; XREF OUT: 0x0802E888:loc_802E888
loc_802E876:
  ; XREF IN: 0x0802E81A(Code_Near_Jump), 0x0802E83C(Code_Near_Jump)
  0802E876  01AB              ADD     R3, SP, #0x24+var_20
  0802E878  1F79              LDRB    R7, [R3,#4]
  0802E87A  93F80580          LDRB.W  R8, [R3,#5]
  0802E87E  93F80690          LDRB.W  R9, [R3,#6]
  0802E882  93F807A0          LDRB.W  R10, [R3,#7]
  0802E886  40E0              B       loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
loc_802E888:
  ; XREF IN: 0x0802E874(Code_Near_Jump)
  0802E888  0B2B              CMP     R3, #0xB
  0802E88A  08D1              BNE     loc_802E89E  ; XREF OUT: 0x0802E89E:loc_802E89E
loc_802E88C:
  ; XREF IN: 0x0802E81E(Code_Near_Jump), 0x0802E840(Code_Near_Jump)
  0802E88C  01AB              ADD     R3, SP, #0x24+var_20
  0802E88E  1F7A              LDRB    R7, [R3,#8]
  0802E890  93F80980          LDRB.W  R8, [R3,#9]
  0802E894  93F80A90          LDRB.W  R9, [R3,#0xA]
  0802E898  93F80BA0          LDRB.W  R10, [R3,#0xB]
  0802E89C  35E0              B       loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
loc_802E89E:
  ; XREF IN: 0x0802E88A(Code_Near_Jump)
  0802E89E  0F2B              CMP     R3, #0xF
  0802E8A0  33D1              BNE     loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
loc_802E8A2:
  ; XREF IN: 0x0802E846(Code_Near_Jump)
  0802E8A2  01AB              ADD     R3, SP, #0x24+var_20
  0802E8A4  1F7B              LDRB    R7, [R3,#0xC]
  0802E8A6  93F80D80          LDRB.W  R8, [R3,#0xD]
  0802E8AA  93F80E90          LDRB.W  R9, [R3,#0xE]
  0802E8AE  93F80FA0          LDRB.W  R10, [R3,#0xF]
  0802E8B2  2AE0              B       loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
loc_802E8B4:
  ; XREF IN: 0x0802E856(Code_Near_Jump)
  0802E8B4  D346              MOV     R11, R10
  0802E8B6  43B9              CBNZ    R3, loc_802E8CA  ; XREF OUT: 0x0802E8CA:loc_802E8CA
  0802E8B8  01AB              ADD     R3, SP, #0x24+var_20
  0802E8BA  1F7C              LDRB    R7, [R3,#0x10]
  0802E8BC  93F81180          LDRB.W  R8, [R3,#0x11]
  0802E8C0  9DF81690          LDRB.W  R9, [SP,#0x24+var_E]
  0802E8C4  9DF817A0          LDRB.W  R10, [SP,#0x24+var_D]
  0802E8C8  1FE0              B       loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
loc_802E8CA:
  ; XREF IN: 0x0802E8B6(Code_Near_Jump)
  0802E8CA  042B              CMP     R3, #4
  0802E8CC  08D1              BNE     loc_802E8E0  ; XREF OUT: 0x0802E8E0:loc_802E8E0
  0802E8CE  9DF81870          LDRB.W  R7, [SP,#0x24+var_C]
  0802E8D2  9DF81980          LDRB.W  R8, [SP,#0x24+var_B]
  0802E8D6  9DF81A90          LDRB.W  R9, [SP,#0x24+var_A]
  0802E8DA  9DF81BA0          LDRB.W  R10, [SP,#0x24+var_9]
  0802E8DE  14E0              B       loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
loc_802E8E0:
  ; XREF IN: 0x0802E8CC(Code_Near_Jump)
  0802E8E0  082B              CMP     R3, #8
  0802E8E2  08D1              BNE     loc_802E8F6  ; XREF OUT: 0x0802E8F6:loc_802E8F6
  0802E8E4  9DF81C70          LDRB.W  R7, [SP,#0x24+var_8]
  0802E8E8  9DF81D80          LDRB.W  R8, [SP,#0x24+var_7]
  0802E8EC  9DF81E90          LDRB.W  R9, [SP,#0x24+var_6]
  0802E8F0  9DF81FA0          LDRB.W  R10, [SP,#0x24+var_5]
  0802E8F4  09E0              B       loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
loc_802E8F6:
  ; XREF IN: 0x0802E8E2(Code_Near_Jump)
  0802E8F6  0C2B              CMP     R3, #0xC
  0802E8F8  07D1              BNE     loc_802E90A  ; XREF OUT: 0x0802E90A:loc_802E90A
  0802E8FA  9DF82070          LDRB.W  R7, [SP,#0x24+var_4]
  0802E8FE  9DF82180          LDRB.W  R8, [SP,#0x24+var_3]
  0802E902  9DF82290          LDRB.W  R9, [SP,#0x24+var_2]
  0802E906  9DF823A0          LDRB.W  R10, [SP,#0x24+var_1]
loc_802E90A:
  ; XREF IN: 0x0802E844(Code_Near_Jump), 0x0802E870(Code_Near_Jump), 0x0802E886(Code_Near_Jump), 0x0802E89C(Code_Near_Jump), 0x0802E8A0(Code_Near_Jump), 0x0802E8B2(Code_Near_Jump), 0x0802E8C8(Code_Near_Jump), 0x0802E8DE(Code_Near_Jump), ... (+2)
  0802E90A  002A              CMP     R2, #0
  0802E90C  14BF              ITE NE
  0802E90E  761E              SUBNE   R6, R6, #1
  0802E910  8DF80020          STRBEQ.W R2, [SP,#0x24+var_24]
  0802E914  01B1              CBZ     R1, loc_802E918  ; XREF OUT: 0x0802E918:loc_802E918
  0802E916  1026              MOVS    R6, #0x10
loc_802E918:
  ; XREF IN: 0x0802E914(Code_Near_Jump)
  0802E918  18B9              CBNZ    R0, loc_802E922  ; XREF OUT: 0x0802E922:loc_802E922
  0802E91A  8DF80100          STRB.W  R0, [SP,#0x24+var_23]
  0802E91E  8DF80000          STRB.W  R0, [SP,#0x24+var_24]
loc_802E922:
  ; XREF IN: 0x0802E918(Code_Near_Jump)
  0802E922  0023              MOVS    R3, #0
  0802E924  2A46              MOV     R2, R5
  0802E926  2146              MOV     R1, R4
  0802E928  0FF2C000          ADR.W   R0, unk_802E9EC  ; XREF OUT: 0x0802E9EC:unk_802E9EC
  0802E92C  00EBCB00          ADD.W   R0, R0, R11,LSL#3
  0802E930  D5F731FE          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E934  9DF80000          LDRB.W  R0, [SP,#0x24+var_24]
  0802E938  48B1              CBZ     R0, loc_802E94E  ; XREF OUT: 0x0802E94E:loc_802E94E
  0802E93A  0023              MOVS    R3, #0
  0802E93C  2A46              MOV     R2, R5
  0802E93E  2146              MOV     R1, R4
  0802E940  F6B2              UXTB    R6, R6
  0802E942  0FF2C800          ADR.W   R0, unk_802EA0C  ; XREF OUT: 0x0802EA0C:unk_802EA0C
  0802E946  00EBC600          ADD.W   R0, R0, R6,LSL#3
  0802E94A  D5F724FE          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_802E94E:
  ; XREF IN: 0x0802E938(Code_Near_Jump)
  0802E94E  9DF80100          LDRB.W  R0, [SP,#0x24+var_23]
  0802E952  C0B3              CBZ     R0, loc_802E9C6  ; XREF OUT: 0x0802E9C6:loc_802E9C6
  0802E954  0FF23C10          ADR.W   R0, unk_802EA94  ; XREF OUT: 0x0802EA94:unk_802EA94
  0802E958  00EBCB06          ADD.W   R6, R0, R11,LSL#3
  0802E95C  0023              MOVS    R3, #0
  0802E95E  7178              LDRB    R1, [R6,#1]  ; XREF OUT: 0x0802EA95:byte_802EA95, 0x0802EA9D:byte_802EA9D, 0x0802EAA5:byte_802EAA5, 0x0802EAAD:byte_802EAAD
  0802E960  4A19              ADDS    R2, R1, R5
  0802E962  D2B2              UXTB    R2, R2
  0802E964  10F83B00          LDRB.W  R0, [R0,R11,LSL#3]
  0802E968  0119              ADDS    R1, R0, R4
  0802E96A  C9B2              UXTB    R1, R1
  0802E96C  0FF24410          ADR.W   R0, unk_802EAB4  ; XREF OUT: 0x0802EAB4:unk_802EAB4
  0802E970  00EBC700          ADD.W   R0, R0, R7,LSL#3
  0802E974  D5F70FFE          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E978  0023              MOVS    R3, #0
  0802E97A  F078              LDRB    R0, [R6,#3]  ; XREF OUT: 0x0802EA97:byte_802EA97, 0x0802EA9F:byte_802EA9F, 0x0802EAA7:byte_802EAA7, 0x0802EAAF:byte_802EAAF
  0802E97C  4219              ADDS    R2, R0, R5
  0802E97E  D2B2              UXTB    R2, R2
  0802E980  B078              LDRB    R0, [R6,#2]  ; XREF OUT: 0x0802EA96:byte_802EA96, 0x0802EA9E:byte_802EA9E, 0x0802EAA6:byte_802EAA6, 0x0802EAAE:byte_802EAAE
  0802E982  0119              ADDS    R1, R0, R4
  0802E984  C9B2              UXTB    R1, R1
  0802E986  0FF22C10          ADR.W   R0, unk_802EAB4  ; XREF OUT: 0x0802EAB4:unk_802EAB4
  0802E98A  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0802E98E  D5F702FE          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E992  0023              MOVS    R3, #0
  0802E994  7079              LDRB    R0, [R6,#5]  ; XREF OUT: 0x0802EA99:byte_802EA99, 0x0802EAA1:byte_802EAA1, 0x0802EAA9:byte_802EAA9, 0x0802EAB1:byte_802EAB1
  0802E996  4219              ADDS    R2, R0, R5
  0802E998  D2B2              UXTB    R2, R2
  0802E99A  3079              LDRB    R0, [R6,#4]  ; XREF OUT: 0x0802EA98:byte_802EA98, 0x0802EAA0:byte_802EAA0, 0x0802EAA8:byte_802EAA8, 0x0802EAB0:byte_802EAB0
  0802E99C  0119              ADDS    R1, R0, R4
  0802E99E  C9B2              UXTB    R1, R1
  0802E9A0  0FF21010          ADR.W   R0, unk_802EAB4  ; XREF OUT: 0x0802EAB4:unk_802EAB4
  0802E9A4  00EBC900          ADD.W   R0, R0, R9,LSL#3
  0802E9A8  D5F7F5FD          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802E9AC  0023              MOVS    R3, #0
  0802E9AE  F079              LDRB    R0, [R6,#7]  ; XREF OUT: 0x0802EA9B:byte_802EA9B, 0x0802EAA3:byte_802EAA3, 0x0802EAAB:byte_802EAAB, 0x0802EAB3:byte_802EAB3
  0802E9B0  4219              ADDS    R2, R0, R5
  0802E9B2  D2B2              UXTB    R2, R2
  0802E9B4  B079              LDRB    R0, [R6,#6]  ; XREF OUT: 0x0802EA9A:byte_802EA9A, 0x0802EAA2:byte_802EAA2, 0x0802EAAA:byte_802EAAA, 0x0802EAB2:byte_802EAB2
  0802E9B6  0119              ADDS    R1, R0, R4
  0802E9B8  C9B2              UXTB    R1, R1
  0802E9BA  0FF2F800          ADR.W   R0, unk_802EAB4  ; XREF OUT: 0x0802EAB4:unk_802EAB4
  0802E9BE  00EBCA00          ADD.W   R0, R0, R10,LSL#3
  0802E9C2  D5F7E8FD          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_802E9C6:
  ; XREF IN: 0x0802E952(Code_Near_Jump)
  0802E9C6  D6F7DAB9          B.W     loc_8004D7E  ; XREF OUT: 0x08004D7E:loc_8004D7E
