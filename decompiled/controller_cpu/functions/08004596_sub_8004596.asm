; ============================================================================
; Function: sub_8004596
; Address:  0x08004596 - 0x080045D4 (size=62 bytes, chunks=1)
; Callers (60):
;   <- 0x0802E616 (sub_802E524) [Code_Near_Call]
;   <- 0x0802E630 (sub_802E524) [Code_Near_Call]
;   <- 0x0802E660 (sub_802E524) [Code_Near_Call]
;   <- 0x0802E676 (sub_802E524) [Code_Near_Call]
;   <- 0x0802E68C (sub_802E524) [Code_Near_Call]
;   <- 0x0802E6B4 (sub_802E524) [Code_Near_Call]
;   <- 0x0802E6CE (sub_802E524) [Code_Near_Call]
;   <- 0x0802E930 (sub_802E7BC) [Code_Near_Call]
;   <- 0x0802E94A (sub_802E7BC) [Code_Near_Call]
;   <- 0x0802E974 (sub_802E7BC) [Code_Near_Call]
;   <- 0x0802E98E (sub_802E7BC) [Code_Near_Call]
;   <- 0x0802E9A8 (sub_802E7BC) [Code_Near_Call]
;   <- 0x0802E9C2 (sub_802E7BC) [Code_Near_Call]
;   <- 0x0802EB0A (sub_802EAD4) [Code_Near_Jump]
;   <- 0x0802EC76 (sub_802EC0C) [Code_Near_Call]
;   <- 0x0802EE72 (sub_802EE58) [Code_Near_Jump]
;   <- 0x0802EE84 (sub_802EE58) [Code_Near_Jump]
;   <- 0x0802F09C (sub_802F002) [Code_Near_Call]
;   <- 0x0802F0AC (sub_802F002) [Code_Near_Call]
;   <- 0x0802F0BE (sub_802F002) [Code_Near_Call]
;   <- 0x0802F0F6 (sub_802F002) [Code_Near_Jump]
;   <- 0x0802F39E (sub_802F358) [Code_Near_Call]
;   <- 0x0802F3CC (sub_802F358) [Code_Near_Call]
;   <- 0x0802F43E (sub_802F358) [Code_Near_Call]
;   <- 0x08030148 (sub_8030124) [Code_Near_Call]
;   <- 0x080301B8 (sub_8030124) [Code_Near_Call]
;   <- 0x080301C6 (sub_8030124) [Code_Near_Call]
;   <- 0x080301EC (sub_8030124) [Code_Near_Call]
;   <- 0x0803022A (sub_8030124) [Code_Near_Call]
;   <- 0x08030366 (sub_8030348) [Code_Near_Call]
;   <- 0x08031D60 (sub_8031CEE) [Code_Near_Call]
;   <- 0x0803A57A (sub_803A48C) [Code_Near_Call]
;   <- 0x0803A590 (sub_803A48C) [Code_Near_Call]
;   <- 0x0803A5AE (sub_803A48C) [Code_Near_Call]
;   <- 0x0803A5C4 (sub_803A48C) [Code_Near_Call]
;   <- 0x0803A762 (sub_803A74A) [Code_Near_Jump]
;   <- 0x0803A966 (sub_803A8E2) [Code_Near_Call]
;   <- 0x0803A976 (sub_803A8E2) [Code_Near_Call]
;   <- 0x0803AC04 (sub_803ABC8) [Code_Near_Call]
;   <- 0x0803AC1A (sub_803ABC8) [Code_Near_Call]
;   <- 0x0803AC38 (sub_803ABC8) [Code_Near_Call]
;   <- 0x0803AC4E (sub_803ABC8) [Code_Near_Call]
;   <- 0x0803AD86 (sub_803AC68) [Code_Near_Call]
;   <- 0x0803AD9E (sub_803AC68) [Code_Near_Call]
;   <- 0x0803AE04 (sub_803ADA8) [Code_Near_Call]
;   <- 0x0803AE4A (sub_803ADA8) [Code_Near_Call]
;   <- 0x0803AEB2 (sub_803ADA8) [Code_Near_Call]
;   <- 0x0803AEE2 (sub_803ADA8) [Code_Near_Call]
;   <- 0x0803AF1C (sub_803ADA8) [Code_Near_Call]
;   <- 0x0803AF50 (sub_803ADA8) [Code_Near_Call]
;   ... (10 more callers)
; Callees (3):
;   -> 0x08004130 (App_StartCode_08004130) [Code_Near_Jump]
;   -> 0x08004258 (sub_8004258) [Code_Near_Call]
;   -> 0x080043F2 (sub_80043F2) [Code_Near_Call]
; ============================================================================

sub_8004596:
  ; XREF IN: 0x0802E616(Code_Near_Call), 0x0802E630(Code_Near_Call), 0x0802E660(Code_Near_Call), 0x0802E676(Code_Near_Call), 0x0802E68C(Code_Near_Call), 0x0802E6B4(Code_Near_Call), 0x0802E6CE(Code_Near_Call), 0x0802E930(Code_Near_Call), ... (+52)
  08004596  38B5              PUSH    {R3-R5,LR}
  08004598  4468              LDR     R4, [R0,#4]
  0800459A  D4B1              CBZ     R4, locret_80045D2  ; XREF OUT: 0x080045D2:locret_80045D2
  0800459C  02F00704          AND.W   R4, R2, #7
  080045A0  D208              LSRS    R2, R2, #3
  080045A2  2500              MOVS    R5, R4
  080045A4  03D1              BNE     loc_80045AE  ; XREF OUT: 0x080045AE:loc_80045AE
  080045A6  01B0              ADD     SP, SP, #4
  080045A8  BDE83040          POP.W   {R4,R5,LR}
  080045AC  C0E5              B       App_StartCode_08004130  ; XREF OUT: 0x08004130:App_StartCode_08004130
loc_80045AE:
  ; XREF IN: 0x080045A4(Code_Near_Jump)
  080045AE  052C              CMP     R4, #5
  080045B0  0BD3              BCC     loc_80045CA  ; XREF OUT: 0x080045CA:loc_80045CA
  080045B2  551C              ADDS    R5, R2, #1
  080045B4  EDB2              UXTB    R5, R5
  080045B6  0E2D              CMP     R5, #0xE
  080045B8  07D2              BCS     loc_80045CA  ; XREF OUT: 0x080045CA:loc_80045CA
  080045BA  0093              STR     R3, [SP,#0x10+var_10]
  080045BC  C4F10803          RSB.W   R3, R4, #8
  080045C0  DBB2              UXTB    R3, R3
  080045C2  2A46              MOV     R2, R5
  080045C4  FFF748FE          BL      sub_8004258  ; XREF OUT: 0x08004258:sub_8004258
  080045C8  31BD              POP     {R0,R4,R5,PC}
loc_80045CA:
  ; XREF IN: 0x080045B0(Code_Near_Jump), 0x080045B8(Code_Near_Jump)
  080045CA  0093              STR     R3, [SP,#0x10+var_10]
  080045CC  2346              MOV     R3, R4
  080045CE  FFF710FF          BL      sub_80043F2  ; XREF OUT: 0x080043F2:sub_80043F2
locret_80045D2:
  ; XREF IN: 0x0800459A(Code_Near_Jump)
  080045D2  31BD              POP     {R0,R4,R5,PC}
