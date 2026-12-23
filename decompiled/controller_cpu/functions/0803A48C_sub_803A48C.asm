; ============================================================================
; Function: sub_803A48C
; Address:  0x0803A48C - 0x0803A5D4 (size=328 bytes, chunks=1)
; Callers (77):
;   <- 0x080340E0 (sub_8034050) [Code_Near_Call]
;   <- 0x080352DA (sub_803520E) [Code_Near_Call]
;   <- 0x08035444 (sub_803520E) [Code_Near_Call]
;   <- 0x08035500 (sub_803520E) [Code_Near_Call]
;   <- 0x080357B4 (sub_803520E) [Code_Near_Call]
;   <- 0x08035870 (sub_803520E) [Code_Near_Call]
;   <- 0x0803592C (sub_803520E) [Code_Near_Call]
;   <- 0x08036616 (sub_8036142) [Code_Near_Call]
;   <- 0x080366AE (sub_8036142) [Code_Near_Call]
;   <- 0x0803710E (sub_8036142) [Code_Near_Call]
;   <- 0x08037160 (sub_8036142) [Code_Near_Call]
;   <- 0x0803732E (sub_8036142) [Code_Near_Call]
;   <- 0x08037370 (sub_8036142) [Code_Near_Call]
;   <- 0x08037442 (sub_8036142) [Code_Near_Call]
;   <- 0x080374B8 (sub_8036142) [Code_Near_Call]
;   <- 0x08037AB2 (sub_8036142) [Code_Near_Call]
;   <- 0x08037C24 (sub_8036142) [Code_Near_Call]
;   <- 0x08037DAA (sub_8036142) [Code_Near_Call]
;   <- 0x08037FF6 (sub_8036142) [Code_Near_Call]
;   <- 0x080380A6 (sub_8036142) [Code_Near_Call]
;   <- 0x0803811C (sub_8036142) [Code_Near_Call]
;   <- 0x08038146 (sub_8036142) [Code_Near_Call]
;   <- 0x080388A0 (sub_8036142) [Code_Near_Call]
;   <- 0x08038BDC (sub_8036142) [Code_Near_Call]
;   <- 0x0803925A (sub_8036142) [Code_Near_Call]
;   <- 0x08039650 (sub_8036142) [Code_Near_Call]
;   <- 0x08039670 (sub_8036142) [Code_Near_Call]
;   <- 0x080396B8 (sub_8036142) [Code_Near_Call]
;   <- 0x0803A1C4 (sub_803A12C) [Code_Near_Call]
;   <- 0x0803AAB4 (sub_803AA9A) [Code_Near_Call]
;   <- 0x0803BDC6 (sub_803BDA6) [Code_Near_Call]
;   <- 0x0803C216 (sub_803C1F4) [Code_Near_Call]
;   <- 0x0803C720 (sub_803C704) [Code_Near_Call]
;   <- 0x0803C87E (sub_803C850) [Code_Near_Call]
;   <- 0x0803C9F2 (sub_803C9E0) [Code_Near_Call]
;   <- 0x0803CEE4 (sub_803CECC) [Code_Near_Call]
;   <- 0x0803D0E6 (sub_803D0CC) [Code_Near_Call]
;   <- 0x0803D1FA (sub_803D1DE) [Code_Near_Call]
;   <- 0x0803DAEA (sub_803DAAE) [Code_Near_Call]
;   <- 0x0803DCE6 (sub_803DCB4) [Code_Near_Call]
;   <- 0x0803DFEE (sub_803DFB6) [Code_Near_Call]
;   <- 0x0803E216 (sub_803E128) [Code_Near_Call]
;   <- 0x080401FA (sub_80401BC) [Code_Near_Call]
;   <- 0x0804027C (sub_8040234) [Code_Near_Call]
;   <- 0x080402A8 (sub_8040234) [Code_Near_Call]
;   <- 0x08040406 (sub_80403BE) [Code_Near_Call]
;   <- 0x08040432 (sub_80403BE) [Code_Near_Call]
;   <- 0x080440EA (sub_8043F1C) [Code_Near_Call]
;   <- 0x08057CF2 (sub_8057A7A) [Code_Near_Call]
;   <- 0x08058132 (sub_8057F68) [Code_Near_Call]
;   ... (27 more callers)
; Callees (8):
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Jump]
;   -> 0x0803A99A (sub_803A99A) [Code_Near_Jump]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0803A9DA (sub_803A9DA) [Code_Near_Jump]
; ============================================================================

