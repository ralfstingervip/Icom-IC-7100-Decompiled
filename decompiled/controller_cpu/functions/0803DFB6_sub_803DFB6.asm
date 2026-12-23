; ============================================================================
; Function: sub_803DFB6
; Address:  0x0803DFB6 - 0x0803E110 (size=346 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C072 (sub_803C038) [Code_Near_Jump]
; Callees (6):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
; ============================================================================

sub_803DFB6:
  ; XREF IN: 0x0803C072(Code_Near_Jump)
  0803DFB6  2DE9F041          PUSH.W  {R4-R8,LR}
  0803DFBA  88B0              SUB     SP, SP, #0x20
  0803DFBC  0020              MOVS    R0, #0
  0803DFBE  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0803DFC2  8DF81600          STRB.W  R0, [SP,#0x20+var_A]
  0803DFC6  8DF81500          STRB.W  R0, [SP,#0x20+var_B]
  0803DFCA  0724              MOVS    R4, #7
  0803DFCC  DFF81085          LDR.W   R8, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
  0803DFD0  0426              MOVS    R6, #4
  0803DFD2  06AF              ADD     R7, SP, #0x18
loc_803DFD4:
  ; XREF IN: 0x0803E106(Code_Near_Jump)
  0803DFD4  0A20              MOVS    R0, #0xA
  0803DFD6  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0803DFDA  9220              MOVS    R0, #0x92
  0803DFDC  8DF80A00          STRB.W  R0, [SP,#0x20+var_16]
  0803DFE0  1D20              MOVS    R0, #0x1D
  0803DFE2  8DF80B00          STRB.W  R0, [SP,#0x20+var_15]
  0803DFE6  8DF80940          STRB.W  R4, [SP,#0x20+var_17]
  0803DFEA  2621              MOVS    R1, #0x26 ; '&'
  0803DFEC  02A8              ADD     R0, SP, #0x20+var_18
  0803DFEE  FCF74DFA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803DFF2  0F20              MOVS    R0, #0xF
  0803DFF4  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0803DFF8  9DF80900          LDRB.W  R0, [SP,#0x20+var_17]
  0803DFFC  0930              ADDS    R0, #9
  0803DFFE  8DF80900          STRB.W  R0, [SP,#0x20+var_17]
  0803E002  1220              MOVS    R0, #0x12
  0803E004  8DF80A00          STRB.W  R0, [SP,#0x20+var_16]
  0803E008  0020              MOVS    R0, #0
  0803E00A  8DF80B00          STRB.W  R0, [SP,#0x20+var_15]
  0803E00E  0720              MOVS    R0, #7
  0803E010  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0803E014  0320              MOVS    R0, #3
  0803E016  8DF81400          STRB.W  R0, [SP,#0x20+var_C]
  0803E01A  98F85202          LDRB.W  R0, [R8,#0x252]
  0803E01E  1028              CMP     R0, #0x10
  0803E020  2CD2              BCS     loc_803E07C  ; XREF OUT: 0x0803E07C:loc_803E07C
  0803E022  6421              MOVS    R1, #0x64 ; 'd'
  0803E024  8DF81810          STRB.W  R1, [SP,#0x20+var_8]
  0803E028  0A28              CMP     R0, #0xA
  0803E02A  38BF              IT CC
  0803E02C  3030              ADDCC   R0, #0x30 ; '0'
  0803E02E  08D3              BCC     loc_803E042  ; XREF OUT: 0x0803E042:loc_803E042
  0803E030  A0F10A01          SUB.W   R1, R0, #0xA
  0803E034  0429              CMP     R1, #4
  0803E036  38BF              IT CC
  0803E038  3730              ADDCC   R0, #0x37 ; '7'
  0803E03A  02D3              BCC     loc_803E042  ; XREF OUT: 0x0803E042:loc_803E042
  0803E03C  0CBF              ITE EQ
  0803E03E  2A20              MOVEQ   R0, #0x2A ; '*'
  0803E040  2320              MOVNE   R0, #0x23 ; '#'
loc_803E042:
  ; XREF IN: 0x0803E02E(Code_Near_Jump), 0x0803E03A(Code_Near_Jump)
  0803E042  7870              STRB    R0, [R7,#8+var_7]
  0803E044  3A20              MOVS    R0, #0x3A ; ':'
  0803E046  B870              STRB    R0, [R7,#8+var_6]
  0803E048  06A8              ADD     R0, SP, #0x20+var_8
  0803E04A  0490              STR     R0, [SP,#0x20+var_10]
  0803E04C  9DF81410          LDRB.W  R1, [SP,#0x20+var_C]
  0803E050  F1F7F9FF          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0803E054  0022              MOVS    R2, #0
  0803E056  03A9              ADD     R1, SP, #0x20+var_14
  0803E058  02A8              ADD     R0, SP, #0x20+var_18
  0803E05A  FCF7BBFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E05E  2320              MOVS    R0, #0x23 ; '#'
  0803E060  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0803E064  7720              MOVS    R0, #0x77 ; 'w'
  0803E066  8DF80A00          STRB.W  R0, [SP,#0x20+var_16]
  0803E06A  0020              MOVS    R0, #0
  0803E06C  8DF80B00          STRB.W  R0, [SP,#0x20+var_15]
  0803E070  0320              MOVS    R0, #3
  0803E072  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0803E076  08F25325          ADDW    R5, R8, #0x253
  0803E07A  28E0              B       loc_803E0CE  ; XREF OUT: 0x0803E0CE:loc_803E0CE
loc_803E07C:
  ; XREF IN: 0x0803E020(Code_Near_Jump)
  0803E07C  08F25325          ADDW    R5, R8, #0x253
  0803E080  19D1              BNE     loc_803E0B6  ; XREF OUT: 0x0803E0B6:loc_803E0B6
  0803E082  0F20              MOVS    R0, #0xF
  0803E084  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0803E088  8A20              MOVS    R0, #0x8A
  0803E08A  8DF80A00          STRB.W  R0, [SP,#0x20+var_16]
  0803E08E  0020              MOVS    R0, #0
  0803E090  8DF80B00          STRB.W  R0, [SP,#0x20+var_15]
  0803E094  0DF10502          ADD.W   R2, SP, #0x20+var_1B
  0803E098  0021              MOVS    R1, #0
  0803E09A  03A8              ADD     R0, SP, #0x20+var_14
  0803E09C  02F003FA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803E0A0  0495              STR     R5, [SP,#0x20+var_10]
  0803E0A2  1821              MOVS    R1, #0x18
  0803E0A4  2846              MOV     R0, R5
  0803E0A6  F1F73FFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803E0AA  0246              MOV     R2, R0
  0803E0AC  01A8              ADD     R0, SP, #0x20+var_1C
  0803E0AE  0090              STR     R0, [SP,#0x20+var_20]
  0803E0B0  9DF80A30          LDRB.W  R3, [SP,#0x20+var_16]
  0803E0B4  15E0              B       loc_803E0E2  ; XREF OUT: 0x0803E0E2:loc_803E0E2
loc_803E0B6:
  ; XREF IN: 0x0803E080(Code_Near_Jump)
  0803E0B6  2320              MOVS    R0, #0x23 ; '#'
  0803E0B8  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0803E0BC  7720              MOVS    R0, #0x77 ; 'w'
  0803E0BE  8DF80A00          STRB.W  R0, [SP,#0x20+var_16]
  0803E0C2  0020              MOVS    R0, #0
  0803E0C4  8DF80B00          STRB.W  R0, [SP,#0x20+var_15]
  0803E0C8  0320              MOVS    R0, #3
  0803E0CA  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
loc_803E0CE:
  ; XREF IN: 0x0803E07A(Code_Near_Jump)
  0803E0CE  0495              STR     R5, [SP,#0x20+var_10]
  0803E0D0  1821              MOVS    R1, #0x18
  0803E0D2  2846              MOV     R0, R5
  0803E0D4  F1F728FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803E0D8  01A9              ADD     R1, SP, #0x20+var_1C
  0803E0DA  0091              STR     R1, [SP,#0x20+var_20]
  0803E0DC  9DF80A30          LDRB.W  R3, [SP,#0x20+var_16]
  0803E0E0  0246              MOV     R2, R0
loc_803E0E2:
  ; XREF IN: 0x0803E0B4(Code_Near_Jump)
  0803E0E2  0499              LDR     R1, [SP,#0x20+var_10]
  0803E0E4  9DF80C00          LDRB.W  R0, [SP,#0x20+var_14]
  0803E0E8  F1F74EFE          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E0EC  9DF80400          LDRB.W  R0, [SP,#0x20+var_1C]
  0803E0F0  8DF81400          STRB.W  R0, [SP,#0x20+var_C]
  0803E0F4  0022              MOVS    R2, #0
  0803E0F6  03A9              ADD     R1, SP, #0x20+var_14
  0803E0F8  02A8              ADD     R0, SP, #0x20+var_18
  0803E0FA  FCF76BFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E0FE  08F23208          ADDW    R8, R8, #0x32 ; '2'
  0803E102  1C34              ADDS    R4, #0x1C
  0803E104  761E              SUBS    R6, R6, #1
  0803E106  7FF465AF          BNE.W   loc_803DFD4  ; XREF OUT: 0x0803DFD4:loc_803DFD4
  0803E10A  08B0              ADD     SP, SP, #0x20 ; ' '
  0803E10C  BDE8F081          POP.W   {R4-R8,PC}
