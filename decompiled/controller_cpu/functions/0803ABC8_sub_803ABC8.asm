; ============================================================================
; Function: sub_803ABC8
; Address:  0x0803ABC8 - 0x0803AC5C (size=148 bytes, chunks=1)
; Callers (5):
;   <- 0x0803AC62 (sub_803AC5C) [Code_Near_Jump]
;   <- 0x0803BE24 (sub_803BDA6) [Code_Near_Call]
;   <- 0x0803BEE6 (sub_803BDA6) [Code_Near_Call]
;   <- 0x0803BF36 (sub_803BDA6) [Code_Near_Call]
;   <- 0x0803BFF6 (sub_803BDA6) [Code_Near_Call]
; Callees (3):
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0803AB20 (sub_803AB20) [Code_Near_Jump]
; ============================================================================

sub_803ABC8:
  ; XREF IN: 0x0803AC62(Code_Near_Jump), 0x0803BE24(Code_Near_Call), 0x0803BEE6(Code_Near_Call), 0x0803BF36(Code_Near_Call), 0x0803BFF6(Code_Near_Call)
  0803ABC8  38B5              PUSH    {R3-R5,LR}
  0803ABCA  0446              MOV     R4, R0
  0803ABCC  A278              LDRB    R2, [R4,#2]
  0803ABCE  0B2A              CMP     R2, #0xB
  0803ABD0  24BF              ITT CS
  0803ABD2  E378              LDRBCS  R3, [R4,#3]
  0803ABD4  0B2B              CMPCS   R3, #0xB
  0803ABD6  40D3              BCC     locret_803AC5A  ; XREF OUT: 0x0803AC5A:locret_803AC5A
  0803ABD8  51B1              CBZ     R1, loc_803ABF0  ; XREF OUT: 0x0803ABF0:loc_803ABF0
  0803ABDA  0229              CMP     R1, #2
  0803ABDC  01D0              BEQ     loc_803ABE2  ; XREF OUT: 0x0803ABE2:loc_803ABE2
  0803ABDE  07D3              BCC     loc_803ABF0  ; XREF OUT: 0x0803ABF0:loc_803ABF0
  0803ABE0  31BD              POP     {R0,R4,R5,PC}
loc_803ABE2:
  ; XREF IN: 0x0803ABDC(Code_Near_Jump)
  0803ABE2  6178              LDRB    R1, [R4,#1]
  0803ABE4  2078              LDRB    R0, [R4]
  0803ABE6  F5F73AFA          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0803ABEA  DFF8C05D          LDR.W   R5, =unk_804BCF4  ; XREF OUT: 0x0803B9AC:off_803B9AC, 0x0804BCF4:unk_804BCF4
  0803ABEE  05E0              B       loc_803ABFC  ; XREF OUT: 0x0803ABFC:loc_803ABFC
loc_803ABF0:
  ; XREF IN: 0x0803ABD8(Code_Near_Jump), 0x0803ABDE(Code_Near_Jump)
  0803ABF0  6178              LDRB    R1, [R4,#1]
  0803ABF2  2078              LDRB    R0, [R4]
  0803ABF4  F5F733FA          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0803ABF8  DFF8B45D          LDR.W   R5, =unk_804BD34  ; XREF OUT: 0x0803B9B0:off_803B9B0, 0x0804BD34:unk_804BD34
loc_803ABFC:
  ; XREF IN: 0x0803ABEE(Code_Near_Jump)
  0803ABFC  0023              MOVS    R3, #0
  0803ABFE  6278              LDRB    R2, [R4,#1]
  0803AC00  2178              LDRB    R1, [R4]
  0803AC02  2846              MOV     R0, R5
  0803AC04  C9F7C7FC          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AC08  0023              MOVS    R3, #0
  0803AC0A  6278              LDRB    R2, [R4,#1]
  0803AC0C  2078              LDRB    R0, [R4]
  0803AC0E  A178              LDRB    R1, [R4,#2]
  0803AC10  0818              ADDS    R0, R1, R0
  0803AC12  411F              SUBS    R1, R0, #5
  0803AC14  C9B2              UXTB    R1, R1
  0803AC16  05F10800          ADD.W   R0, R5, #8
  0803AC1A  C9F7BCFC          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AC1E  0023              MOVS    R3, #0
  0803AC20  6078              LDRB    R0, [R4,#1]
  0803AC22  E178              LDRB    R1, [R4,#3]
  0803AC24  0818              ADDS    R0, R1, R0
  0803AC26  421F              SUBS    R2, R0, #5
  0803AC28  D2B2              UXTB    R2, R2
  0803AC2A  2078              LDRB    R0, [R4]
  0803AC2C  A178              LDRB    R1, [R4,#2]
  0803AC2E  0818              ADDS    R0, R1, R0
  0803AC30  411F              SUBS    R1, R0, #5
  0803AC32  C9B2              UXTB    R1, R1
  0803AC34  05F11000          ADD.W   R0, R5, #0x10
  0803AC38  C9F7ADFC          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AC3C  0023              MOVS    R3, #0
  0803AC3E  6078              LDRB    R0, [R4,#1]
  0803AC40  E178              LDRB    R1, [R4,#3]
  0803AC42  0818              ADDS    R0, R1, R0
  0803AC44  421F              SUBS    R2, R0, #5
  0803AC46  D2B2              UXTB    R2, R2
  0803AC48  2178              LDRB    R1, [R4]
  0803AC4A  05F11800          ADD.W   R0, R5, #0x18
  0803AC4E  C9F7A2FC          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AC52  2046              MOV     R0, R4
  0803AC54  BDE83240          POP.W   {R1,R4,R5,LR}
  0803AC58  62E7              B       sub_803AB20  ; XREF OUT: 0x0803AB20:sub_803AB20
locret_803AC5A:
  ; XREF IN: 0x0803ABD6(Code_Near_Jump)
  0803AC5A  31BD              POP     {R0,R4,R5,PC}