sub_803A48C:
  ; XREF IN: 0x080340E0(Code_Near_Call), 0x080352DA(Code_Near_Call), 0x08035444(Code_Near_Call), 0x08035500(Code_Near_Call), 0x080357B4(Code_Near_Call), 0x08035870(Code_Near_Call), 0x0803592C(Code_Near_Call), 0x08036616(Code_Near_Call), ... (+69)
  0803A48C  F8B5              PUSH    {R3-R7,LR}
  0803A48E  0446              MOV     R4, R0
  0803A490  0D46              MOV     R5, R1
  0803A492  002C              CMP     R4, #0
  0803A494  18BF              IT NE
  0803A496  002D              CMPNE   R5, #0
  0803A498  00F09B80          BEQ.W   locret_803A5D2  ; XREF OUT: 0x0803A5D2:locret_803A5D2
  0803A49C  05F00300          AND.W   R0, R5, #3
  0803A4A0  0128              CMP     R0, #1
  0803A4A2  0BD1              BNE     loc_803A4BC  ; XREF OUT: 0x0803A4BC:loc_803A4BC
  0803A4A4  6807              LSLS    R0, R5, #0x1D
  0803A4A6  07D5              BPL     loc_803A4B8  ; XREF OUT: 0x0803A4B8:loc_803A4B8
  0803A4A8  0120              MOVS    R0, #1
  0803A4AA  0090              STR     R0, [SP,#0x18+var_18]
  0803A4AC  E378              LDRB    R3, [R4,#3]
  0803A4AE  A278              LDRB    R2, [R4,#2]
  0803A4B0  6178              LDRB    R1, [R4,#1]
  0803A4B2  2078              LDRB    R0, [R4]
  0803A4B4  F5F798FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_803A4B8:
  ; XREF IN: 0x0803A4A6(Code_Near_Jump)
  0803A4B8  0026              MOVS    R6, #0
  0803A4BA  06E0              B       loc_803A4CA  ; XREF OUT: 0x0803A4CA:loc_803A4CA
loc_803A4BC:
  ; XREF IN: 0x0803A4A2(Code_Near_Jump)
  0803A4BC  E378              LDRB    R3, [R4,#3]
  0803A4BE  A278              LDRB    R2, [R4,#2]
  0803A4C0  6178              LDRB    R1, [R4,#1]
  0803A4C2  2078              LDRB    R0, [R4]
  0803A4C4  F5F7CBFD          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0803A4C8  0126              MOVS    R6, #1
loc_803A4CA:
  ; XREF IN: 0x0803A4BA(Code_Near_Jump)
  0803A4CA  A806              LSLS    R0, R5, #0x1A
  0803A4CC  40F18180          BPL.W   locret_803A5D2  ; XREF OUT: 0x0803A5D2:locret_803A5D2
  0803A4D0  2807              LSLS    R0, R5, #0x1C
  0803A4D2  44D5              BPL     loc_803A55E  ; XREF OUT: 0x0803A55E:loc_803A55E
  0803A4D4  6078              LDRB    R0, [R4,#1]
  0803A4D6  2778              LDRB    R7, [R4]
  0803A4D8  A907              LSLS    R1, R5, #0x1E
  0803A4DA  05D5              BPL     loc_803A4E8  ; XREF OUT: 0x0803A4E8:loc_803A4E8
  0803A4DC  DFF8085D          LDR.W   R5, =0x802F0D0  ; XREF OUT: 0x0803B1E8:dword_803B1E8
  0803A4E0  3346              MOV     R3, R6
  0803A4E2  0246              MOV     R2, R0
  0803A4E4  3946              MOV     R1, R7
  0803A4E6  47E0              B       loc_803A578  ; XREF OUT: 0x0803A578:loc_803A578
loc_803A4E8:
  ; XREF IN: 0x0803A4DA(Code_Near_Jump)
  0803A4E8  0096              STR     R6, [SP,#0x18+var_18]
  0803A4EA  E178              LDRB    R1, [R4,#3]
  0803A4EC  8B1E              SUBS    R3, R1, #2
  0803A4EE  DBB2              UXTB    R3, R3
  0803A4F0  A178              LDRB    R1, [R4,#2]
  0803A4F2  8A1E              SUBS    R2, R1, #2
  0803A4F4  D2B2              UXTB    R2, R2
  0803A4F6  411C              ADDS    R1, R0, #1
  0803A4F8  C9B2              UXTB    R1, R1
  0803A4FA  781C              ADDS    R0, R7, #1
  0803A4FC  C0B2              UXTB    R0, R0
  0803A4FE  F5F773FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803A502  A078              LDRB    R0, [R4,#2]
  0803A504  021F              SUBS    R2, R0, #4
  0803A506  D2B2              UXTB    R2, R2
  0803A508  6178              LDRB    R1, [R4,#1]
  0803A50A  2078              LDRB    R0, [R4]
  0803A50C  801C              ADDS    R0, R0, #2
  0803A50E  C0B2              UXTB    R0, R0
  0803A510  F4F7CCFC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803A514  A078              LDRB    R0, [R4,#2]
  0803A516  021F              SUBS    R2, R0, #4
  0803A518  D2B2              UXTB    R2, R2
  0803A51A  6078              LDRB    R0, [R4,#1]
  0803A51C  E178              LDRB    R1, [R4,#3]
  0803A51E  0818              ADDS    R0, R1, R0
  0803A520  411E              SUBS    R1, R0, #1
  0803A522  C9B2              UXTB    R1, R1
  0803A524  2078              LDRB    R0, [R4]
  0803A526  801C              ADDS    R0, R0, #2
  0803A528  C0B2              UXTB    R0, R0
  0803A52A  F4F7BFFC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803A52E  E078              LDRB    R0, [R4,#3]
  0803A530  021F              SUBS    R2, R0, #4
  0803A532  D2B2              UXTB    R2, R2
  0803A534  6078              LDRB    R0, [R4,#1]
  0803A536  811C              ADDS    R1, R0, #2
  0803A538  C9B2              UXTB    R1, R1
  0803A53A  2078              LDRB    R0, [R4]
  0803A53C  F4F7DDFD          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803A540  E078              LDRB    R0, [R4,#3]
  0803A542  021F              SUBS    R2, R0, #4
  0803A544  D2B2              UXTB    R2, R2
  0803A546  6078              LDRB    R0, [R4,#1]
  0803A548  811C              ADDS    R1, R0, #2
  0803A54A  C9B2              UXTB    R1, R1
  0803A54C  2078              LDRB    R0, [R4]
  0803A54E  A378              LDRB    R3, [R4,#2]
  0803A550  1818              ADDS    R0, R3, R0
  0803A552  401E              SUBS    R0, R0, #1
  0803A554  C0B2              UXTB    R0, R0
  0803A556  BDE8F840          POP.W   {R3-R7,LR}
  0803A55A  F4F7CEBD          B.W     sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
loc_803A55E:
  ; XREF IN: 0x0803A4D2(Code_Near_Jump)
  0803A55E  6807              LSLS    R0, R5, #0x1D
  0803A560  05D5              BPL     loc_803A56E  ; XREF OUT: 0x0803A56E:loc_803A56E
  0803A562  A807              LSLS    R0, R5, #0x1E
  0803A564  35D5              BPL     locret_803A5D2  ; XREF OUT: 0x0803A5D2:locret_803A5D2
  0803A566  2046              MOV     R0, R4
  0803A568  BDE8F240          POP.W   {R1,R4-R7,LR}
  0803A56C  15E2              B       sub_803A99A  ; XREF OUT: 0x0803A99A:sub_803A99A
loc_803A56E:
  ; XREF IN: 0x0803A560(Code_Near_Jump)
  0803A56E  DFF8785C          LDR.W   R5, =0x802F0D0  ; XREF OUT: 0x0803B1E8:dword_803B1E8
  0803A572  3346              MOV     R3, R6
  0803A574  6278              LDRB    R2, [R4,#1]
  0803A576  2178              LDRB    R1, [R4]
loc_803A578:
  ; XREF IN: 0x0803A4E6(Code_Near_Jump)
  0803A578  2846              MOV     R0, R5
  0803A57A  CAF70CF8          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803A57E  3346              MOV     R3, R6
  0803A580  6278              LDRB    R2, [R4,#1]
  0803A582  2078              LDRB    R0, [R4]
  0803A584  A178              LDRB    R1, [R4,#2]
  0803A586  0818              ADDS    R0, R1, R0
  0803A588  011F              SUBS    R1, R0, #4
  0803A58A  C9B2              UXTB    R1, R1
  0803A58C  05F10800          ADD.W   R0, R5, #8
  0803A590  CAF701F8          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803A594  3346              MOV     R3, R6
  0803A596  6078              LDRB    R0, [R4,#1]
  0803A598  E178              LDRB    R1, [R4,#3]
  0803A59A  0818              ADDS    R0, R1, R0
  0803A59C  021F              SUBS    R2, R0, #4
  0803A59E  D2B2              UXTB    R2, R2
  0803A5A0  2078              LDRB    R0, [R4]
  0803A5A2  A178              LDRB    R1, [R4,#2]
  0803A5A4  0818              ADDS    R0, R1, R0
  0803A5A6  011F              SUBS    R1, R0, #4
  0803A5A8  C9B2              UXTB    R1, R1
  0803A5AA  05F11000          ADD.W   R0, R5, #0x10
  0803A5AE  C9F7F2FF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803A5B2  3346              MOV     R3, R6
  0803A5B4  6078              LDRB    R0, [R4,#1]
  0803A5B6  E178              LDRB    R1, [R4,#3]
  0803A5B8  0818              ADDS    R0, R1, R0
  0803A5BA  021F              SUBS    R2, R0, #4
  0803A5BC  D2B2              UXTB    R2, R2
  0803A5BE  2178              LDRB    R1, [R4]
  0803A5C0  05F11800          ADD.W   R0, R5, #0x18
  0803A5C4  C9F7E7FF          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803A5C8  3146              MOV     R1, R6
  0803A5CA  2046              MOV     R0, R4
  0803A5CC  BDE8F440          POP.W   {R2,R4-R7,LR}
  0803A5D0  03E2              B       sub_803A9DA  ; XREF OUT: 0x0803A9DA:sub_803A9DA
locret_803A5D2:
  ; XREF IN: 0x0803A498(Code_Near_Jump), 0x0803A4CC(Code_Near_Jump), 0x0803A564(Code_Near_Jump)
  0803A5D2  F1BD              POP     {R0,R4-R7,PC}
