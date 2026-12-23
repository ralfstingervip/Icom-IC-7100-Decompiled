; ============================================================================
; Function: sub_80603D8
; Address:  0x080603D8 - 0x0806050C (size=308 bytes, chunks=1)
; Callers (1):
;   <- 0x08060072 (sub_805FE70) [Code_Near_Call]
; Callees (2):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
;   -> 0x08030588 (sub_8030588) [Code_Near_Call]
; ============================================================================

sub_80603D8:
  ; XREF IN: 0x08060072(Code_Near_Call)
  080603D8  2DE9F04B          PUSH.W  {R4-R9,R11,LR}
  080603DC  82B0              SUB     SP, SP, #8
  080603DE  0646              MOV     R6, R0
  080603E0  8946              MOV     R9, R1
  080603E2  1C46              MOV     R4, R3
  080603E4  2227              MOVS    R7, #0x22 ; '"'
  080603E6  1220              MOVS    R0, #0x12
  080603E8  2070              STRB    R0, [R4]
  080603EA  FF20              MOVS    R0, #0xFF
  080603EC  A070              STRB    R0, [R4,#2]
  080603EE  0623              MOVS    R3, #6
  080603F0  DFF80028          LDR.W   R2, =unk_8066A50  ; XREF OUT: 0x08060BF4:off_8060BF4, 0x08066A50:unk_8066A50
  080603F4  3046              MOV     R0, R6
  080603F6  00F09DFC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080603FA  0546              MOV     R5, R0
  080603FC  FF2D              CMP     R5, #0xFF
  080603FE  37D1              BNE     loc_8060470  ; XREF OUT: 0x08060470:loc_8060470
  08060400  DFF8AC77          LDR.W   R7, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060404  97F82900          LDRB.W  R0, [R7,#(byte_2000106D - 0x20001044)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08060408  0228              CMP     R0, #2
  0806040A  07BF              ITTEE EQ
  0806040C  1123              MOVEQ   R3, #0x11
  0806040E  0FF2FC02          ADREQ.W R2, unk_806050C  ; XREF OUT: 0x0806050C:unk_806050C
  08060412  0D23              MOVNE   R3, #0xD
  08060414  0FF24C12          ADRNE.W R2, unk_8060564  ; XREF OUT: 0x08060564:unk_8060564
  08060418  4946              MOV     R1, R9
  0806041A  3046              MOV     R0, R6
  0806041C  00F08AFC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060420  0546              MOV     R5, R0
  08060422  FF2D              CMP     R5, #0xFF
  08060424  1FD1              BNE     loc_8060466  ; XREF OUT: 0x08060466:loc_8060466
  08060426  97F8D500          LDRB.W  R0, [R7,#(byte_20001119 - 0x20001044)]  ; XREF OUT: 0x20001119:byte_20001119
  0806042A  8006              LSLS    R0, R0, #0x1A
  0806042C  47BF              ITTEE MI
  0806042E  0223              MOVMI   R3, #2
  08060430  0FF27412          ADRMI.W R2, unk_80605A8  ; XREF OUT: 0x080605A8:unk_80605A8
  08060434  0223              MOVPL   R3, #2
  08060436  0FF27C12          ADRPL.W R2, unk_80605B4  ; XREF OUT: 0x080605B4:unk_80605B4
  0806043A  4946              MOV     R1, R9
  0806043C  3046              MOV     R0, R6
  0806043E  00F079FC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060442  0546              MOV     R5, R0
  08060444  FF2D              CMP     R5, #0xFF
  08060446  0ED1              BNE     loc_8060466  ; XREF OUT: 0x08060466:loc_8060466
  08060448  97F8D500          LDRB.W  R0, [R7,#(byte_20001119 - 0x20001044)]  ; XREF OUT: 0x20001119:byte_20001119
  0806044C  C006              LSLS    R0, R0, #0x1B
  0806044E  59BF              ITTEE PL
  08060450  0223              MOVPL   R3, #2
  08060452  0FF26C12          ADRPL.W R2, unk_80605C0  ; XREF OUT: 0x080605C0:unk_80605C0
  08060456  0223              MOVMI   R3, #2
  08060458  0FF27012          ADRMI.W R2, unk_80605CC  ; XREF OUT: 0x080605CC:unk_80605CC
  0806045C  4946              MOV     R1, R9
  0806045E  3046              MOV     R0, R6
  08060460  00F068FC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060464  0546              MOV     R5, R0
loc_8060466:
  ; XREF IN: 0x08060424(Code_Near_Jump), 0x08060446(Code_Near_Jump)
  08060466  FF2D              CMP     R5, #0xFF
  08060468  00D0              BEQ     locret_806046C  ; XREF OUT: 0x0806046C:locret_806046C
loc_806046A:
  ; XREF IN: 0x08060472(Code_Near_Jump), 0x08060500(Code_Near_Jump), 0x0806050A(Code_Near_Jump)
  0806046A  6570              STRB    R5, [R4,#1]
locret_806046C:
  ; XREF IN: 0x08060468(Code_Near_Jump)
  0806046C  BDE8F38B          POP.W   {R0,R1,R4-R9,R11,PC}
loc_8060470:
  ; XREF IN: 0x080603FE(Code_Near_Jump)
  08060470  112D              CMP     R5, #0x11
  08060472  FAD1              BNE     loc_806046A  ; XREF OUT: 0x0806046A:loc_806046A
  08060474  0021              MOVS    R1, #0
  08060476  DFF88007          LDR.W   R0, =byte_20001F72  ; XREF OUT: 0x08060BF8:off_8060BF8, 0x20001F72:byte_20001F72
  0806047A  0378              LDRB    R3, [R0]  ; XREF OUT: 0x20001F72:byte_20001F72
  0806047C  DFF83087          LDR.W   R8, =unk_20001044  ; XREF OUT: 0x08060BB0:off_8060BB0, 0x20001044:unk_20001044
  08060480  A3B3              CBZ     R3, loc_80604EC  ; XREF OUT: 0x080604EC:loc_80604EC
  08060482  DFF878C7          LDR.W   R12, =unk_20001C00  ; XREF OUT: 0x08060BFC:off_8060BFC, 0x20001C00:unk_20001C00
  08060486  0CF10102          ADD.W   R2, R12, #1
  0806048A  9CF801C0          LDRB.W  R12, [R12,#(byte_20001C01 - 0x20001C00)]  ; XREF OUT: 0x20001C01:byte_20001C01
  0806048E  ACF1040E          SUB.W   LR, R12, #4
  08060492  5FFA8EFE          UXTB.W  LR, LR
  08060496  CDF800E0          STR.W   LR, [SP,#0x28+var_28]
  0806049A  A3F1010E          SUB.W   LR, R3, #1
  0806049E  98F82990          LDRB.W  R9, [R8,#(byte_2000106D - 0x20001044)]  ; XREF OUT: 0x2000106D:byte_2000106D
loc_80604A2:
  ; XREF IN: 0x080604EA(Code_Near_Jump)
  080604A2  B9F1000F          CMP.W   R9, #0
  080604A6  03D0              BEQ     loc_80604B0  ; XREF OUT: 0x080604B0:loc_80604B0
  080604A8  11B9              CBNZ    R1, loc_80604B0  ; XREF OUT: 0x080604B0:loc_80604B0
  080604AA  DDF800C0          LDR.W   R12, [SP,#0x28+var_28]
  080604AE  01E0              B       loc_80604B4  ; XREF OUT: 0x080604B4:loc_80604B4
loc_80604B0:
  ; XREF IN: 0x080604A6(Code_Near_Jump), 0x080604A8(Code_Near_Jump)
  080604B0  92F800C0          LDRB.W  R12, [R2]
loc_80604B4:
  ; XREF IN: 0x080604AE(Code_Near_Jump)
  080604B4  BE42              CMP     R6, R7
  080604B6  03DB              BLT     loc_80604C0  ; XREF OUT: 0x080604C0:loc_80604C0
  080604B8  0CEB070B          ADD.W   R11, R12, R7
  080604BC  5E45              CMP     R6, R11
  080604BE  05DB              BLT     loc_80604CC  ; XREF OUT: 0x080604CC:loc_80604CC
loc_80604C0:
  ; XREF IN: 0x080604B6(Code_Near_Jump)
  080604C0  7145              CMP     R1, LR
  080604C2  0DD1              BNE     loc_80604E0  ; XREF OUT: 0x080604E0:loc_80604E0
  080604C4  B742              CMP     R7, R6
  080604C6  0BDA              BGE     loc_80604E0  ; XREF OUT: 0x080604E0:loc_80604E0
  080604C8  A62E              CMP     R6, #0xA6
  080604CA  09D2              BCS     loc_80604E0  ; XREF OUT: 0x080604E0:loc_80604E0
loc_80604CC:
  ; XREF IN: 0x080604BE(Code_Near_Jump)
  080604CC  DFF83027          LDR.W   R2, =byte_20001F73  ; XREF OUT: 0x08060C00:off_8060C00, 0x20001F73:byte_20001F73
  080604D0  1278              LDRB    R2, [R2]  ; XREF OUT: 0x20001F73:byte_20001F73
  080604D2  5118              ADDS    R1, R2, R1
  080604D4  BCF1000F          CMP.W   R12, #0
  080604D8  08BF              IT EQ
  080604DA  491E              SUBEQ   R1, R1, #1
  080604DC  A170              STRB    R1, [R4,#2]
  080604DE  05E0              B       loc_80604EC  ; XREF OUT: 0x080604EC:loc_80604EC
loc_80604E0:
  ; XREF IN: 0x080604C2(Code_Near_Jump), 0x080604C6(Code_Near_Jump), 0x080604CA(Code_Near_Jump)
  080604E0  6744              ADD     R7, R12
  080604E2  FFB2              UXTB    R7, R7
  080604E4  491C              ADDS    R1, R1, #1
  080604E6  921C              ADDS    R2, R2, #2
  080604E8  9942              CMP     R1, R3
  080604EA  DADB              BLT     loc_80604A2  ; XREF OUT: 0x080604A2:loc_80604A2
loc_80604EC:
  ; XREF IN: 0x08060480(Code_Near_Jump), 0x080604DE(Code_Near_Jump)
  080604EC  1522              MOVS    R2, #0x15
  080604EE  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F72:byte_20001F72
  080604F0  DFF80C07          LDR.W   R0, =byte_20001F73  ; XREF OUT: 0x08060C00:off_8060C00, 0x20001F73:byte_20001F73
  080604F4  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001F73:byte_20001F73
  080604F6  4044              ADD     R0, R8
  080604F8  2E30              ADDS    R0, #0x2E ; '.'
  080604FA  D0F745F8          BL      sub_8030588  ; XREF OUT: 0x08030588:sub_8030588
  080604FE  0028              CMP     R0, #0
  08060500  B3D0              BEQ     loc_806046A  ; XREF OUT: 0x0806046A:loc_806046A
  08060502  A078              LDRB    R0, [R4,#2]
  08060504  40F08000          ORR.W   R0, R0, #0x80
  08060508  A070              STRB    R0, [R4,#2]
  0806050A  AEE7              B       loc_806046A  ; XREF OUT: 0x0806046A:loc_806046A
