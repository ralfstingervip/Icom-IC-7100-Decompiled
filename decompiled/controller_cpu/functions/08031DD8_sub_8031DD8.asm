; ============================================================================
; Function: sub_8031DD8
; Address:  0x08031DD8 - 0x08031E76 (size=158 bytes, chunks=1)
; Callers (2):
;   <- 0x08030EC6 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08066B64 (sub_8066AB6) [Code_Near_Call]
; Callees (3):
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x080409A8 (sub_80409A8) [Code_Near_Call]
;   -> 0x08031584 (sub_8031584) [Code_Near_Call]
; ============================================================================

sub_8031DD8:
  ; XREF IN: 0x08030EC6(Code_Near_Call), 0x08066B64(Code_Near_Call)
  08031DD8  30B5              PUSH    {R4,R5,LR}
  08031DDA  89B0              SUB     SP, SP, #0x24
  08031DDC  2F48              LDR     R0, =byte_20001FB0  ; XREF OUT: 0x08031E9C:off_8031E9C, 0x20001FB0:byte_20001FB0
  08031DDE  304C              LDR     R4, =unk_200013FC  ; XREF OUT: 0x08031EA0:off_8031EA0, 0x200013FC:unk_200013FC
  08031DE0  254D              LDR     R5, =byte_200017B4  ; XREF OUT: 0x08031E78:off_8031E78, 0x200017B4:byte_200017B4
  08031DE2  95F8AD13          LDRB.W  R1, [R5,#(byte_20001B61 - 0x200017B4)]  ; XREF OUT: 0x20001B61:byte_20001B61
  08031DE6  94F8AD23          LDRB.W  R2, [R4,#(byte_200017A9 - 0x200013FC)]  ; XREF OUT: 0x200017A9:byte_200017A9
  08031DEA  9142              CMP     R1, R2
  08031DEC  04BF              ITT EQ
  08031DEE  0178              LDRBEQ  R1, [R0]  ; XREF OUT: 0x20001FB0:byte_20001FB0
  08031DF0  0029              CMPEQ   R1, #0
  08031DF2  09D0              BEQ     loc_8031E08  ; XREF OUT: 0x08031E08:loc_8031E08
  08031DF4  72B6              CPSID   I
  08031DF6  0021              MOVS    R1, #0
  08031DF8  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB0:byte_20001FB0
  08031DFA  4FF46E72          MOV.W   R2, #0x3B8
  08031DFE  2946              MOV     R1, R5
  08031E00  2046              MOV     R0, R4
  08031E02  FEF741FC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08031E06  62B6              CPSIE   I
loc_8031E08:
  ; XREF IN: 0x08031DF2(Code_Near_Jump)
  08031E08  00A9              ADD     R1, SP, #0x30+var_30
  08031E0A  0A20              MOVS    R0, #0xA
  08031E0C  0EF0CCFD          BL      sub_80409A8  ; XREF OUT: 0x080409A8:sub_80409A8
  08031E10  0098              LDR     R0, [SP,#0x30+var_30]
  08031E12  1028              CMP     R0, #0x10
  08031E14  18BF              IT NE
  08031E16  0428              CMPNE   R0, #4
  08031E18  2BD1              BNE     loc_8031E72  ; XREF OUT: 0x08031E72:loc_8031E72
  08031E1A  1E48              LDR     R0, =unk_20001044  ; XREF OUT: 0x08031E94:off_8031E94, 0x20001044:unk_20001044
  08031E1C  A979              LDRB    R1, [R5,#(byte_200017BA - 0x200017B4)]  ; XREF OUT: 0x200017BA:byte_200017BA
  08031E1E  8279              LDRB    R2, [R0,#(byte_2000104A - 0x20001044)]  ; XREF OUT: 0x2000104A:byte_2000104A
  08031E20  9142              CMP     R1, R2
  08031E22  1EBF              ITTT NE
  08031E24  A979              LDRBNE  R1, [R5,#(byte_200017BA - 0x200017B4)]  ; XREF OUT: 0x200017BA:byte_200017BA
  08031E26  8171              STRBNE  R1, [R0,#(byte_2000104A - 0x20001044)]  ; XREF OUT: 0x2000104A:byte_2000104A
  08031E28  1E48              LDRNE   R0, =byte_20001FB7  ; XREF OUT: 0x08031EA4:off_8031EA4, 0x20001FB7:byte_20001FB7
  08031E2A  11D1              BNE     loc_8031E50  ; XREF OUT: 0x08031E50:loc_8031E50
  08031E2C  1E4D              LDR     R5, =byte_20001FB1  ; XREF OUT: 0x08031EA8:off_8031EA8, 0x20001FB1:byte_20001FB1
  08031E2E  94F8AD13          LDRB.W  R1, [R4,#(byte_200017A9 - 0x200013FC)]  ; XREF OUT: 0x200017A9:byte_200017A9
  08031E32  90F8AD23          LDRB.W  R2, [R0,#(byte_200013F1 - 0x20001044)]  ; XREF OUT: 0x200013F1:byte_200013F1
  08031E36  9142              CMP     R1, R2
  08031E38  04BF              ITT EQ
  08031E3A  2978              LDRBEQ  R1, [R5]  ; XREF OUT: 0x20001FB1:byte_20001FB1
  08031E3C  0029              CMPEQ   R1, #0
  08031E3E  0DD0              BEQ     loc_8031E5C  ; XREF OUT: 0x08031E5C:loc_8031E5C
  08031E40  4FF46E72          MOV.W   R2, #0x3B8
  08031E44  2146              MOV     R1, R4
  08031E46  FEF71FFC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08031E4A  0020              MOVS    R0, #0
  08031E4C  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FB1:byte_20001FB1
  08031E4E  1748              LDR     R0, =byte_20001FB4  ; XREF OUT: 0x08031EAC:off_8031EAC, 0x20001FB4:byte_20001FB4
loc_8031E50:
  ; XREF IN: 0x08031E2A(Code_Near_Jump)
  08031E50  0121              MOVS    R1, #1
  08031E52  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB4:byte_20001FB4, 0x20001FB7:byte_20001FB7
  08031E54  0A20              MOVS    R0, #0xA
  08031E56  FFF795FB          BL      sub_8031584  ; XREF OUT: 0x08031584:sub_8031584
  08031E5A  0AE0              B       loc_8031E72  ; XREF OUT: 0x08031E72:loc_8031E72
loc_8031E5C:
  ; XREF IN: 0x08031E3E(Code_Near_Jump)
  08031E5C  144C              LDR     R4, =byte_20001FB3  ; XREF OUT: 0x08031EB0:off_8031EB0, 0x20001FB3:byte_20001FB3
  08031E5E  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001FB3:byte_20001FB3
  08031E60  38B1              CBZ     R0, loc_8031E72  ; XREF OUT: 0x08031E72:loc_8031E72
  08031E62  1248              LDR     R0, =byte_20001FB4  ; XREF OUT: 0x08031EAC:off_8031EAC, 0x20001FB4:byte_20001FB4
  08031E64  0121              MOVS    R1, #1
  08031E66  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB4:byte_20001FB4
  08031E68  0A20              MOVS    R0, #0xA
  08031E6A  FFF78BFB          BL      sub_8031584  ; XREF OUT: 0x08031584:sub_8031584
  08031E6E  0020              MOVS    R0, #0
  08031E70  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001FB3:byte_20001FB3
loc_8031E72:
  ; XREF IN: 0x08031E18(Code_Near_Jump), 0x08031E5A(Code_Near_Jump), 0x08031E60(Code_Near_Jump)
  08031E72  09B0              ADD     SP, SP, #0x24 ; '$'
  08031E74  30BD              POP     {R4,R5,PC}
