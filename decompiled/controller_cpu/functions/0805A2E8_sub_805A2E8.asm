; ============================================================================
; Function: sub_805A2E8
; Address:  0x0805A2E8 - 0x0805A364 (size=124 bytes, chunks=1)
; Callees (3):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x08058EC0 (sub_8058B68) [Code_Near_Jump]
; ============================================================================

sub_805A2E8:
  ; XREF IN: 0x080408DC(Data_Offset)
  0805A2E8  30B5              PUSH    {R4,R5,LR}
  0805A2EA  85B0              SUB     SP, SP, #0x14
  0805A2EC  0020              MOVS    R0, #0
  0805A2EE  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A2F2  5820              MOVS    R0, #0x58 ; 'X'
  0805A2F4  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A2F8  C820              MOVS    R0, #0xC8
  0805A2FA  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A2FE  0820              MOVS    R0, #8
  0805A300  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  0805A304  0220              MOVS    R0, #2
  0805A306  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A30A  B24C              LDR     R4, =unk_20001044  ; XREF OUT: 0x0805A5D4:off_805A5D4, 0x20001044:unk_20001044
  0805A30C  04F29E05          ADDW    R5, R4, #0x9E
  0805A310  1421              MOVS    R1, #0x14
  0805A312  2846              MOV     R0, R5
  0805A314  D5F708FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A318  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A31C  0295              STR     R5, [SP,#0x20+var_18]
  0805A31E  0020              MOVS    R0, #0
  0805A320  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A324  8DF80E00          STRB.W  R0, [SP,#0x20+var_12]
  0805A328  2DB1              CBZ     R5, loc_805A336  ; XREF OUT: 0x0805A336:loc_805A336
  0805A32A  0023              MOVS    R3, #0
  0805A32C  0122              MOVS    R2, #1
  0805A32E  01A9              ADD     R1, SP, #0x20+var_1C
  0805A330  00A8              ADD     R0, SP, #0x20+var_20
  0805A332  E0F7D6FA          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
loc_805A336:
  ; XREF IN: 0x0805A328(Code_Near_Jump)
  0805A336  0020              MOVS    R0, #0
  0805A338  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A33C  6520              MOVS    R0, #0x65 ; 'e'
  0805A33E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A342  C820              MOVS    R0, #0xC8
  0805A344  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A348  0020              MOVS    R0, #0
  0805A34A  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A34E  0220              MOVS    R0, #2
  0805A350  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A354  1820              MOVS    R0, #0x18
  0805A356  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A35A  04F2B200          ADDW    R0, R4, #0xB2
  0805A35E  0290              STR     R0, [SP,#0x20+var_18]
  0805A360  FEF7AEBD          B.W     loc_8058EC0  ; XREF OUT: 0x08058EC0:loc_8058EC0
