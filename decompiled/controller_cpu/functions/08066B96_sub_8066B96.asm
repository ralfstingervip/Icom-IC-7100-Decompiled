; ============================================================================
; Function: sub_8066B96
; Address:  0x08066B96 - 0x08066C2E (size=152 bytes, chunks=1)
; Callees (6):
;   -> 0x0805FE70 (sub_805FE70) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x080314EE (sub_80314EE) [Code_Near_Call]
;   -> 0x08066A70 (sub_8066A70) [Code_Near_Call]
;   -> 0x08066C94 (sub_8066C8C) [Code_Near_Call]
;   -> 0x08031BA6 (sub_8031BA6) [Code_Near_Call]
; ============================================================================

sub_8066B96:
  ; XREF IN: 0x08066F40(Data_Offset)
  08066B96  2DE9F84F          PUSH.W  {R3-R11,LR}
  08066B9A  334C              LDR     R4, =byte_20001FB7  ; XREF OUT: 0x08066C68:off_8066C68, 0x20001FB7:byte_20001FB7
  08066B9C  DFF8D490          LDR.W   R9, =byte_20001F94  ; XREF OUT: 0x08066C74:off_8066C74, 0x20001F94:byte_20001F94
  08066BA0  324E              LDR     R6, =unk_20001044  ; XREF OUT: 0x08066C6C:off_8066C6C, 0x20001044:unk_20001044
  08066BA2  2F4F              LDR     R7, =byte_20001FB5  ; XREF OUT: 0x08066C60:off_8066C60, 0x20001FB5:byte_20001FB5
  08066BA4  DFF8C880          LDR.W   R8, =byte_20001E24  ; XREF OUT: 0x08066C70:off_8066C70, 0x20001E24:byte_20001E24
  08066BA8  2C4D              LDR     R5, =byte_20001FB4  ; XREF OUT: 0x08066C5C:off_8066C5C, 0x20001FB4:byte_20001FB4
  08066BAA  DFF8CCA0          LDR.W   R10, =dword_E000E280  ; XREF OUT: 0x08066C78:off_8066C78, 0xE000E280:dword_E000E280
  08066BAE  4FF0805B          MOV.W   R11, #0x10000000
  08066BB2  24E0              B       loc_8066BFE  ; XREF OUT: 0x08066BFE:loc_8066BFE
loc_8066BB4:
  ; XREF IN: 0x08066C16(Code_Near_Jump), 0x08066C26(Code_Near_Jump)
  08066BB4  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FB5:byte_20001FB5
  08066BB6  0128              CMP     R0, #1
  08066BB8  19D1              BNE     loc_8066BEE  ; XREF OUT: 0x08066BEE:loc_8066BEE
loc_8066BBA:
  ; XREF IN: 0x08066C2C(Code_Near_Jump)
  08066BBA  F079              LDRB    R0, [R6,#(byte_2000104B - 0x20001044)]  ; XREF OUT: 0x2000104B:byte_2000104B
  08066BBC  0128              CMP     R0, #1
  08066BBE  16D1              BNE     loc_8066BEE  ; XREF OUT: 0x08066BEE:loc_8066BEE
  08066BC0  0020              MOVS    R0, #0
  08066BC2  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001FB5:byte_20001FB5
  08066BC4  72B6              CPSID   I
  08066BC6  99F80000          LDRB.W  R0, [R9]  ; XREF OUT: 0x20001F94:byte_20001F94
  08066BCA  00F00100          AND.W   R0, R0, #1
  08066BCE  2B49              LDR     R1, =byte_20001FBB  ; XREF OUT: 0x08066C7C:off_8066C7C, 0x20001FBB:byte_20001FBB
  08066BD0  0978              LDRB    R1, [R1]  ; XREF OUT: 0x20001FBB:byte_20001FBB
  08066BD2  2B4A              LDR     R2, =byte_20001FBC  ; XREF OUT: 0x08066C80:off_8066C80, 0x20001FBC:byte_20001FBC
  08066BD4  1278              LDRB    R2, [R2]  ; XREF OUT: 0x20001FBC:byte_20001FBC
  08066BD6  62B6              CPSIE   I
  08066BD8  00AB              ADD     R3, SP, #0x28+var_28
  08066BDA  F9F749F9          BL      sub_805FE70  ; XREF OUT: 0x0805FE70:sub_805FE70
  08066BDE  72B6              CPSID   I
  08066BE0  0322              MOVS    R2, #3
  08066BE2  00A9              ADD     R1, SP, #0x28+var_28
  08066BE4  08F11400          ADD.W   R0, R8, #0x14
  08066BE8  C9F74EFD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08066BEC  62B6              CPSIE   I
loc_8066BEE:
  ; XREF IN: 0x08066BB8(Code_Near_Jump), 0x08066BBE(Code_Near_Jump)
  08066BEE  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001FB7:byte_20001FB7
  08066BF0  0128              CMP     R0, #1
  08066BF2  04D1              BNE     loc_8066BFE  ; XREF OUT: 0x08066BFE:loc_8066BFE
  08066BF4  0020              MOVS    R0, #0
  08066BF6  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001FB7:byte_20001FB7
  08066BF8  B079              LDRB    R0, [R6,#(byte_2000104A - 0x20001044)]  ; XREF OUT: 0x2000104A:byte_2000104A
  08066BFA  CAF778FC          BL      sub_80314EE  ; XREF OUT: 0x080314EE:sub_80314EE
loc_8066BFE:
  ; XREF IN: 0x08066BB2(Code_Near_Jump), 0x08066BF2(Code_Near_Jump)
  08066BFE  72B6              CPSID   I
  08066C00  FFF736FF          BL      sub_8066A70  ; XREF OUT: 0x08066A70:sub_8066A70
  08066C04  CAF800B0          STR.W   R11, [R10]  ; XREF OUT: 0xE000E280:dword_E000E280
  08066C08  62B6              CPSIE   I
  08066C0A  4FF0FF30          MOV.W   R0, #0xFFFFFFFF
  08066C0E  00F041F8          BL      loc_8066C94  ; XREF OUT: 0x08066C94:loc_8066C94
  08066C12  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FB4:byte_20001FB4
  08066C14  0128              CMP     R0, #1
  08066C16  CDD1              BNE     loc_8066BB4  ; XREF OUT: 0x08066BB4:loc_8066BB4
  08066C18  0020              MOVS    R0, #0
  08066C1A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FB4:byte_20001FB4
  08066C1C  CAF7C3FF          BL      sub_8031BA6  ; XREF OUT: 0x08031BA6:sub_8031BA6
  08066C20  98F80000          LDRB.W  R0, [R8]  ; XREF OUT: 0x20001E24:byte_20001E24
  08066C24  0428              CMP     R0, #4
  08066C26  C5D0              BEQ     loc_8066BB4  ; XREF OUT: 0x08066BB4:loc_8066BB4
  08066C28  0120              MOVS    R0, #1
  08066C2A  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001FB5:byte_20001FB5
  08066C2C  C5E7              B       loc_8066BBA  ; XREF OUT: 0x08066BBA:loc_8066BBA
