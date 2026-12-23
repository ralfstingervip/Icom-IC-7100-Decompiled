; ============================================================================
; Function: sub_803A8E2
; Address:  0x0803A8E2 - 0x0803A99A (size=184 bytes, chunks=1)
; Callers (15):
;   <- 0x08057A6E (sub_8057A24) [Code_Near_Call]
;   <- 0x08058304 (sub_8058200) [Code_Near_Call]
;   <- 0x0805835E (sub_8058314) [Code_Near_Call]
;   <- 0x0805841E (sub_80583D8) [Code_Near_Call]
;   <- 0x080585F8 (sub_80585AC) [Code_Near_Call]
;   <- 0x08058BB2 (sub_8058B68) [Code_Near_Call]
;   <- 0x08058CF6 (sub_8058B68) [Code_Near_Call]
;   <- 0x08058F1C (sub_8058ED2) [Code_Near_Call]
;   <- 0x08059020 (sub_8058FD8) [Code_Near_Call]
;   <- 0x080599B4 (sub_8059964) [Code_Near_Call]
;   <- 0x08059C4E (sub_8059BFC) [Code_Near_Call]
;   <- 0x08059E28 (sub_8059DDC) [Code_Near_Call]
;   <- 0x0805A0DC (sub_805A084) [Code_Near_Call]
;   <- 0x0805A332 (sub_805A2E8) [Code_Near_Call]
;   <- 0x0805A3BC (sub_805A370) [Code_Near_Call]
; Callees (7):
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
; ============================================================================

sub_803A8E2:
  ; XREF IN: 0x08057A6E(Code_Near_Call), 0x08058304(Code_Near_Call), 0x0805835E(Code_Near_Call), 0x0805841E(Code_Near_Call), 0x080585F8(Code_Near_Call), 0x08058BB2(Code_Near_Call), 0x08058CF6(Code_Near_Call), 0x08058F1C(Code_Near_Call), ... (+7)
  0803A8E2  2DE9FC41          PUSH.W  {R2-R8,LR}
  0803A8E6  0446              MOV     R4, R0
  0803A8E8  0D46              MOV     R5, R1
  0803A8EA  1E46              MOV     R6, R3
  0803A8EC  032A              CMP     R2, #3
  0803A8EE  15D1              BNE     loc_803A91C  ; XREF OUT: 0x0803A91C:loc_803A91C
  0803A8F0  DFF89C0B          LDR.W   R0, =unk_804BD8C  ; XREF OUT: 0x0803B490:off_803B490, 0x0804BD8C:unk_804BD8C
  0803A8F4  0190              STR     R0, [SP,#0x20+var_1C]
  0803A8F6  3246              MOV     R2, R6
  0803A8F8  01A9              ADD     R1, SP, #0x20+var_1C
  0803A8FA  2046              MOV     R0, R4
  0803A8FC  FFF725FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803A900  A278              LDRB    R2, [R4,#2]
  0803A902  6078              LDRB    R0, [R4,#1]
  0803A904  E178              LDRB    R1, [R4,#3]
  0803A906  0918              ADDS    R1, R1, R0
  0803A908  C9B2              UXTB    R1, R1
  0803A90A  2078              LDRB    R0, [R4]
  0803A90C  F4F7CEFA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803A910  2078              LDRB    R0, [R4]
  0803A912  401C              ADDS    R0, R0, #1
  0803A914  2070              STRB    R0, [R4]
  0803A916  1420              MOVS    R0, #0x14
  0803A918  A070              STRB    R0, [R4,#2]
  0803A91A  37E0              B       loc_803A98C  ; XREF OUT: 0x0803A98C:loc_803A98C
loc_803A91C:
  ; XREF IN: 0x0803A8EE(Code_Near_Jump)
  0803A91C  012A              CMP     R2, #1
  0803A91E  3AD1              BNE     locret_803A996  ; XREF OUT: 0x0803A996:locret_803A996
  0803A920  A278              LDRB    R2, [R4,#2]
  0803A922  6178              LDRB    R1, [R4,#1]
  0803A924  2078              LDRB    R0, [R4]
  0803A926  F4F7C1FA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803A92A  1421              MOVS    R1, #0x14
  0803A92C  6868              LDR     R0, [R5,#4]
  0803A92E  F5F7FBF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803A932  0021              MOVS    R1, #0
  0803A934  0091              STR     R1, [SP,#0x20+var_20]
  0803A936  0023              MOVS    R3, #0
  0803A938  0246              MOV     R2, R0
  0803A93A  6968              LDR     R1, [R5,#4]
  0803A93C  2878              LDRB    R0, [R5]
  0803A93E  F5F723FA          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A942  0746              MOV     R7, R0
  0803A944  0120              MOVS    R0, #1
  0803A946  0090              STR     R0, [SP,#0x20+var_20]
  0803A948  0823              MOVS    R3, #8
  0803A94A  FAB2              UXTB    R2, R7
  0803A94C  6078              LDRB    R0, [R4,#1]
  0803A94E  411C              ADDS    R1, R0, #1
  0803A950  C9B2              UXTB    R1, R1
  0803A952  0220              MOVS    R0, #2
  0803A954  F5F748F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803A958  DFF8348B          LDR.W   R8, =unk_804BD8C  ; XREF OUT: 0x0803B490:off_803B490, 0x0804BD8C:unk_804BD8C
  0803A95C  0023              MOVS    R3, #0
  0803A95E  6278              LDRB    R2, [R4,#1]
  0803A960  1946              MOV     R1, R3
  0803A962  08F10800          ADD.W   R0, R8, #8
  0803A966  C9F716FE          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803A96A  3346              MOV     R3, R6
  0803A96C  6278              LDRB    R2, [R4,#1]
  0803A96E  791C              ADDS    R1, R7, #1
  0803A970  C9B2              UXTB    R1, R1
  0803A972  08F11000          ADD.W   R0, R8, #0x10
  0803A976  C9F70EFE          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803A97A  2078              LDRB    R0, [R4]
  0803A97C  401C              ADDS    R0, R0, #1
  0803A97E  2070              STRB    R0, [R4]
  0803A980  2878              LDRB    R0, [R5]
  0803A982  0128              CMP     R0, #1
  0803A984  02D1              BNE     loc_803A98C  ; XREF OUT: 0x0803A98C:loc_803A98C
  0803A986  6078              LDRB    R0, [R4,#1]
  0803A988  401C              ADDS    R0, R0, #1
  0803A98A  6070              STRB    R0, [R4,#1]
loc_803A98C:
  ; XREF IN: 0x0803A91A(Code_Near_Jump), 0x0803A984(Code_Near_Jump)
  0803A98C  0122              MOVS    R2, #1
  0803A98E  2946              MOV     R1, R5
  0803A990  2046              MOV     R0, R4
  0803A992  FFF71FFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
locret_803A996:
  ; XREF IN: 0x0803A91E(Code_Near_Jump)
  0803A996  BDE8F381          POP.W   {R0,R1,R4-R8,PC}
