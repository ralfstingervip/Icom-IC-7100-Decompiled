; ============================================================================
; Function: sub_802F2E2
; Address:  0x0802F2E2 - 0x0802F352 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0x08033F60 (sub_8033990) [Code_Near_Call]
; Callees (4):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD98 (sub_802FD98) [Code_Near_Call]
;   -> 0x0802FFD2 (sub_802FFD2) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

sub_802F2E2:
  ; XREF IN: 0x08033F60(Code_Near_Call)
  0802F2E2  71B5              PUSH    {R0,R4-R6,LR}
  0802F2E4  83B0              SUB     SP, SP, #0xC
  0802F2E6  0C46              MOV     R4, R1
  0802F2E8  1A4D              LDR     R5, =unk_20001044  ; XREF OUT: 0x0802F354:off_802F354, 0x20001044:unk_20001044
  0802F2EA  687A              LDRB    R0, [R5,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0802F2EC  0106              LSLS    R1, R0, #0x18
  0802F2EE  04D5              BPL     loc_802F2FA  ; XREF OUT: 0x0802F2FA:loc_802F2FA
  0802F2F0  8006              LSLS    R0, R0, #0x1A
  0802F2F2  4CBF              ITE MI
  0802F2F4  0826              MOVMI   R6, #8
  0802F2F6  0726              MOVPL   R6, #7
  0802F2F8  00E0              B       loc_802F2FC  ; XREF OUT: 0x0802F2FC:loc_802F2FC
loc_802F2FA:
  ; XREF IN: 0x0802F2EE(Code_Near_Jump)
  0802F2FA  0326              MOVS    R6, #3
loc_802F2FC:
  ; XREF IN: 0x0802F2F8(Code_Near_Jump)
  0802F2FC  1021              MOVS    R1, #0x10
  0802F2FE  05F14100          ADD.W   R0, R5, #0x41 ; 'A'
  0802F302  00F011FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0802F306  0021              MOVS    R1, #0
  0802F308  0191              STR     R1, [SP,#0x20+var_1C]
  0802F30A  0091              STR     R1, [SP,#0x20+var_20]
  0802F30C  0023              MOVS    R3, #0
  0802F30E  0246              MOV     R2, R0
  0802F310  05F14101          ADD.W   R1, R5, #0x41 ; 'A'
  0802F314  3046              MOV     R0, R6
  0802F316  00F03FFD          BL      sub_802FD98  ; XREF OUT: 0x0802FD98:sub_802FD98
  0802F31A  C0B2              UXTB    R0, R0
  0802F31C  8E28              CMP     R0, #0x8E
  0802F31E  0BD3              BCC     loc_802F338  ; XREF OUT: 0x0802F338:loc_802F338
  0802F320  0020              MOVS    R0, #0
  0802F322  0190              STR     R0, [SP,#0x20+var_1C]
  0802F324  64B2              SXTB    R4, R4
  0802F326  0094              STR     R4, [SP,#0x20+var_20]
  0802F328  C723              MOVS    R3, #0xC7
  0802F32A  1022              MOVS    R2, #0x10
  0802F32C  05F14101          ADD.W   R1, R5, #0x41 ; 'A'
  0802F330  3046              MOV     R0, R6
  0802F332  00F04EFE          BL      sub_802FFD2  ; XREF OUT: 0x0802FFD2:sub_802FFD2
  0802F336  0AE0              B       loc_802F34E  ; XREF OUT: 0x0802F34E:loc_802F34E
loc_802F338:
  ; XREF IN: 0x0802F31E(Code_Near_Jump)
  0802F338  0020              MOVS    R0, #0
  0802F33A  0190              STR     R0, [SP,#0x20+var_1C]
  0802F33C  64B2              SXTB    R4, R4
  0802F33E  0094              STR     R4, [SP,#0x20+var_20]
  0802F340  03AB              ADD     R3, SP, #0x20+var_14
  0802F342  1022              MOVS    R2, #0x10
  0802F344  05F14101          ADD.W   R1, R5, #0x41 ; 'A'
  0802F348  3046              MOV     R0, R6
  0802F34A  D5F729FC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
loc_802F34E:
  ; XREF IN: 0x0802F336(Code_Near_Jump)
  0802F34E  04B0              ADD     SP, SP, #0x10
  0802F350  70BD              POP     {R4-R6,PC}
