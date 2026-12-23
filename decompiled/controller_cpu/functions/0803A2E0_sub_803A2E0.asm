; ============================================================================
; Function: sub_803A2E0
; Address:  0x0803A2E0 - 0x0803A440 (size=352 bytes, chunks=1)
; Callers (1):
;   <- 0x08036FDC (sub_8036142) [Code_Near_Call]
; Callees (4):
;   -> 0x08030650 (sub_8030650) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

sub_803A2E0:
  ; XREF IN: 0x08036FDC(Code_Near_Call)
  0803A2E0  2DE9F84F          PUSH.W  {R3-R11,LR}
  0803A2E4  84B0              SUB     SP, SP, #0x10
  0803A2E6  0446              MOV     R4, R0
  0803A2E8  8A46              MOV     R10, R1
  0803A2EA  1646              MOV     R6, R2
  0803A2EC  02A8              ADD     R0, SP, #0x38+var_30
  0803A2EE  0FF29811          ADR.W   R1, asc_803A488; "  "  ; XREF OUT: 0x0803A488:asc_803A488
  0803A2F2  0A88              LDRH    R2, [R1]; "  "  ; XREF OUT: 0x0803A488:asc_803A488
  0803A2F4  0280              STRH    R2, [R0]
  0803A2F6  0027              MOVS    R7, #0
  0803A2F8  DFF86081          LDR.W   R8, =unk_20001C00  ; XREF OUT: 0x0803A45C:off_803A45C, 0x20001C00:unk_20001C00
  0803A2FC  0DF10809          ADD.W   R9, SP, #0x38+var_30
  0803A300  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  0803A304  0128              CMP     R0, #1
  0803A306  C0F29880          BLT.W   loc_803A43A  ; XREF OUT: 0x0803A43A:loc_803A43A
