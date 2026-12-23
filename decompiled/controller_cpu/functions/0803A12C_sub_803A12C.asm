; ============================================================================
; Function: sub_803A12C
; Address:  0x0803A12C - 0x0803A2CE (size=418 bytes, chunks=1)
; Callees (9):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x080401BC (sub_80401BC) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08040234 (sub_8040234) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_803A12C:
  ; XREF IN: 0x08040834(Data_Offset)
  0803A12C  2DE9F041          PUSH.W  {R4-R8,LR}
  0803A130  88B0              SUB     SP, SP, #0x20
  0803A132  03A8              ADD     R0, SP, #0x38+var_2C
  0803A134  0021              MOVS    R1, #0
  0803A136  0160              STR     R1, [R0]
  0803A138  04A8              ADD     R0, SP, #0x38+var_28
  0803A13A  0022              MOVS    R2, #0
  0803A13C  0B46              MOV     R3, R1
  0803A13E  0EC0              STM     R0!, {R1-R3}
  0803A140  0DF10A02          ADD.W   R2, SP, #0x38+var_2E
  0803A144  02A8              ADD     R0, SP, #0x38+var_30
  0803A146  06F0AEF9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803A14A  C04C              LDR     R4, =unk_20001044  ; XREF OUT: 0x0803A44C:off_803A44C, 0x20001044:unk_20001044
  0803A14C  04F21215          ADDW    R5, R4, #0x112
  0803A150  EB78              LDRB    R3, [R5,#(byte_20001159 - 0x20001156)]  ; XREF OUT: 0x20001159:byte_20001159
  0803A152  A978              LDRB    R1, [R5,#(byte_20001158 - 0x20001156)]  ; XREF OUT: 0x20001158:byte_20001158
  0803A154  6A78              LDRB    R2, [R5,#(byte_20001157 - 0x20001156)]  ; XREF OUT: 0x20001157:byte_20001157
  0803A156  94F81271          LDRB.W  R7, [R4,#(byte_20001156 - 0x20001044)]  ; XREF OUT: 0x20001156:byte_20001156
  0803A15A  9DF80A00          LDRB.W  R0, [SP,#0x38+var_2E]
  0803A15E  BD4E              LDR     R6, =unk_805B75C  ; XREF OUT: 0x0803A454:off_803A454, 0x0805B75C:unk_805B75C
  0803A160  07EB022C          ADD.W   R12, R7, R2,LSL#8
  0803A164  1FFA8CFC          UXTH.W  R12, R12
  0803A168  BCF1AD0F          CMP.W   R12, #0xAD
  0803A16C  0BD3              BCC     loc_803A186  ; XREF OUT: 0x0803A186:loc_803A186
  0803A16E  96F8712D          LDRB.W  R2, [R6,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  0803A172  0192              STR     R2, [SP,#0x38+var_34]
  0803A174  0091              STR     R1, [SP,#0x38+var_38]
  0803A176  0122              MOVS    R2, #1
  0803A178  9DF80810          LDRB.W  R1, [SP,#0x38+var_30]
  0803A17C  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803A180  D0F8740D          LDR.W   R0, [R0,#0xD74]
  0803A184  0EE0              B       loc_803A1A4  ; XREF OUT: 0x0803A1A4:loc_803A1A4
loc_803A186:
  ; XREF IN: 0x0803A16C(Code_Near_Jump)
  0803A186  07EB0222          ADD.W   R2, R7, R2,LSL#8
  0803A18A  02EB8202          ADD.W   R2, R2, R2,LSL#2
  0803A18E  06EB8206          ADD.W   R6, R6, R2,LSL#2
  0803A192  7278              LDRB    R2, [R6,#1]
  0803A194  0192              STR     R2, [SP,#0x38+var_34]
  0803A196  0091              STR     R1, [SP,#0x38+var_38]
  0803A198  0122              MOVS    R2, #1
  0803A19A  9DF80810          LDRB.W  R1, [SP,#0x38+var_30]
  0803A19E  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803A1A2  4068              LDR     R0, [R0,#4]
loc_803A1A4:
  ; XREF IN: 0x0803A184(Code_Near_Jump)
  0803A1A4  06F00AF8          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  0803A1A8  0020              MOVS    R0, #0
  0803A1AA  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803A1AE  0F20              MOVS    R0, #0xF
  0803A1B0  8DF80D00          STRB.W  R0, [SP,#0x38+var_2B]
  0803A1B4  A520              MOVS    R0, #0xA5
  0803A1B6  8DF80E00          STRB.W  R0, [SP,#0x38+var_2A]
  0803A1BA  7120              MOVS    R0, #0x71 ; 'q'
  0803A1BC  8DF80F00          STRB.W  R0, [SP,#0x38+var_29]
  0803A1C0  2621              MOVS    R1, #0x26 ; '&'
  0803A1C2  03A8              ADD     R0, SP, #0x38+var_2C
  0803A1C4  00F062F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803A1C8  0420              MOVS    R0, #4
  0803A1CA  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803A1CE  1320              MOVS    R0, #0x13
  0803A1D0  8DF80D00          STRB.W  R0, [SP,#0x38+var_2B]
  0803A1D4  9C20              MOVS    R0, #0x9C
  0803A1D6  8DF80E00          STRB.W  R0, [SP,#0x38+var_2A]
  0803A1DA  0C20              MOVS    R0, #0xC
  0803A1DC  8DF80F00          STRB.W  R0, [SP,#0x38+var_29]
  0803A1E0  0020              MOVS    R0, #0
  0803A1E2  8DF81900          STRB.W  R0, [SP,#0x38+var_1F]
  0803A1E6  2879              LDRB    R0, [R5,#(byte_2000115A - 0x20001156)]  ; XREF OUT: 0x2000115A:byte_2000115A
  0803A1E8  0028              CMP     R0, #0
  0803A1EA  14BF              ITE NE
  0803A1EC  0320              MOVNE   R0, #3
  0803A1EE  0720              MOVEQ   R0, #7
  0803A1F0  8DF81000          STRB.W  R0, [SP,#0x38+var_28]
  0803A1F4  0026              MOVS    R6, #0
  0803A1F6  A046              MOV     R8, R4
loc_803A1F8:
  ; XREF IN: 0x0803A262(Code_Near_Jump)
  0803A1F8  9DF80F00          LDRB.W  R0, [SP,#0x38+var_29]
  0803A1FC  801C              ADDS    R0, R0, #2
  0803A1FE  7043              MULS    R0, R6
  0803A200  1330              ADDS    R0, #0x13
  0803A202  8DF80D00          STRB.W  R0, [SP,#0x38+var_2B]
  0803A206  08F21717          ADDW    R7, R8, #0x117
  0803A20A  1A21              MOVS    R1, #0x1A
  0803A20C  3846              MOV     R0, R7
  0803A20E  F5F78BFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803A212  0200              MOVS    R2, R0
  0803A214  8DF81820          STRB.W  R2, [SP,#0x38+var_20]
  0803A218  1FD0              BEQ     loc_803A25A  ; XREF OUT: 0x0803A25A:loc_803A25A
  0803A21A  0020              MOVS    R0, #0
  0803A21C  0090              STR     R0, [SP,#0x38+var_38]
  0803A21E  0023              MOVS    R3, #0
  0803A220  3946              MOV     R1, R7
  0803A222  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  0803A226  F5F7AFFD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A22A  9DF80E30          LDRB.W  R3, [SP,#0x38+var_2A]
  0803A22E  8342              CMP     R3, R0
  0803A230  0DD2              BCS     loc_803A24E  ; XREF OUT: 0x0803A24E:loc_803A24E
  0803A232  0DF10900          ADD.W   R0, SP, #0x38+var_2F
  0803A236  0090              STR     R0, [SP,#0x38+var_38]
  0803A238  9DF81820          LDRB.W  R2, [SP,#0x38+var_20]
  0803A23C  3946              MOV     R1, R7
  0803A23E  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  0803A242  F5F7A1FD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A246  9DF80900          LDRB.W  R0, [SP,#0x38+var_2F]
  0803A24A  8DF81800          STRB.W  R0, [SP,#0x38+var_20]
loc_803A24E:
  ; XREF IN: 0x0803A230(Code_Near_Jump)
  0803A24E  0597              STR     R7, [SP,#0x38+var_24]
  0803A250  0022              MOVS    R2, #0
  0803A252  04A9              ADD     R1, SP, #0x38+var_28
  0803A254  03A8              ADD     R0, SP, #0x38+var_2C
  0803A256  00F0BDF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803A25A:
  ; XREF IN: 0x0803A218(Code_Near_Jump)
  0803A25A  761C              ADDS    R6, R6, #1
  0803A25C  08F21A08          ADDW    R8, R8, #0x1A
  0803A260  072E              CMP     R6, #7
  0803A262  C9DB              BLT     loc_803A1F8  ; XREF OUT: 0x0803A1F8:loc_803A1F8
  0803A264  A978              LDRB    R1, [R5,#(byte_20001158 - 0x20001156)]  ; XREF OUT: 0x20001158:byte_20001158
  0803A266  E878              LDRB    R0, [R5,#(byte_20001159 - 0x20001156)]  ; XREF OUT: 0x20001159:byte_20001159
  0803A268  05F0E4FF          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  0803A26C  94F8CD01          LDRB.W  R0, [R4,#(byte_20001211 - 0x20001044)]  ; XREF OUT: 0x20001211:byte_20001211
  0803A270  0228              CMP     R0, #2
  0803A272  0BD1              BNE     loc_803A28C  ; XREF OUT: 0x0803A28C:loc_803A28C
  0803A274  0120              MOVS    R0, #1
  0803A276  0090              STR     R0, [SP,#0x38+var_38]
  0803A278  2323              MOVS    R3, #0x23 ; '#'
  0803A27A  1922              MOVS    R2, #0x19
  0803A27C  1121              MOVS    R1, #0x11
  0803A27E  AD20              MOVS    R0, #0xAD
  0803A280  F5F7B2FC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803A284  2723              MOVS    R3, #0x27 ; '''
  0803A286  1D22              MOVS    R2, #0x1D
  0803A288  0F21              MOVS    R1, #0xF
  0803A28A  1AE0              B       loc_803A2C2  ; XREF OUT: 0x0803A2C2:loc_803A2C2
loc_803A28C:
  ; XREF IN: 0x0803A272(Code_Near_Jump)
  0803A28C  0328              CMP     R0, #3
  0803A28E  0BD1              BNE     loc_803A2A8  ; XREF OUT: 0x0803A2A8:loc_803A2A8
  0803A290  0120              MOVS    R0, #1
  0803A292  0090              STR     R0, [SP,#0x38+var_38]
  0803A294  2323              MOVS    R3, #0x23 ; '#'
  0803A296  1922              MOVS    R2, #0x19
  0803A298  3D21              MOVS    R1, #0x3D ; '='
  0803A29A  AD20              MOVS    R0, #0xAD
  0803A29C  F5F7A4FC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803A2A0  2723              MOVS    R3, #0x27 ; '''
  0803A2A2  1D22              MOVS    R2, #0x1D
  0803A2A4  3B21              MOVS    R1, #0x3B ; ';'
  0803A2A6  0CE0              B       loc_803A2C2  ; XREF OUT: 0x0803A2C2:loc_803A2C2
loc_803A2A8:
  ; XREF IN: 0x0803A28E(Code_Near_Jump)
  0803A2A8  0428              CMP     R0, #4
  0803A2AA  0DD1              BNE     loc_803A2C8  ; XREF OUT: 0x0803A2C8:loc_803A2C8
  0803A2AC  0120              MOVS    R0, #1
  0803A2AE  0090              STR     R0, [SP,#0x38+var_38]
  0803A2B0  1323              MOVS    R3, #0x13
  0803A2B2  1922              MOVS    R2, #0x19
  0803A2B4  6B21              MOVS    R1, #0x6B ; 'k'
  0803A2B6  AD20              MOVS    R0, #0xAD
  0803A2B8  F5F796FC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803A2BC  1723              MOVS    R3, #0x17
  0803A2BE  1D22              MOVS    R2, #0x1D
  0803A2C0  6921              MOVS    R1, #0x69 ; 'i'
loc_803A2C2:
  ; XREF IN: 0x0803A28A(Code_Near_Jump), 0x0803A2A6(Code_Near_Jump)
  0803A2C2  AB20              MOVS    R0, #0xAB
  0803A2C4  F4F79DFE          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_803A2C8:
  ; XREF IN: 0x0803A2AA(Code_Near_Jump)
  0803A2C8  08B0              ADD     SP, SP, #0x20 ; ' '
  0803A2CA  BDE8F081          POP.W   {R4-R8,PC}
