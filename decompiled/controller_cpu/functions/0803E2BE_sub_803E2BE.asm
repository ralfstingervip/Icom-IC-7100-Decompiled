; ============================================================================
; Function: sub_803E2BE
; Address:  0x0803E2BE - 0x0803E360 (size=162 bytes, chunks=1)
; Callers (3):
;   <- 0x0803DBDA (sub_803DB9E) [Code_Near_Call]
;   <- 0x0803DE08 (sub_803DDD0) [Code_Near_Call]
;   <- 0x0803DF20 (sub_803DEE4) [Code_Near_Call]
; Callees (3):
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0803A9C0 (sub_803A99A) [Code_Near_Jump]
; ============================================================================

sub_803E2BE:
  ; XREF IN: 0x0803DBDA(Code_Near_Call), 0x0803DE08(Code_Near_Call), 0x0803DF20(Code_Near_Call)
  0803E2BE  10B5              PUSH    {R4,LR}
  0803E2C0  0446              MOV     R4, R0
  0803E2C2  A9B9              CBNZ    R1, loc_803E2F0  ; XREF OUT: 0x0803E2F0:loc_803E2F0
  0803E2C4  A278              LDRB    R2, [R4,#2]
  0803E2C6  6178              LDRB    R1, [R4,#1]
  0803E2C8  2078              LDRB    R0, [R4]
  0803E2CA  F0F7EFFD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803E2CE  E278              LDRB    R2, [R4,#3]
  0803E2D0  6178              LDRB    R1, [R4,#1]
  0803E2D2  2078              LDRB    R0, [R4]
  0803E2D4  F0F711FF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803E2D8  A078              LDRB    R0, [R4,#2]
  0803E2DA  821F              SUBS    R2, R0, #6
  0803E2DC  D2B2              UXTB    R2, R2
  0803E2DE  6078              LDRB    R0, [R4,#1]
  0803E2E0  E178              LDRB    R1, [R4,#3]
  0803E2E2  0818              ADDS    R0, R1, R0
  0803E2E4  411E              SUBS    R1, R0, #1
  0803E2E6  C9B2              UXTB    R1, R1
  0803E2E8  2078              LDRB    R0, [R4]
  0803E2EA  801D              ADDS    R0, R0, #6
  0803E2EC  C0B2              UXTB    R0, R0
  0803E2EE  34E0              B       loc_803E35A  ; XREF OUT: 0x0803E35A:loc_803E35A
loc_803E2F0:
  ; XREF IN: 0x0803E2C2(Code_Near_Jump)
  0803E2F0  0129              CMP     R1, #1
  0803E2F2  18BF              IT NE
  0803E2F4  0229              CMPNE   R1, #2
  0803E2F6  19D1              BNE     loc_803E32C  ; XREF OUT: 0x0803E32C:loc_803E32C
  0803E2F8  A078              LDRB    R0, [R4,#2]
  0803E2FA  821F              SUBS    R2, R0, #6
  0803E2FC  D2B2              UXTB    R2, R2
  0803E2FE  6178              LDRB    R1, [R4,#1]
  0803E300  2078              LDRB    R0, [R4]
  0803E302  801D              ADDS    R0, R0, #6
  0803E304  C0B2              UXTB    R0, R0
  0803E306  F0F7D1FD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803E30A  E278              LDRB    R2, [R4,#3]
  0803E30C  6178              LDRB    R1, [R4,#1]
  0803E30E  2078              LDRB    R0, [R4]
  0803E310  F0F7F3FE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803E314  A078              LDRB    R0, [R4,#2]
  0803E316  821F              SUBS    R2, R0, #6
  0803E318  D2B2              UXTB    R2, R2
  0803E31A  6078              LDRB    R0, [R4,#1]
  0803E31C  E178              LDRB    R1, [R4,#3]
  0803E31E  0818              ADDS    R0, R1, R0
  0803E320  411E              SUBS    R1, R0, #1
  0803E322  C9B2              UXTB    R1, R1
  0803E324  2078              LDRB    R0, [R4]
  0803E326  801D              ADDS    R0, R0, #6
  0803E328  C0B2              UXTB    R0, R0
  0803E32A  16E0              B       loc_803E35A  ; XREF OUT: 0x0803E35A:loc_803E35A
loc_803E32C:
  ; XREF IN: 0x0803E2F6(Code_Near_Jump)
  0803E32C  0329              CMP     R1, #3
  0803E32E  16D1              BNE     locret_803E35E  ; XREF OUT: 0x0803E35E:locret_803E35E
  0803E330  A078              LDRB    R0, [R4,#2]
  0803E332  821F              SUBS    R2, R0, #6
  0803E334  D2B2              UXTB    R2, R2
  0803E336  6178              LDRB    R1, [R4,#1]
  0803E338  2078              LDRB    R0, [R4]
  0803E33A  801D              ADDS    R0, R0, #6
  0803E33C  C0B2              UXTB    R0, R0
  0803E33E  F0F7B5FD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803E342  E278              LDRB    R2, [R4,#3]
  0803E344  6178              LDRB    R1, [R4,#1]
  0803E346  2078              LDRB    R0, [R4]
  0803E348  F0F7D7FE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803E34C  A278              LDRB    R2, [R4,#2]
  0803E34E  6078              LDRB    R0, [R4,#1]
  0803E350  E178              LDRB    R1, [R4,#3]
  0803E352  0818              ADDS    R0, R1, R0
  0803E354  411E              SUBS    R1, R0, #1
  0803E356  C9B2              UXTB    R1, R1
  0803E358  2078              LDRB    R0, [R4]
loc_803E35A:
  ; XREF IN: 0x0803E2EE(Code_Near_Jump), 0x0803E32A(Code_Near_Jump)
  0803E35A  FCF731BB          B.W     loc_803A9C0  ; XREF OUT: 0x0803A9C0:loc_803A9C0
locret_803E35E:
  ; XREF IN: 0x0803E32E(Code_Near_Jump)
  0803E35E  10BD              POP     {R4,PC}