loc_803A30A:
  ; XREF IN: 0x0803A436(Code_Near_Jump)
  0803A30A  4FF0010B          MOV.W   R11, #1
  0803A30E  BD19              ADDS    R5, R7, R6
  0803A310  9DF83800          LDRB.W  R0, [SP,#0x38+arg_0]
  0803A314  9DF83C10          LDRB.W  R1, [SP,#0x38+arg_4]
  0803A318  C919              ADDS    R1, R1, R7
  0803A31A  8842              CMP     R0, R1
  0803A31C  2846              MOV     R0, R5
  0803A31E  33D1              BNE     loc_803A388  ; XREF OUT: 0x0803A388:loc_803A388
  0803A320  F6F796F9          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  0803A324  0128              CMP     R0, #1
  0803A326  08D1              BNE     loc_803A33A  ; XREF OUT: 0x0803A33A:loc_803A33A
  0803A328  4FF0020B          MOV.W   R11, #2
  0803A32C  B85D              LDRB    R0, [R7,R6]
  0803A32E  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803A332  6878              LDRB    R0, [R5,#1]
  0803A334  89F80100          STRB.W  R0, [R9,#1]
  0803A338  02E0              B       loc_803A340  ; XREF OUT: 0x0803A340:loc_803A340
loc_803A33A:
  ; XREF IN: 0x0803A326(Code_Near_Jump)
  0803A33A  B85D              LDRB    R0, [R7,R6]
  0803A33C  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
loc_803A340:
  ; XREF IN: 0x0803A338(Code_Near_Jump)
  0803A340  0020              MOVS    R0, #0
  0803A342  0090              STR     R0, [SP,#0x38+var_38]
  0803A344  0023              MOVS    R3, #0
  0803A346  5A46              MOV     R2, R11
  0803A348  02A9              ADD     R1, SP, #0x38+var_30
  0803A34A  5046              MOV     R0, R10
  0803A34C  F5F71CFD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A350  3E49              LDR     R1, =unk_20001044  ; XREF OUT: 0x0803A44C:off_803A44C, 0x20001044:unk_20001044
  0803A352  91F82A10          LDRB.W  R1, [R1,#(byte_2000106E - 0x20001044)]  ; XREF OUT: 0x2000106E:byte_2000106E
  0803A356  0129              CMP     R1, #1
  0803A358  02D0              BEQ     loc_803A360  ; XREF OUT: 0x0803A360:loc_803A360
  0803A35A  0229              CMP     R1, #2
  0803A35C  07D0              BEQ     loc_803A36E  ; XREF OUT: 0x0803A36E:loc_803A36E
  0803A35E  33E0              B       loc_803A3C8  ; XREF OUT: 0x0803A3C8:loc_803A3C8
loc_803A360:
  ; XREF IN: 0x0803A358(Code_Near_Jump)
  0803A360  0091              STR     R1, [SP,#0x38+var_38]
  0803A362  0223              MOVS    R3, #2
  0803A364  C2B2              UXTB    R2, R0
  0803A366  6078              LDRB    R0, [R4,#1]
  0803A368  E178              LDRB    R1, [R4,#3]
  0803A36A  0918              ADDS    R1, R1, R0
  0803A36C  07E0              B       loc_803A37E  ; XREF OUT: 0x0803A37E:loc_803A37E
loc_803A36E:
  ; XREF IN: 0x0803A35C(Code_Near_Jump)
  0803A36E  0021              MOVS    R1, #0
  0803A370  0091              STR     R1, [SP,#0x38+var_38]
  0803A372  E178              LDRB    R1, [R4,#3]
  0803A374  8B1C              ADDS    R3, R1, #2
  0803A376  DBB2              UXTB    R3, R3
  0803A378  C2B2              UXTB    R2, R0
  0803A37A  6078              LDRB    R0, [R4,#1]
  0803A37C  411E              SUBS    R1, R0, #1
loc_803A37E:
  ; XREF IN: 0x0803A36C(Code_Near_Jump)
  0803A37E  C9B2              UXTB    R1, R1
  0803A380  2078              LDRB    R0, [R4]
  0803A382  F5F731FC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803A386  1FE0              B       loc_803A3C8  ; XREF OUT: 0x0803A3C8:loc_803A3C8
loc_803A388:
  ; XREF IN: 0x0803A31E(Code_Near_Jump)
  0803A388  F6F762F9          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  0803A38C  0128              CMP     R0, #1
  0803A38E  10D1              BNE     loc_803A3B2  ; XREF OUT: 0x0803A3B2:loc_803A3B2
  0803A390  4FF0020B          MOV.W   R11, #2
  0803A394  0020              MOVS    R0, #0
  0803A396  0090              STR     R0, [SP,#0x38+var_38]
  0803A398  0023              MOVS    R3, #0
  0803A39A  5A46              MOV     R2, R11
  0803A39C  2946              MOV     R1, R5
  0803A39E  5046              MOV     R0, R10
  0803A3A0  F5F7F2FC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A3A4  B85D              LDRB    R0, [R7,R6]
  0803A3A6  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803A3AA  6878              LDRB    R0, [R5,#1]
  0803A3AC  89F80100          STRB.W  R0, [R9,#1]
  0803A3B0  0AE0              B       loc_803A3C8  ; XREF OUT: 0x0803A3C8:loc_803A3C8
loc_803A3B2:
  ; XREF IN: 0x0803A38E(Code_Near_Jump)
  0803A3B2  0020              MOVS    R0, #0
  0803A3B4  0090              STR     R0, [SP,#0x38+var_38]
  0803A3B6  0023              MOVS    R3, #0
  0803A3B8  5A46              MOV     R2, R11
  0803A3BA  2946              MOV     R1, R5
  0803A3BC  5046              MOV     R0, R10
  0803A3BE  F5F7E3FC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A3C2  B85D              LDRB    R0, [R7,R6]
  0803A3C4  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
loc_803A3C8:
  ; XREF IN: 0x0803A35E(Code_Near_Jump), 0x0803A386(Code_Near_Jump), 0x0803A3B0(Code_Near_Jump)
  0803A3C8  0020              MOVS    R0, #0
  0803A3CA  0190              STR     R0, [SP,#0x38+var_34]
  0803A3CC  94F90100          LDRSB.W R0, [R4,#1]
  0803A3D0  0090              STR     R0, [SP,#0x38+var_38]
  0803A3D2  2346              MOV     R3, R4
  0803A3D4  5A46              MOV     R2, R11
  0803A3D6  02A9              ADD     R1, SP, #0x38+var_30
  0803A3D8  5046              MOV     R0, R10
  0803A3DA  CAF7E1FB          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0803A3DE  08EB4705          ADD.W   R5, R8, R7,LSL#1
  0803A3E2  BBF1020F          CMP.W   R11, #2
  0803A3E6  14D1              BNE     loc_803A412  ; XREF OUT: 0x0803A412:loc_803A412
  0803A3E8  0020              MOVS    R0, #0
  0803A3EA  0090              STR     R0, [SP,#0x38+var_38]
  0803A3EC  0023              MOVS    R3, #0
  0803A3EE  0222              MOVS    R2, #2
  0803A3F0  02A9              ADD     R1, SP, #0x38+var_30
  0803A3F2  5046              MOV     R0, R10
  0803A3F4  F5F7C8FC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A3F8  6870              STRB    R0, [R5,#1]
  0803A3FA  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  0803A3FE  08F81700          STRB.W  R0, [R8,R7,LSL#1]
  0803A402  0020              MOVS    R0, #0
  0803A404  E870              STRB    R0, [R5,#3]
  0803A406  99F80100          LDRB.W  R0, [R9,#1]
  0803A40A  A870              STRB    R0, [R5,#2]
  0803A40C  7F1C              ADDS    R7, R7, #1
  0803A40E  FFB2              UXTB    R7, R7
  0803A410  0CE0              B       loc_803A42C  ; XREF OUT: 0x0803A42C:loc_803A42C
loc_803A412:
  ; XREF IN: 0x0803A3E6(Code_Near_Jump)
  0803A412  0020              MOVS    R0, #0
  0803A414  0090              STR     R0, [SP,#0x38+var_38]
  0803A416  0023              MOVS    R3, #0
  0803A418  5A46              MOV     R2, R11
  0803A41A  02A9              ADD     R1, SP, #0x38+var_30
  0803A41C  5046              MOV     R0, R10
  0803A41E  F5F7B3FC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A422  6870              STRB    R0, [R5,#1]
  0803A424  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  0803A428  08F81700          STRB.W  R0, [R8,R7,LSL#1]
loc_803A42C:
  ; XREF IN: 0x0803A410(Code_Near_Jump)
  0803A42C  7F1C              ADDS    R7, R7, #1
  0803A42E  FFB2              UXTB    R7, R7
  0803A430  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  0803A434  8742              CMP     R7, R0
  0803A436  FFF668AF          BLT.W   loc_803A30A  ; XREF OUT: 0x0803A30A:loc_803A30A
loc_803A43A:
  ; XREF IN: 0x0803A306(Code_Near_Jump)
  0803A43A  05B0              ADD     SP, SP, #0x14
  0803A43C  BDE8F08F          POP.W   {R4-R11,PC}
