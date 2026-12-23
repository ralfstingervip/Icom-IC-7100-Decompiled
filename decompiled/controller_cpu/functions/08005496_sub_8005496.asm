; ============================================================================
; Function: sub_8005496
; Address:  0x08005496 - 0x08005540 (size=170 bytes, chunks=1)
; Callers (4):
;   <- 0x08005494 (sub_8005416) [Code_Near_Jump]
;   <- 0x0802E6FE (sub_802E524) [Code_Near_Jump]
;   <- 0x0803E5D6 (sub_803E570) [Code_Near_Call]
;   <- 0x0803E5FC (sub_803E570) [Code_Near_Call]
; Callees (3):
;   -> 0x08005540 (sub_8005540) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD98 (sub_802FD98) [Code_Near_Call]
; ============================================================================

sub_8005496:
  ; XREF IN: 0x0803E5D6(Code_Near_Call), 0x0803E5FC(Code_Near_Call)
  08005496  2DE9FE4F          PUSH.W  {R1-R11,LR}
  0800549A  0746              MOV     R7, R0
  0800549C  0C46              MOV     R4, R1
  0800549E  9346              MOV     R11, R2
  080054A0  DDF830A0          LDR.W   R10, [SP,#0x30+arg_0]
  080054A4  0D9D              LDR     R5, [SP,#0x30+arg_4]
  080054A6  0E9E              LDR     R6, [SP,#0x30+arg_8]
  080054A8  3D48              LDR     R0, =unk_20001DDC  ; XREF OUT: 0x080055A0:off_80055A0, 0x20001DDC:unk_20001DDC
  080054AA  10F81A00          LDRB.W  R0, [R0,R10,LSL#1]
  080054AE  FF28              CMP     R0, #0xFF
  080054B0  37D1              BNE     loc_8005522  ; XREF OUT: 0x08005522:loc_8005522
  080054B2  5B46              MOV     R3, R11
  080054B4  7A79              LDRB    R2, [R7,#5]
  080054B6  3968              LDR     R1, [R7]
  080054B8  3879              LDRB    R0, [R7,#4]
  080054BA  00F041F8          BL      sub_8005540  ; XREF OUT: 0x08005540:sub_8005540
  080054BE  8046              MOV     R8, R0
  080054C0  B8F1000F          CMP.W   R8, #0
  080054C4  21D1              BNE     loc_800550A  ; XREF OUT: 0x0800550A:loc_800550A
  080054C6  7979              LDRB    R1, [R7,#5]
  080054C8  3868              LDR     R0, [R7]
  080054CA  2AF02DFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080054CE  8146              MOV     R9, R0
  080054D0  0020              MOVS    R0, #0
  080054D2  0190              STR     R0, [SP,#0x30+var_2C]
  080054D4  0090              STR     R0, [SP,#0x30+var_30]
  080054D6  0023              MOVS    R3, #0
  080054D8  4A46              MOV     R2, R9
  080054DA  3968              LDR     R1, [R7]
  080054DC  3879              LDRB    R0, [R7,#4]
  080054DE  2AF05BFC          BL      sub_802FD98  ; XREF OUT: 0x0802FD98:sub_802FD98
  080054E2  ABEB0003          SUB.W   R3, R11, R0
  080054E6  DBB2              UXTB    R3, R3
  080054E8  6279              LDRB    R2, [R4,#5]
  080054EA  2168              LDR     R1, [R4]
  080054EC  2079              LDRB    R0, [R4,#4]
  080054EE  00F027F8          BL      sub_8005540  ; XREF OUT: 0x08005540:sub_8005540
  080054F2  0446              MOV     R4, R0
  080054F4  94B1              CBZ     R4, loc_800551C  ; XREF OUT: 0x0800551C:loc_800551C
  080054F6  0123              MOVS    R3, #1
  080054F8  4A46              MOV     R2, R9
  080054FA  3968              LDR     R1, [R7]
  080054FC  3879              LDRB    R0, [R7,#4]
  080054FE  00F01FF8          BL      sub_8005540  ; XREF OUT: 0x08005540:sub_8005540
  08005502  611E              SUBS    R1, R4, #1
  08005504  01EB0008          ADD.W   R8, R1, R0
  08005508  08E0              B       loc_800551C  ; XREF OUT: 0x0800551C:loc_800551C
loc_800550A:
  ; XREF IN: 0x080054C4(Code_Near_Jump)
  0800550A  0123              MOVS    R3, #1
  0800550C  6279              LDRB    R2, [R4,#5]
  0800550E  2168              LDR     R1, [R4]
  08005510  2079              LDRB    R0, [R4,#4]
  08005512  00F015F8          BL      sub_8005540  ; XREF OUT: 0x08005540:sub_8005540
  08005516  08B1              CBZ     R0, loc_800551C  ; XREF OUT: 0x0800551C:loc_800551C
  08005518  401E              SUBS    R0, R0, #1
  0800551A  8044              ADD     R8, R0
loc_800551C:
  ; XREF IN: 0x080054F4(Code_Near_Jump), 0x08005508(Code_Near_Jump), 0x08005516(Code_Near_Jump)
  0800551C  2048              LDR     R0, =unk_20001DDC  ; XREF OUT: 0x080055A0:off_80055A0, 0x20001DDC:unk_20001DDC
  0800551E  00F81A80          STRB.W  R8, [R0,R10,LSL#1]
loc_8005522:
  ; XREF IN: 0x080054B0(Code_Near_Jump)
  08005522  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  08005526  1E49              LDR     R1, =unk_20001DDC  ; XREF OUT: 0x080055A0:off_80055A0, 0x20001DDC:unk_20001DDC
  08005528  11F81A10          LDRB.W  R1, [R1,R10,LSL#1]
  0800552C  8842              CMP     R0, R1
  0800552E  32BF              ITEE CC
  08005530  0121              MOVCC   R1, #1
  08005532  0020              MOVCS   R0, #0
  08005534  0021              MOVCS   R1, #0
  08005536  2870              STRB    R0, [R5]
  08005538  3170              STRB    R1, [R6]
loc_800553A:
  ; XREF IN: 0x08005494(Code_Near_Jump), 0x0802E6FE(Code_Near_Jump)
  0800553A  03B0              ADD     SP, SP, #0xC
  0800553C  BDE8F08F          POP.W   {R4-R11,PC}
