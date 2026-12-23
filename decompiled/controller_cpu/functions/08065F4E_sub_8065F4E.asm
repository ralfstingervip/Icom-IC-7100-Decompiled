; ============================================================================
; Function: sub_8065F4E
; Address:  0x08065F4E - 0x0806600E (size=192 bytes, chunks=1)
; Callees (6):
;   -> 0x0802EFF2 (sub_802EFF2) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
; ============================================================================

sub_8065F4E:
  ; XREF IN: 0x0804098C(Data_Offset)
  08065F4E  10B5              PUSH    {R4,LR}
  08065F50  86B0              SUB     SP, SP, #0x18
  08065F52  3248              LDR     R0, =unk_20001044  ; XREF OUT: 0x0806601C:off_806601C, 0x20001044:unk_20001044
  08065F54  90F87523          LDRB.W  R2, [R0,#(byte_200013B9 - 0x20001044)]  ; XREF OUT: 0x200013B9:byte_200013B9
  08065F58  1621              MOVS    R1, #0x16
  08065F5A  0020              MOVS    R0, #0
  08065F5C  C9F749F8          BL      sub_802EFF2  ; XREF OUT: 0x0802EFF2:sub_802EFF2
  08065F60  0446              MOV     R4, R0
  08065F62  01AA              ADD     R2, SP, #0x20+var_1C
  08065F64  0021              MOVS    R1, #0
  08065F66  03A8              ADD     R0, SP, #0x20+var_14
  08065F68  DAF79DFA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08065F6C  0FF2D400          ADR.W   R0, unk_8066044  ; XREF OUT: 0x08066044:unk_8066044
  08065F70  00EBC404          ADD.W   R4, R0, R4,LSL#3
  08065F74  9DF80400          LDRB.W  R0, [SP,#0x20+var_1C]
  08065F78  54F82000          LDR.W   R0, [R4,R0,LSL#2]
  08065F7C  CAF7CEFB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08065F80  8DF81400          STRB.W  R0, [SP,#0x20+var_C]
  08065F84  9DF80400          LDRB.W  R0, [SP,#0x20+var_1C]
  08065F88  54F82000          LDR.W   R0, [R4,R0,LSL#2]
  08065F8C  0490              STR     R0, [SP,#0x20+var_10]
  08065F8E  0020              MOVS    R0, #0
  08065F90  0090              STR     R0, [SP,#0x20+var_20]
  08065F92  0023              MOVS    R3, #0
  08065F94  9DF81420          LDRB.W  R2, [SP,#0x20+var_C]
  08065F98  0499              LDR     R1, [SP,#0x20+var_10]
  08065F9A  9DF80C00          LDRB.W  R0, [SP,#0x20+var_14]
  08065F9E  C9F7F3FE          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08065FA2  0446              MOV     R4, R0
  08065FA4  04F11100          ADD.W   R0, R4, #0x11
  08065FA8  8DF80A00          STRB.W  R0, [SP,#0x20+var_16]
  08065FAC  C0B2              UXTB    R0, R0
  08065FAE  C0F1C800          RSB.W   R0, R0, #0xC8
  08065FB2  00EBD070          ADD.W   R0, R0, R0,LSR#31
  08065FB6  4010              ASRS    R0, R0, #1
  08065FB8  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  08065FBC  3420              MOVS    R0, #0x34 ; '4'
  08065FBE  8DF80900          STRB.W  R0, [SP,#0x20+var_17]
  08065FC2  1820              MOVS    R0, #0x18
  08065FC4  8DF80B00          STRB.W  R0, [SP,#0x20+var_15]
  08065FC8  0122              MOVS    R2, #1
  08065FCA  0021              MOVS    R1, #0
  08065FCC  02A8              ADD     R0, SP, #0x20+var_18
  08065FCE  D4F745FE          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  08065FD2  9DF80A00          LDRB.W  R0, [SP,#0x20+var_16]
  08065FD6  C0F1C800          RSB.W   R0, R0, #0xC8
  08065FDA  00EBD070          ADD.W   R0, R0, R0,LSR#31
  08065FDE  4010              ASRS    R0, R0, #1
  08065FE0  0830              ADDS    R0, #8
  08065FE2  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  08065FE6  3A20              MOVS    R0, #0x3A ; ':'
  08065FE8  8DF80900          STRB.W  R0, [SP,#0x20+var_17]
  08065FEC  8DF80A40          STRB.W  R4, [SP,#0x20+var_16]
  08065FF0  0C20              MOVS    R0, #0xC
  08065FF2  8DF80B00          STRB.W  R0, [SP,#0x20+var_15]
  08065FF6  0020              MOVS    R0, #0
  08065FF8  8DF81500          STRB.W  R0, [SP,#0x20+var_B]
  08065FFC  8DF81600          STRB.W  R0, [SP,#0x20+var_A]
  08066000  0246              MOV     R2, R0
  08066002  03A9              ADD     R1, SP, #0x20+var_14
  08066004  02A8              ADD     R0, SP, #0x20+var_18
  08066006  D4F7E5FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0806600A  06B0              ADD     SP, SP, #0x18
  0806600C  10BD              POP     {R4,PC}
