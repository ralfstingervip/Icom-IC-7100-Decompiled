; ============================================================================
; Function: sub_805C622
; Address:  0x0805C622 - 0x0805CB78 (size=1366 bytes, chunks=1)
; Callees (7):
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_805C622:
  ; XREF IN: 0x080408FC(Data_Offset)
  0805C622  2DE9F04F          PUSH.W  {R4-R11,LR}
  0805C626  8FB0              SUB     SP, SP, #0x3C
  0805C628  06A8              ADD     R0, SP, #0x60+var_48
  0805C62A  0FF24C51          ADR.W   R1, unk_805CB78  ; XREF OUT: 0x0805CB78:unk_805CB78
  0805C62E  0CC9              LDM     R1!, {R2,R3}  ; XREF OUT: 0x0805CB78:unk_805CB78
  0805C630  0CC0              STM     R0!, {R2,R3}
  0805C632  04A8              ADD     R0, SP, #0x60+var_50
  0805C634  0FF24851          ADR.W   R1, unk_805CB80  ; XREF OUT: 0x0805CB80:unk_805CB80
  0805C638  0CC9              LDM     R1!, {R2,R3}  ; XREF OUT: 0x0805CB80:unk_805CB80
  0805C63A  0CC0              STM     R0!, {R2,R3}
  0805C63C  0DA8              ADD     R0, SP, #0x60+var_2C
  0805C63E  0FF24851          ADR.W   R1, sub_805CB88  ; XREF OUT: 0x0805CB88:sub_805CB88
  0805C642  0A68              LDR     R2, [R1]
  0805C644  0260              STR     R2, [R0]
  0805C646  0CA8              ADD     R0, SP, #0x60+var_30
  0805C648  0FF24051          ADR.W   R1, sub_805CB8C  ; XREF OUT: 0x0805CB8C:sub_805CB8C
  0805C64C  0A68              LDR     R2, [R1]
  0805C64E  0260              STR     R2, [R0]
  0805C650  0BA8              ADD     R0, SP, #0x60+var_34
  0805C652  0FF23C51          ADR.W   R1, sub_805CB90  ; XREF OUT: 0x0805CB90:sub_805CB90
  0805C656  0A68              LDR     R2, [R1]
  0805C658  0260              STR     R2, [R0]
  0805C65A  0620              MOVS    R0, #6
  0805C65C  8DF80C00          STRB.W  R0, [SP,#0x60+var_54]
  0805C660  0320              MOVS    R0, #3
  0805C662  8DF80D00          STRB.W  R0, [SP,#0x60+var_53]
  0805C666  BE20              MOVS    R0, #0xBE
  0805C668  8DF80E00          STRB.W  R0, [SP,#0x60+var_52]
  0805C66C  7A20              MOVS    R0, #0x7A ; 'z'
  0805C66E  8DF80F00          STRB.W  R0, [SP,#0x60+var_51]
  0805C672  0122              MOVS    R2, #1
  0805C674  0221              MOVS    R1, #2
  0805C676  03A8              ADD     R0, SP, #0x60+var_54
  0805C678  DEF7F0FA          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  0805C67C  0720              MOVS    R0, #7
  0805C67E  8DF80C00          STRB.W  R0, [SP,#0x60+var_54]
  0805C682  0420              MOVS    R0, #4
  0805C684  8DF80D00          STRB.W  R0, [SP,#0x60+var_53]
  0805C688  BB20              MOVS    R0, #0xBB
  0805C68A  8DF80E00          STRB.W  R0, [SP,#0x60+var_52]
  0805C68E  7720              MOVS    R0, #0x77 ; 'w'
  0805C690  8DF80F00          STRB.W  R0, [SP,#0x60+var_51]
  0805C694  0024              MOVS    R4, #0
  0805C696  06AD              ADD     R5, SP, #0x60+var_48
loc_805C698:
  ; XREF IN: 0x0805C6FE(Code_Near_Jump)
  0805C698  0026              MOVS    R6, #0
  0805C69A  04AF              ADD     R7, SP, #0x60+var_50
loc_805C69C:
  ; XREF IN: 0x0805C6F6(Code_Near_Jump)
  0805C69C  032C              CMP     R4, #3
  0805C69E  02DB              BLT     loc_805C6A6  ; XREF OUT: 0x0805C6A6:loc_805C6A6
  0805C6A0  12D1              BNE     loc_805C6C8  ; XREF OUT: 0x0805C6C8:loc_805C6C8
  0805C6A2  022E              CMP     R6, #2
  0805C6A4  10DA              BGE     loc_805C6C8  ; XREF OUT: 0x0805C6C8:loc_805C6C8
loc_805C6A6:
  ; XREF IN: 0x0805C69E(Code_Near_Jump)
  0805C6A6  6878              LDRB    R0, [R5,#1]
  0805C6A8  2978              LDRB    R1, [R5]
  0805C6AA  401A              SUBS    R0, R0, R1
  0805C6AC  401C              ADDS    R0, R0, #1
  0805C6AE  8DF80E00          STRB.W  R0, [SP,#0x60+var_52]
  0805C6B2  7878              LDRB    R0, [R7,#1]
  0805C6B4  3978              LDRB    R1, [R7]
  0805C6B6  401A              SUBS    R0, R0, R1
  0805C6B8  401C              ADDS    R0, R0, #1
  0805C6BA  8DF80F00          STRB.W  R0, [SP,#0x60+var_51]
  0805C6BE  2878              LDRB    R0, [R5]
  0805C6C0  8DF80C00          STRB.W  R0, [SP,#0x60+var_54]
  0805C6C4  3878              LDRB    R0, [R7]
  0805C6C6  0DE0              B       loc_805C6E4  ; XREF OUT: 0x0805C6E4:loc_805C6E4
loc_805C6C8:
  ; XREF IN: 0x0805C6A0(Code_Near_Jump), 0x0805C6A4(Code_Near_Jump)
  0805C6C8  032C              CMP     R4, #3
  0805C6CA  08BF              IT EQ
  0805C6CC  022E              CMPEQ   R6, #2
  0805C6CE  0FD1              BNE     loc_805C6F0  ; XREF OUT: 0x0805C6F0:loc_805C6F0
  0805C6D0  3120              MOVS    R0, #0x31 ; '1'
  0805C6D2  8DF80E00          STRB.W  R0, [SP,#0x60+var_52]
  0805C6D6  3C20              MOVS    R0, #0x3C ; '<'
  0805C6D8  8DF80F00          STRB.W  R0, [SP,#0x60+var_51]
  0805C6DC  9120              MOVS    R0, #0x91
  0805C6DE  8DF80C00          STRB.W  R0, [SP,#0x60+var_54]
  0805C6E2  3F20              MOVS    R0, #0x3F ; '?'
loc_805C6E4:
  ; XREF IN: 0x0805C6C6(Code_Near_Jump)
  0805C6E4  8DF80D00          STRB.W  R0, [SP,#0x60+var_53]
  0805C6E8  2621              MOVS    R1, #0x26 ; '&'
  0805C6EA  03A8              ADD     R0, SP, #0x60+var_54
  0805C6EC  DDF7CEFE          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
loc_805C6F0:
  ; XREF IN: 0x0805C6CE(Code_Near_Jump)
  0805C6F0  761C              ADDS    R6, R6, #1
  0805C6F2  7F1C              ADDS    R7, R7, #1
  0805C6F4  042E              CMP     R6, #4
  0805C6F6  D1DB              BLT     loc_805C69C  ; XREF OUT: 0x0805C69C:loc_805C69C
  0805C6F8  641C              ADDS    R4, R4, #1
  0805C6FA  6D1C              ADDS    R5, R5, #1
  0805C6FC  042C              CMP     R4, #4
  0805C6FE  CBDB              BLT     loc_805C698  ; XREF OUT: 0x0805C698:loc_805C698
  0805C700  0020              MOVS    R0, #0
  0805C702  8DF82A00          STRB.W  R0, [SP,#0x60+var_36]
  0805C706  0120              MOVS    R0, #1
  0805C708  8DF82900          STRB.W  R0, [SP,#0x60+var_37]
  0805C70C  DFF82C48          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0805CF3C:off_805CF3C, 0x20001044:unk_20001044
  0805C710  04F24F20          ADDW    R0, R4, #0x24F
  0805C714  0090              STR     R0, [SP,#0x60+var_60]
  0805C716  4078              LDRB    R0, [R0,#(byte_20001294 - 0x20001293)]  ; XREF OUT: 0x20001294:byte_20001294
  0805C718  0006              LSLS    R0, R0, #0x18
  0805C71A  4CBF              ITE MI
  0805C71C  0320              MOVMI   R0, #3
  0805C71E  0720              MOVPL   R0, #7
  0805C720  8DF82000          STRB.W  R0, [SP,#0x60+var_40]
  0805C724  0CAD              ADD     R5, SP, #0x60+var_30
  0805C726  A346              MOV     R11, R4
  0805C728  0226              MOVS    R6, #2
loc_805C72A:
  ; XREF IN: 0x0805C77C(Code_Near_Jump)
  0805C72A  0DAF              ADD     R7, SP, #0x60+var_2C
  0805C72C  0DF12C08          ADD.W   R8, SP, #0x60+var_34
  0805C730  4FF00409          MOV.W   R9, #4
loc_805C734:
  ; XREF IN: 0x0805C776(Code_Near_Jump)
  0805C734  17F8010B          LDRB.W  R0, [R7],#1
  0805C738  8DF80C00          STRB.W  R0, [SP,#0x60+var_54]
  0805C73C  2878              LDRB    R0, [R5]
  0805C73E  8DF80D00          STRB.W  R0, [SP,#0x60+var_53]
  0805C742  18F8010B          LDRB.W  R0, [R8],#1
  0805C746  8DF80E00          STRB.W  R0, [SP,#0x60+var_52]
  0805C74A  0C20              MOVS    R0, #0xC
  0805C74C  8DF80F00          STRB.W  R0, [SP,#0x60+var_51]
  0805C750  0BF2512A          ADDW    R10, R11, #0x251
  0805C754  0621              MOVS    R1, #6
  0805C756  5046              MOV     R0, R10
  0805C758  D3F7E6FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805C75C  8DF82800          STRB.W  R0, [SP,#0x60+var_38]
  0805C760  CDF824A0          STR.W   R10, [SP,#0x60+var_3C]
  0805C764  0022              MOVS    R2, #0
  0805C766  08A9              ADD     R1, SP, #0x60+var_40
  0805C768  03A8              ADD     R0, SP, #0x60+var_54
  0805C76A  DDF733FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805C76E  0BF2060B          ADDW    R11, R11, #6
  0805C772  B9F10109          SUBS.W  R9, R9, #1
  0805C776  DDD1              BNE     loc_805C734  ; XREF OUT: 0x0805C734:loc_805C734
  0805C778  6D1C              ADDS    R5, R5, #1
  0805C77A  761E              SUBS    R6, R6, #1
  0805C77C  D5D1              BNE     loc_805C72A  ; XREF OUT: 0x0805C72A:loc_805C72A
  0805C77E  0020              MOVS    R0, #0
  0805C780  8DF82A00          STRB.W  R0, [SP,#0x60+var_36]
  0805C784  0120              MOVS    R0, #1
  0805C786  8DF82900          STRB.W  R0, [SP,#0x60+var_37]
  0805C78A  0098              LDR     R0, [SP,#0x60+var_60]
  0805C78C  4078              LDRB    R0, [R0,#(byte_20001294 - 0x20001293)]  ; XREF OUT: 0x20001294:byte_20001294
  0805C78E  0006              LSLS    R0, R0, #0x18
  0805C790  4CBF              ITE MI
  0805C792  0320              MOVMI   R0, #3
  0805C794  0720              MOVPL   R0, #7
  0805C796  8DF82000          STRB.W  R0, [SP,#0x60+var_40]
  0805C79A  0CAD              ADD     R5, SP, #0x60+var_30
  0805C79C  A346              MOV     R11, R4
  0805C79E  0226              MOVS    R6, #2
loc_805C7A0:
  ; XREF IN: 0x0805C7F2(Code_Near_Jump)
  0805C7A0  0DAF              ADD     R7, SP, #0x60+var_2C
  0805C7A2  0DF12C08          ADD.W   R8, SP, #0x60+var_34
  0805C7A6  4FF00309          MOV.W   R9, #3
loc_805C7AA:
  ; XREF IN: 0x0805C7EC(Code_Near_Jump)
  0805C7AA  17F8010B          LDRB.W  R0, [R7],#1
  0805C7AE  8DF80C00          STRB.W  R0, [SP,#0x60+var_54]
  0805C7B2  A878              LDRB    R0, [R5,#2]
  0805C7B4  8DF80D00          STRB.W  R0, [SP,#0x60+var_53]
  0805C7B8  18F8010B          LDRB.W  R0, [R8],#1
  0805C7BC  8DF80E00          STRB.W  R0, [SP,#0x60+var_52]
  0805C7C0  0C20              MOVS    R0, #0xC
  0805C7C2  8DF80F00          STRB.W  R0, [SP,#0x60+var_51]
  0805C7C6  0BF2812A          ADDW    R10, R11, #0x281
  0805C7CA  0621              MOVS    R1, #6
  0805C7CC  5046              MOV     R0, R10
  0805C7CE  D3F7ABFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805C7D2  8DF82800          STRB.W  R0, [SP,#0x60+var_38]
  0805C7D6  CDF824A0          STR.W   R10, [SP,#0x60+var_3C]
  0805C7DA  0022              MOVS    R2, #0
  0805C7DC  08A9              ADD     R1, SP, #0x60+var_40
  0805C7DE  03A8              ADD     R0, SP, #0x60+var_54
  0805C7E0  DDF7F8FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805C7E4  0BF2060B          ADDW    R11, R11, #6
  0805C7E8  B9F10109          SUBS.W  R9, R9, #1
  0805C7EC  DDD1              BNE     loc_805C7AA  ; XREF OUT: 0x0805C7AA:loc_805C7AA
  0805C7EE  6D1C              ADDS    R5, R5, #1
  0805C7F0  761E              SUBS    R6, R6, #1
  0805C7F2  D5D1              BNE     loc_805C7A0  ; XREF OUT: 0x0805C7A0:loc_805C7A0
  0805C7F4  0620              MOVS    R0, #6
  0805C7F6  0290              STR     R0, [SP,#0x60+var_58]
  0805C7F8  0C20              MOVS    R0, #0xC
  0805C7FA  0190              STR     R0, [SP,#0x60+var_5C]
  0805C7FC  DFF8580E          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC, 0x0805D658:off_805D658
  0805C800  0090              STR     R0, [SP,#0x60+var_60]
  0805C802  1A23              MOVS    R3, #0x1A
  0805C804  2B22              MOVS    R2, #0x2B ; '+'
  0805C806  5E21              MOVS    R1, #0x5E ; '^'
  0805C808  9420              MOVS    R0, #0x94
  0805C80A  DFF768FC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  0805C80E  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C812  6528              CMP     R0, #0x65 ; 'e'
  0805C814  1CBF              ITT NE
  0805C816  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C81A  0028              CMPNE   R0, #0
  0805C81C  19D1              BNE     loc_805C852  ; XREF OUT: 0x0805C852:loc_805C852
  0805C81E  0120              MOVS    R0, #1
  0805C820  0090              STR     R0, [SP,#0x60+var_60]
  0805C822  9DF81100          LDRB.W  R0, [SP,#0x60+var_4F]
  0805C826  401E              SUBS    R0, R0, #1
  0805C828  9DF81010          LDRB.W  R1, [SP,#0x60+var_50]
  0805C82C  431A              SUBS    R3, R0, R1
  0805C82E  DBB2              UXTB    R3, R3
  0805C830  9DF81900          LDRB.W  R0, [SP,#0x60+var_47]
  0805C834  401E              SUBS    R0, R0, #1
  0805C836  9DF81810          LDRB.W  R1, [SP,#0x60+var_48]
  0805C83A  421A              SUBS    R2, R0, R1
  0805C83C  D2B2              UXTB    R2, R2
  0805C83E  9DF81000          LDRB.W  R0, [SP,#0x60+var_50]
  0805C842  411C              ADDS    R1, R0, #1
  0805C844  C9B2              UXTB    R1, R1
  0805C846  9DF81800          LDRB.W  R0, [SP,#0x60+var_48]
  0805C84A  401C              ADDS    R0, R0, #1
  0805C84C  C0B2              UXTB    R0, R0
  0805C84E  D3F7CBF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C852:
  ; XREF IN: 0x0805C81C(Code_Near_Jump)
  0805C852  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C856  6628              CMP     R0, #0x66 ; 'f'
  0805C858  1CBF              ITT NE
  0805C85A  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C85E  0128              CMPNE   R0, #1
  0805C860  16D1              BNE     loc_805C890  ; XREF OUT: 0x0805C890:loc_805C890
  0805C862  06A8              ADD     R0, SP, #0x60+var_48
  0805C864  4578              LDRB    R5, [R0,#1]
  0805C866  0121              MOVS    R1, #1
  0805C868  0091              STR     R1, [SP,#0x60+var_60]
  0805C86A  9DF81110          LDRB.W  R1, [SP,#0x60+var_4F]
  0805C86E  491E              SUBS    R1, R1, #1
  0805C870  9DF81020          LDRB.W  R2, [SP,#0x60+var_50]
  0805C874  8B1A              SUBS    R3, R1, R2
  0805C876  DBB2              UXTB    R3, R3
  0805C878  8078              LDRB    R0, [R0,#2]
  0805C87A  401E              SUBS    R0, R0, #1
  0805C87C  421B              SUBS    R2, R0, R5
  0805C87E  D2B2              UXTB    R2, R2
  0805C880  9DF81000          LDRB.W  R0, [SP,#0x60+var_50]
  0805C884  411C              ADDS    R1, R0, #1
  0805C886  C9B2              UXTB    R1, R1
  0805C888  681C              ADDS    R0, R5, #1
  0805C88A  C0B2              UXTB    R0, R0
  0805C88C  D3F7ACF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C890:
  ; XREF IN: 0x0805C860(Code_Near_Jump)
  0805C890  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C894  6728              CMP     R0, #0x67 ; 'g'
  0805C896  1CBF              ITT NE
  0805C898  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C89C  0228              CMPNE   R0, #2
  0805C89E  16D1              BNE     loc_805C8CE  ; XREF OUT: 0x0805C8CE:loc_805C8CE
  0805C8A0  06A8              ADD     R0, SP, #0x60+var_48
  0805C8A2  8578              LDRB    R5, [R0,#2]
  0805C8A4  0121              MOVS    R1, #1
  0805C8A6  0091              STR     R1, [SP,#0x60+var_60]
  0805C8A8  9DF81110          LDRB.W  R1, [SP,#0x60+var_4F]
  0805C8AC  491E              SUBS    R1, R1, #1
  0805C8AE  9DF81020          LDRB.W  R2, [SP,#0x60+var_50]
  0805C8B2  8B1A              SUBS    R3, R1, R2
  0805C8B4  DBB2              UXTB    R3, R3
  0805C8B6  C078              LDRB    R0, [R0,#3]
  0805C8B8  401E              SUBS    R0, R0, #1
  0805C8BA  421B              SUBS    R2, R0, R5
  0805C8BC  D2B2              UXTB    R2, R2
  0805C8BE  9DF81000          LDRB.W  R0, [SP,#0x60+var_50]
  0805C8C2  411C              ADDS    R1, R0, #1
  0805C8C4  C9B2              UXTB    R1, R1
  0805C8C6  681C              ADDS    R0, R5, #1
  0805C8C8  C0B2              UXTB    R0, R0
  0805C8CA  D3F78DF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C8CE:
  ; XREF IN: 0x0805C89E(Code_Near_Jump)
  0805C8CE  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C8D2  6828              CMP     R0, #0x68 ; 'h'
  0805C8D4  1CBF              ITT NE
  0805C8D6  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C8DA  0328              CMPNE   R0, #3
  0805C8DC  16D1              BNE     loc_805C90C  ; XREF OUT: 0x0805C90C:loc_805C90C
  0805C8DE  06A8              ADD     R0, SP, #0x60+var_48
  0805C8E0  C578              LDRB    R5, [R0,#3]
  0805C8E2  0121              MOVS    R1, #1
  0805C8E4  0091              STR     R1, [SP,#0x60+var_60]
  0805C8E6  9DF81110          LDRB.W  R1, [SP,#0x60+var_4F]
  0805C8EA  491E              SUBS    R1, R1, #1
  0805C8EC  9DF81020          LDRB.W  R2, [SP,#0x60+var_50]
  0805C8F0  8B1A              SUBS    R3, R1, R2
  0805C8F2  DBB2              UXTB    R3, R3
  0805C8F4  0079              LDRB    R0, [R0,#4]
  0805C8F6  401E              SUBS    R0, R0, #1
  0805C8F8  421B              SUBS    R2, R0, R5
  0805C8FA  D2B2              UXTB    R2, R2
  0805C8FC  9DF81000          LDRB.W  R0, [SP,#0x60+var_50]
  0805C900  411C              ADDS    R1, R0, #1
  0805C902  C9B2              UXTB    R1, R1
  0805C904  681C              ADDS    R0, R5, #1
  0805C906  C0B2              UXTB    R0, R0
  0805C908  D3F76EF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C90C:
  ; XREF IN: 0x0805C8DC(Code_Near_Jump)
  0805C90C  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C910  6928              CMP     R0, #0x69 ; 'i'
  0805C912  1CBF              ITT NE
  0805C914  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C918  0428              CMPNE   R0, #4
  0805C91A  16D1              BNE     loc_805C94A  ; XREF OUT: 0x0805C94A:loc_805C94A
  0805C91C  04A9              ADD     R1, SP, #0x60+var_50
  0805C91E  4878              LDRB    R0, [R1,#1]
  0805C920  0122              MOVS    R2, #1
  0805C922  0092              STR     R2, [SP,#0x60+var_60]
  0805C924  8978              LDRB    R1, [R1,#2]
  0805C926  491E              SUBS    R1, R1, #1
  0805C928  0B1A              SUBS    R3, R1, R0
  0805C92A  DBB2              UXTB    R3, R3
  0805C92C  9DF81910          LDRB.W  R1, [SP,#0x60+var_47]
  0805C930  491E              SUBS    R1, R1, #1
  0805C932  9DF81820          LDRB.W  R2, [SP,#0x60+var_48]
  0805C936  8A1A              SUBS    R2, R1, R2
  0805C938  D2B2              UXTB    R2, R2
  0805C93A  411C              ADDS    R1, R0, #1
  0805C93C  C9B2              UXTB    R1, R1
  0805C93E  9DF81800          LDRB.W  R0, [SP,#0x60+var_48]
  0805C942  401C              ADDS    R0, R0, #1
  0805C944  C0B2              UXTB    R0, R0
  0805C946  D3F74FF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C94A:
  ; XREF IN: 0x0805C91A(Code_Near_Jump)
  0805C94A  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C94E  6A28              CMP     R0, #0x6A ; 'j'
  0805C950  1CBF              ITT NE
  0805C952  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C956  0528              CMPNE   R0, #5
  0805C958  13D1              BNE     loc_805C982  ; XREF OUT: 0x0805C982:loc_805C982
  0805C95A  06A8              ADD     R0, SP, #0x60+var_48
  0805C95C  4578              LDRB    R5, [R0,#1]
  0805C95E  04A9              ADD     R1, SP, #0x60+var_50
  0805C960  4E78              LDRB    R6, [R1,#1]
  0805C962  0122              MOVS    R2, #1
  0805C964  0092              STR     R2, [SP,#0x60+var_60]
  0805C966  8978              LDRB    R1, [R1,#2]
  0805C968  491E              SUBS    R1, R1, #1
  0805C96A  8B1B              SUBS    R3, R1, R6
  0805C96C  DBB2              UXTB    R3, R3
  0805C96E  8078              LDRB    R0, [R0,#2]
  0805C970  401E              SUBS    R0, R0, #1
  0805C972  421B              SUBS    R2, R0, R5
  0805C974  D2B2              UXTB    R2, R2
  0805C976  711C              ADDS    R1, R6, #1
  0805C978  C9B2              UXTB    R1, R1
  0805C97A  681C              ADDS    R0, R5, #1
  0805C97C  C0B2              UXTB    R0, R0
  0805C97E  D3F733F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C982:
  ; XREF IN: 0x0805C958(Code_Near_Jump)
  0805C982  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C986  6B28              CMP     R0, #0x6B ; 'k'
  0805C988  1CBF              ITT NE
  0805C98A  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C98E  0628              CMPNE   R0, #6
  0805C990  13D1              BNE     loc_805C9BA  ; XREF OUT: 0x0805C9BA:loc_805C9BA
  0805C992  06A8              ADD     R0, SP, #0x60+var_48
  0805C994  8578              LDRB    R5, [R0,#2]
  0805C996  04A9              ADD     R1, SP, #0x60+var_50
  0805C998  4E78              LDRB    R6, [R1,#1]
  0805C99A  0122              MOVS    R2, #1
  0805C99C  0092              STR     R2, [SP,#0x60+var_60]
  0805C99E  8978              LDRB    R1, [R1,#2]
  0805C9A0  491E              SUBS    R1, R1, #1
  0805C9A2  8B1B              SUBS    R3, R1, R6
  0805C9A4  DBB2              UXTB    R3, R3
  0805C9A6  C078              LDRB    R0, [R0,#3]
  0805C9A8  401E              SUBS    R0, R0, #1
  0805C9AA  421B              SUBS    R2, R0, R5
  0805C9AC  D2B2              UXTB    R2, R2
  0805C9AE  711C              ADDS    R1, R6, #1
  0805C9B0  C9B2              UXTB    R1, R1
  0805C9B2  681C              ADDS    R0, R5, #1
  0805C9B4  C0B2              UXTB    R0, R0
  0805C9B6  D3F717F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C9BA:
  ; XREF IN: 0x0805C990(Code_Near_Jump)
  0805C9BA  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C9BE  6C28              CMP     R0, #0x6C ; 'l'
  0805C9C0  1CBF              ITT NE
  0805C9C2  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C9C6  0728              CMPNE   R0, #7
  0805C9C8  13D1              BNE     loc_805C9F2  ; XREF OUT: 0x0805C9F2:loc_805C9F2
  0805C9CA  06A8              ADD     R0, SP, #0x60+var_48
  0805C9CC  C578              LDRB    R5, [R0,#3]
  0805C9CE  04A9              ADD     R1, SP, #0x60+var_50
  0805C9D0  4E78              LDRB    R6, [R1,#1]
  0805C9D2  0122              MOVS    R2, #1
  0805C9D4  0092              STR     R2, [SP,#0x60+var_60]
  0805C9D6  8978              LDRB    R1, [R1,#2]
  0805C9D8  491E              SUBS    R1, R1, #1
  0805C9DA  8B1B              SUBS    R3, R1, R6
  0805C9DC  DBB2              UXTB    R3, R3
  0805C9DE  0079              LDRB    R0, [R0,#4]
  0805C9E0  401E              SUBS    R0, R0, #1
  0805C9E2  421B              SUBS    R2, R0, R5
  0805C9E4  D2B2              UXTB    R2, R2
  0805C9E6  711C              ADDS    R1, R6, #1
  0805C9E8  C9B2              UXTB    R1, R1
  0805C9EA  681C              ADDS    R0, R5, #1
  0805C9EC  C0B2              UXTB    R0, R0
  0805C9EE  D3F7FBF8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805C9F2:
  ; XREF IN: 0x0805C9C8(Code_Near_Jump)
  0805C9F2  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805C9F6  6D28              CMP     R0, #0x6D ; 'm'
  0805C9F8  1CBF              ITT NE
  0805C9FA  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805C9FE  0828              CMPNE   R0, #8
  0805CA00  16D1              BNE     loc_805CA30  ; XREF OUT: 0x0805CA30:loc_805CA30
  0805CA02  04A9              ADD     R1, SP, #0x60+var_50
  0805CA04  8878              LDRB    R0, [R1,#2]
  0805CA06  0122              MOVS    R2, #1
  0805CA08  0092              STR     R2, [SP,#0x60+var_60]
  0805CA0A  C978              LDRB    R1, [R1,#3]
  0805CA0C  491E              SUBS    R1, R1, #1
  0805CA0E  0B1A              SUBS    R3, R1, R0
  0805CA10  DBB2              UXTB    R3, R3
  0805CA12  9DF81910          LDRB.W  R1, [SP,#0x60+var_47]
  0805CA16  491E              SUBS    R1, R1, #1
  0805CA18  9DF81820          LDRB.W  R2, [SP,#0x60+var_48]
  0805CA1C  8A1A              SUBS    R2, R1, R2
  0805CA1E  D2B2              UXTB    R2, R2
  0805CA20  411C              ADDS    R1, R0, #1
  0805CA22  C9B2              UXTB    R1, R1
  0805CA24  9DF81800          LDRB.W  R0, [SP,#0x60+var_48]
  0805CA28  401C              ADDS    R0, R0, #1
  0805CA2A  C0B2              UXTB    R0, R0
  0805CA2C  D3F7DCF8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CA30:
  ; XREF IN: 0x0805CA00(Code_Near_Jump)
  0805CA30  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805CA34  6E28              CMP     R0, #0x6E ; 'n'
  0805CA36  1CBF              ITT NE
  0805CA38  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805CA3C  0928              CMPNE   R0, #9
  0805CA3E  13D1              BNE     loc_805CA68  ; XREF OUT: 0x0805CA68:loc_805CA68
  0805CA40  06A8              ADD     R0, SP, #0x60+var_48
  0805CA42  4578              LDRB    R5, [R0,#1]
  0805CA44  04A9              ADD     R1, SP, #0x60+var_50
  0805CA46  8E78              LDRB    R6, [R1,#2]
  0805CA48  0122              MOVS    R2, #1
  0805CA4A  0092              STR     R2, [SP,#0x60+var_60]
  0805CA4C  C978              LDRB    R1, [R1,#3]
  0805CA4E  491E              SUBS    R1, R1, #1
  0805CA50  8B1B              SUBS    R3, R1, R6
  0805CA52  DBB2              UXTB    R3, R3
  0805CA54  8078              LDRB    R0, [R0,#2]
  0805CA56  401E              SUBS    R0, R0, #1
  0805CA58  421B              SUBS    R2, R0, R5
  0805CA5A  D2B2              UXTB    R2, R2
  0805CA5C  711C              ADDS    R1, R6, #1
  0805CA5E  C9B2              UXTB    R1, R1
  0805CA60  681C              ADDS    R0, R5, #1
  0805CA62  C0B2              UXTB    R0, R0
  0805CA64  D3F7C0F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CA68:
  ; XREF IN: 0x0805CA3E(Code_Near_Jump)
  0805CA68  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805CA6C  6F28              CMP     R0, #0x6F ; 'o'
  0805CA6E  1CBF              ITT NE
  0805CA70  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805CA74  0A28              CMPNE   R0, #0xA
  0805CA76  13D1              BNE     loc_805CAA0  ; XREF OUT: 0x0805CAA0:loc_805CAA0
  0805CA78  06A8              ADD     R0, SP, #0x60+var_48
  0805CA7A  8578              LDRB    R5, [R0,#2]
  0805CA7C  04A9              ADD     R1, SP, #0x60+var_50
  0805CA7E  8E78              LDRB    R6, [R1,#2]
  0805CA80  0122              MOVS    R2, #1
  0805CA82  0092              STR     R2, [SP,#0x60+var_60]
  0805CA84  C978              LDRB    R1, [R1,#3]
  0805CA86  491E              SUBS    R1, R1, #1
  0805CA88  8B1B              SUBS    R3, R1, R6
  0805CA8A  DBB2              UXTB    R3, R3
  0805CA8C  C078              LDRB    R0, [R0,#3]
  0805CA8E  401E              SUBS    R0, R0, #1
  0805CA90  421B              SUBS    R2, R0, R5
  0805CA92  D2B2              UXTB    R2, R2
  0805CA94  711C              ADDS    R1, R6, #1
  0805CA96  C9B2              UXTB    R1, R1
  0805CA98  681C              ADDS    R0, R5, #1
  0805CA9A  C0B2              UXTB    R0, R0
  0805CA9C  D3F7A4F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CAA0:
  ; XREF IN: 0x0805CA76(Code_Near_Jump)
  0805CAA0  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805CAA4  7028              CMP     R0, #0x70 ; 'p'
  0805CAA6  1CBF              ITT NE
  0805CAA8  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805CAAC  0B28              CMPNE   R0, #0xB
  0805CAAE  16D1              BNE     loc_805CADE  ; XREF OUT: 0x0805CADE:loc_805CADE
  0805CAB0  04A9              ADD     R1, SP, #0x60+var_50
  0805CAB2  C878              LDRB    R0, [R1,#3]
  0805CAB4  0122              MOVS    R2, #1
  0805CAB6  0092              STR     R2, [SP,#0x60+var_60]
  0805CAB8  0979              LDRB    R1, [R1,#4]
  0805CABA  491E              SUBS    R1, R1, #1
  0805CABC  0B1A              SUBS    R3, R1, R0
  0805CABE  DBB2              UXTB    R3, R3
  0805CAC0  9DF81910          LDRB.W  R1, [SP,#0x60+var_47]
  0805CAC4  491E              SUBS    R1, R1, #1
  0805CAC6  9DF81820          LDRB.W  R2, [SP,#0x60+var_48]
  0805CACA  8A1A              SUBS    R2, R1, R2
  0805CACC  D2B2              UXTB    R2, R2
  0805CACE  411C              ADDS    R1, R0, #1
  0805CAD0  C9B2              UXTB    R1, R1
  0805CAD2  9DF81800          LDRB.W  R0, [SP,#0x60+var_48]
  0805CAD6  401C              ADDS    R0, R0, #1
  0805CAD8  C0B2              UXTB    R0, R0
  0805CADA  D3F785F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CADE:
  ; XREF IN: 0x0805CAAE(Code_Near_Jump)
  0805CADE  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805CAE2  7128              CMP     R0, #0x71 ; 'q'
  0805CAE4  1CBF              ITT NE
  0805CAE6  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805CAEA  0C28              CMPNE   R0, #0xC
  0805CAEC  13D1              BNE     loc_805CB16  ; XREF OUT: 0x0805CB16:loc_805CB16
  0805CAEE  06A8              ADD     R0, SP, #0x60+var_48
  0805CAF0  4578              LDRB    R5, [R0,#1]
  0805CAF2  04A9              ADD     R1, SP, #0x60+var_50
  0805CAF4  CE78              LDRB    R6, [R1,#3]
  0805CAF6  0122              MOVS    R2, #1
  0805CAF8  0092              STR     R2, [SP,#0x60+var_60]
  0805CAFA  0979              LDRB    R1, [R1,#4]
  0805CAFC  491E              SUBS    R1, R1, #1
  0805CAFE  8B1B              SUBS    R3, R1, R6
  0805CB00  DBB2              UXTB    R3, R3
  0805CB02  8078              LDRB    R0, [R0,#2]
  0805CB04  401E              SUBS    R0, R0, #1
  0805CB06  421B              SUBS    R2, R0, R5
  0805CB08  D2B2              UXTB    R2, R2
  0805CB0A  711C              ADDS    R1, R6, #1
  0805CB0C  C9B2              UXTB    R1, R1
  0805CB0E  681C              ADDS    R0, R5, #1
  0805CB10  C0B2              UXTB    R0, R0
  0805CB12  D3F769F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CB16:
  ; XREF IN: 0x0805CAEC(Code_Near_Jump)
  0805CB16  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805CB1A  7228              CMP     R0, #0x72 ; 'r'
  0805CB1C  1CBF              ITT NE
  0805CB1E  94F84F02          LDRBNE.W R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805CB22  0D28              CMPNE   R0, #0xD
  0805CB24  13D1              BNE     loc_805CB4E  ; XREF OUT: 0x0805CB4E:loc_805CB4E
  0805CB26  06A8              ADD     R0, SP, #0x60+var_48
  0805CB28  8578              LDRB    R5, [R0,#2]
  0805CB2A  04A9              ADD     R1, SP, #0x60+var_50
  0805CB2C  CE78              LDRB    R6, [R1,#3]
  0805CB2E  0122              MOVS    R2, #1
  0805CB30  0092              STR     R2, [SP,#0x60+var_60]
  0805CB32  0979              LDRB    R1, [R1,#4]
  0805CB34  491E              SUBS    R1, R1, #1
  0805CB36  8B1B              SUBS    R3, R1, R6
  0805CB38  DBB2              UXTB    R3, R3
  0805CB3A  C078              LDRB    R0, [R0,#3]
  0805CB3C  401E              SUBS    R0, R0, #1
  0805CB3E  421B              SUBS    R2, R0, R5
  0805CB40  D2B2              UXTB    R2, R2
  0805CB42  711C              ADDS    R1, R6, #1
  0805CB44  C9B2              UXTB    R1, R1
  0805CB46  681C              ADDS    R0, R5, #1
  0805CB48  C0B2              UXTB    R0, R0
  0805CB4A  D3F74DF8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CB4E:
  ; XREF IN: 0x0805CB24(Code_Near_Jump)
  0805CB4E  94F8A502          LDRB.W  R0, [R4,#(byte_200012E9 - 0x20001044)]  ; XREF OUT: 0x200012E9:byte_200012E9
  0805CB52  7328              CMP     R0, #0x73 ; 's'
  0805CB54  0DD1              BNE     loc_805CB72  ; XREF OUT: 0x0805CB72:loc_805CB72
  0805CB56  0120              MOVS    R0, #1
  0805CB58  0090              STR     R0, [SP,#0x60+var_60]
  0805CB5A  1623              MOVS    R3, #0x16
  0805CB5C  2722              MOVS    R2, #0x27 ; '''
  0805CB5E  6021              MOVS    R1, #0x60 ; '`'
  0805CB60  9620              MOVS    R0, #0x96
  0805CB62  D3F741F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805CB66  1A23              MOVS    R3, #0x1A
  0805CB68  2B22              MOVS    R2, #0x2B ; '+'
  0805CB6A  5E21              MOVS    R1, #0x5E ; '^'
  0805CB6C  9420              MOVS    R0, #0x94
  0805CB6E  D2F748FA          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_805CB72:
  ; XREF IN: 0x0805CB54(Code_Near_Jump)
  0805CB72  0FB0              ADD     SP, SP, #0x3C ; '<'
  0805CB74  BDE8F08F          POP.W   {R4-R11,PC}
