; ============================================================================
; Function: sub_803E360
; Address:  0x0803E360 - 0x0803E434 (size=212 bytes, chunks=1)
; Callers (1):
;   <- 0x08040204 (sub_80401BC) [Code_Near_Call]
; Callees (5):
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08030528 (sub_8030528) [Code_Near_Call]
; ============================================================================

sub_803E360:
  ; XREF IN: 0x08040204(Code_Near_Call)
  0803E360  10B5              PUSH    {R4,LR}
  0803E362  86B0              SUB     SP, SP, #0x18
  0803E364  0400              MOVS    R4, R0
  0803E366  63D0              BEQ     loc_803E430  ; XREF OUT: 0x0803E430:loc_803E430
  0803E368  0729              CMP     R1, #7
  0803E36A  06D1              BNE     loc_803E37A  ; XREF OUT: 0x0803E37A:loc_803E37A
  0803E36C  012A              CMP     R2, #1
  0803E36E  0CBF              ITE EQ
  0803E370  0620              MOVEQ   R0, #6
  0803E372  0720              MOVNE   R0, #7
  0803E374  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0803E378  01E0              B       loc_803E37E  ; XREF OUT: 0x0803E37E:loc_803E37E
loc_803E37A:
  ; XREF IN: 0x0803E36A(Code_Near_Jump)
  0803E37A  8DF80810          STRB.W  R1, [SP,#0x20+var_18]
loc_803E37E:
  ; XREF IN: 0x0803E378(Code_Near_Jump)
  0803E37E  0020              MOVS    R0, #0
  0803E380  8DF81100          STRB.W  R0, [SP,#0x20+var_F]
  0803E384  8DF81200          STRB.W  R0, [SP,#0x20+var_E]
  0803E388  2046              MOV     R0, R4
  0803E38A  F2F7C7F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803E38E  8DF81000          STRB.W  R0, [SP,#0x20+var_10]
  0803E392  0394              STR     R4, [SP,#0x20+var_14]
  0803E394  0B20              MOVS    R0, #0xB
  0803E396  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0803E39A  0120              MOVS    R0, #1
  0803E39C  8DF80500          STRB.W  R0, [SP,#0x20+var_1B]
  0803E3A0  0020              MOVS    R0, #0
  0803E3A2  0090              STR     R0, [SP,#0x20+var_20]
  0803E3A4  0023              MOVS    R3, #0
  0803E3A6  9DF81020          LDRB.W  R2, [SP,#0x20+var_10]
  0803E3AA  2146              MOV     R1, R4
  0803E3AC  9DF80800          LDRB.W  R0, [SP,#0x20+var_18]
  0803E3B0  F1F7EAFC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E3B4  8DF80600          STRB.W  R0, [SP,#0x20+var_1A]
  0803E3B8  0020              MOVS    R0, #0
  0803E3BA  8DF80700          STRB.W  R0, [SP,#0x20+var_19]
  0803E3BE  0122              MOVS    R2, #1
  0803E3C0  02A9              ADD     R1, SP, #0x20+var_18
  0803E3C2  01A8              ADD     R0, SP, #0x20+var_1C
  0803E3C4  FCF706F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E3C8  454C              LDR     R4, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
  0803E3CA  9DF80800          LDRB.W  R0, [SP,#0x20+var_18]
  0803E3CE  0628              CMP     R0, #6
  0803E3D0  05D0              BEQ     loc_803E3DE  ; XREF OUT: 0x0803E3DE:loc_803E3DE
  0803E3D2  1421              MOVS    R1, #0x14
  0803E3D4  04F10B00          ADD.W   R0, R4, #0xB
  0803E3D8  F1F7A6FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803E3DC  04E0              B       loc_803E3E8  ; XREF OUT: 0x0803E3E8:loc_803E3E8
loc_803E3DE:
  ; XREF IN: 0x0803E3D0(Code_Near_Jump)
  0803E3DE  1421              MOVS    R1, #0x14
  0803E3E0  04F10B00          ADD.W   R0, R4, #0xB
  0803E3E4  F2F7A0F8          BL      sub_8030528  ; XREF OUT: 0x08030528:sub_8030528
loc_803E3E8:
  ; XREF IN: 0x0803E3DC(Code_Near_Jump)
  0803E3E8  8DF81000          STRB.W  R0, [SP,#0x20+var_10]
  0803E3EC  04F20B00          ADDW    R0, R4, #0xB
  0803E3F0  0390              STR     R0, [SP,#0x20+var_14]
  0803E3F2  9DF80400          LDRB.W  R0, [SP,#0x20+var_1C]
  0803E3F6  9DF80610          LDRB.W  R1, [SP,#0x20+var_1A]
  0803E3FA  0818              ADDS    R0, R1, R0
  0803E3FC  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0803E400  0120              MOVS    R0, #1
  0803E402  8DF80500          STRB.W  R0, [SP,#0x20+var_1B]
  0803E406  0020              MOVS    R0, #0
  0803E408  0090              STR     R0, [SP,#0x20+var_20]
  0803E40A  0023              MOVS    R3, #0
  0803E40C  9DF81020          LDRB.W  R2, [SP,#0x20+var_10]
  0803E410  04F10B01          ADD.W   R1, R4, #0xB
  0803E414  9DF80800          LDRB.W  R0, [SP,#0x20+var_18]
  0803E418  F1F7B6FC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E41C  8DF80600          STRB.W  R0, [SP,#0x20+var_1A]
  0803E420  0020              MOVS    R0, #0
  0803E422  8DF80700          STRB.W  R0, [SP,#0x20+var_19]
  0803E426  0122              MOVS    R2, #1
  0803E428  02A9              ADD     R1, SP, #0x20+var_18
  0803E42A  01A8              ADD     R0, SP, #0x20+var_1C
  0803E42C  FCF7D2F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803E430:
  ; XREF IN: 0x0803E366(Code_Near_Jump)
  0803E430  06B0              ADD     SP, SP, #0x18
  0803E432  10BD              POP     {R4,PC}
