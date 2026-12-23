; ============================================================================
; Function: sub_8059964
; Address:  0x08059964 - 0x08059BF6 (size=658 bytes, chunks=1)
; Callees (7):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
; ============================================================================

sub_8059964:
  ; XREF IN: 0x080408BC(Data_Offset)
  08059964  2DE9F04F          PUSH.W  {R4-R11,LR}
  08059968  89B0              SUB     SP, SP, #0x24
  0805996A  0020              MOVS    R0, #0
  0805996C  8DF80C00          STRB.W  R0, [SP,#0x48+var_3C]
  08059970  8DF80800          STRB.W  R0, [SP,#0x48+var_40]
  08059974  5820              MOVS    R0, #0x58 ; 'X'
  08059976  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  0805997A  C820              MOVS    R0, #0xC8
  0805997C  8DF80A00          STRB.W  R0, [SP,#0x48+var_3E]
  08059980  0820              MOVS    R0, #8
  08059982  8DF80B00          STRB.W  R0, [SP,#0x48+var_3E+1]
  08059986  0220              MOVS    R0, #2
  08059988  8DF81000          STRB.W  R0, [SP,#0x48+var_38]
  0805998C  0020              MOVS    R0, #0
  0805998E  8DF81900          STRB.W  R0, [SP,#0x48+var_2F]
  08059992  8DF81A00          STRB.W  R0, [SP,#0x48+var_2E]
  08059996  DFF8E096          LDR.W   R9, =unk_20001044  ; XREF OUT: 0x0805A078:off_805A078, 0x20001044:unk_20001044
  0805999A  09F29E05          ADDW    R5, R9, #0x9E
  0805999E  1421              MOVS    R1, #0x14
  080599A0  2846              MOV     R0, R5
  080599A2  D6F7C1F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080599A6  8DF81800          STRB.W  R0, [SP,#0x48+var_30]
  080599AA  0595              STR     R5, [SP,#0x48+var_34]
  080599AC  0023              MOVS    R3, #0
  080599AE  0122              MOVS    R2, #1
  080599B0  04A9              ADD     R1, SP, #0x48+var_38
  080599B2  02A8              ADD     R0, SP, #0x48+var_40
  080599B4  E0F795FF          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  080599B8  B020              MOVS    R0, #0xB0
  080599BA  8DF80800          STRB.W  R0, [SP,#0x48+var_40]
  080599BE  5920              MOVS    R0, #0x59 ; 'Y'
  080599C0  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  080599C4  1820              MOVS    R0, #0x18
  080599C6  8DF80A00          STRB.W  R0, [SP,#0x48+var_3E]
  080599CA  0A20              MOVS    R0, #0xA
  080599CC  8DF80B00          STRB.W  R0, [SP,#0x48+var_3E+1]
  080599D0  0220              MOVS    R0, #2
  080599D2  8DF81000          STRB.W  R0, [SP,#0x48+var_38]
  080599D6  8DF81900          STRB.W  R0, [SP,#0x48+var_2F]
  080599DA  0420              MOVS    R0, #4
  080599DC  8DF81800          STRB.W  R0, [SP,#0x48+var_30]
  080599E0  09F2AB10          ADDW    R0, R9, #0x1AB
  080599E4  0590              STR     R0, [SP,#0x48+var_34]
  080599E6  0022              MOVS    R2, #0
  080599E8  04A9              ADD     R1, SP, #0x48+var_38
  080599EA  02A8              ADD     R0, SP, #0x48+var_40
  080599EC  E0F7F2FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080599F0  99F81201          LDRB.W  R0, [R9,#(byte_20001156 - 0x20001044)]  ; XREF OUT: 0x20001156:byte_20001156
  080599F4  58B3              CBZ     R0, loc_8059A4E  ; XREF OUT: 0x08059A4E:loc_8059A4E
  080599F6  0020              MOVS    R0, #0
  080599F8  8DF80800          STRB.W  R0, [SP,#0x48+var_40]
  080599FC  6520              MOVS    R0, #0x65 ; 'e'
  080599FE  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  08059A02  C820              MOVS    R0, #0xC8
  08059A04  8DF80A00          STRB.W  R0, [SP,#0x48+var_3E]
  08059A08  0A20              MOVS    R0, #0xA
  08059A0A  8DF80B00          STRB.W  R0, [SP,#0x48+var_3E+1]
  08059A0E  0220              MOVS    R0, #2
  08059A10  8DF81000          STRB.W  R0, [SP,#0x48+var_38]
  08059A14  0020              MOVS    R0, #0
  08059A16  8DF81900          STRB.W  R0, [SP,#0x48+var_2F]
  08059A1A  09F25F10          ADDW    R0, R9, #0x15F
  08059A1E  0590              STR     R0, [SP,#0x48+var_34]
  08059A20  4921              MOVS    R1, #0x49 ; 'I'
  08059A22  D6F781F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059A26  0246              MOV     R2, R0
  08059A28  03A8              ADD     R0, SP, #0x48+var_3C
  08059A2A  0090              STR     R0, [SP,#0x48+var_48]
  08059A2C  9DF80A30          LDRB.W  R3, [SP,#0x48+var_3E]
  08059A30  0599              LDR     R1, [SP,#0x48+var_34]
  08059A32  9DF81000          LDRB.W  R0, [SP,#0x48+var_38]
  08059A36  D6F7A7F9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08059A3A  9DF80C00          LDRB.W  R0, [SP,#0x48+var_3C]
  08059A3E  8DF81800          STRB.W  R0, [SP,#0x48+var_30]
  08059A42  0022              MOVS    R2, #0
  08059A44  04A9              ADD     R1, SP, #0x48+var_38
  08059A46  02A8              ADD     R0, SP, #0x48+var_40
  08059A48  E0F7C4FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059A4C  32E0              B       loc_8059AB4  ; XREF OUT: 0x08059AB4:loc_8059AB4
loc_8059A4E:
  ; XREF IN: 0x080599F4(Code_Near_Jump)
  08059A4E  6520              MOVS    R0, #0x65 ; 'e'
  08059A50  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  08059A54  2620              MOVS    R0, #0x26 ; '&'
  08059A56  8DF80A00          STRB.W  R0, [SP,#0x48+var_3E]
  08059A5A  0A20              MOVS    R0, #0xA
  08059A5C  8DF80B00          STRB.W  R0, [SP,#0x48+var_3E+1]
  08059A60  0220              MOVS    R0, #2
  08059A62  8DF81000          STRB.W  R0, [SP,#0x48+var_38]
  08059A66  0120              MOVS    R0, #1
  08059A68  8DF81900          STRB.W  R0, [SP,#0x48+var_2F]
  08059A6C  4D46              MOV     R5, R9
  08059A6E  8346              MOV     R11, R0
  08059A70  0427              MOVS    R7, #4
loc_8059A72:
  ; XREF IN: 0x08059AB2(Code_Near_Jump)
  08059A72  8DF808B0          STRB.W  R11, [SP,#0x48+var_40]
  08059A76  05F21310          ADDW    R0, R5, #0x113
  08059A7A  0590              STR     R0, [SP,#0x48+var_34]
  08059A7C  1321              MOVS    R1, #0x13
  08059A7E  D6F753F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059A82  03A9              ADD     R1, SP, #0x48+var_3C
  08059A84  0091              STR     R1, [SP,#0x48+var_48]
  08059A86  9DF80A30          LDRB.W  R3, [SP,#0x48+var_3E]
  08059A8A  0246              MOV     R2, R0
  08059A8C  0599              LDR     R1, [SP,#0x48+var_34]
  08059A8E  9DF81000          LDRB.W  R0, [SP,#0x48+var_38]
  08059A92  D6F779F9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08059A96  9DF80C00          LDRB.W  R0, [SP,#0x48+var_3C]
  08059A9A  8DF81800          STRB.W  R0, [SP,#0x48+var_30]
  08059A9E  0022              MOVS    R2, #0
  08059AA0  04A9              ADD     R1, SP, #0x48+var_38
  08059AA2  02A8              ADD     R0, SP, #0x48+var_40
  08059AA4  E0F796FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059AA8  0BF1280B          ADD.W   R11, R11, #0x28 ; '('
  08059AAC  05F21305          ADDW    R5, R5, #0x13
  08059AB0  7F1E              SUBS    R7, R7, #1
  08059AB2  DED1              BNE     loc_8059A72  ; XREF OUT: 0x08059A72:loc_8059A72
loc_8059AB4:
  ; XREF IN: 0x08059A4C(Code_Near_Jump)
  08059AB4  0220              MOVS    R0, #2
  08059AB6  8DF81000          STRB.W  R0, [SP,#0x48+var_38]
  08059ABA  0120              MOVS    R0, #1
  08059ABC  8DF81900          STRB.W  R0, [SP,#0x48+var_2F]
  08059AC0  0020              MOVS    R0, #0
  08059AC2  8DF81A00          STRB.W  R0, [SP,#0x48+var_2E]
  08059AC6  0025              MOVS    R5, #0
  08059AC8  CB46              MOV     R11, R9
  08059ACA  0127              MOVS    R7, #1
  08059ACC  DFF8E48A          LDR.W   R8, =unk_804C25C  ; XREF OUT: 0x0804C25C:unk_804C25C, 0x0805A5B4:off_805A5B4
  08059AD0  09F2A816          ADDW    R6, R9, #0x1A8
loc_8059AD4:
  ; XREF IN: 0x08059BEC(Code_Near_Jump)
  08059AD4  05F13300          ADD.W   R0, R5, #0x33 ; '3'
  08059AD8  99F89710          LDRB.W  R1, [R9,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08059ADC  8842              CMP     R0, R1
  08059ADE  1FBF              ITTTT NE
  08059AE0  681C              ADDNE   R0, R5, #1
  08059AE2  09F2A811          ADDWNE  R1, R9, #0x1A8
  08059AE6  8978              LDRBNE  R1, [R1,#(byte_200011EE - 0x200011EC)]  ; XREF OUT: 0x200011EE:byte_200011EE
  08059AE8  8842              CMPNE   R0, R1
  08059AEA  0CBF              ITE EQ
  08059AEC  2924              MOVEQ   R4, #0x29 ; ')'
  08059AEE  2A24              MOVNE   R4, #0x2A ; '*'
  08059AF0  05F1010A          ADD.W   R10, R5, #1
  08059AF4  99F8A801          LDRB.W  R0, [R9,#(byte_200011EC - 0x20001044)]  ; XREF OUT: 0x200011EC:byte_200011EC
  08059AF8  8245              CMP     R10, R0
  08059AFA  8DF80870          STRB.W  R7, [SP,#0x48+var_40]
  08059AFE  3ED1              BNE     loc_8059B7E  ; XREF OUT: 0x08059B7E:loc_8059B7E
  08059B00  7120              MOVS    R0, #0x71 ; 'q'
  08059B02  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  08059B06  2620              MOVS    R0, #0x26 ; '&'
  08059B08  8DF80A00          STRB.W  R0, [SP,#0x48+var_3E]
  08059B0C  0F20              MOVS    R0, #0xF
  08059B0E  8DF80B00          STRB.W  R0, [SP,#0x48+var_3E+1]
  08059B12  2146              MOV     R1, R4
  08059B14  02A8              ADD     R0, SP, #0x48+var_40
  08059B16  E0F7B9FC          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08059B1A  07F10900          ADD.W   R0, R7, #9
  08059B1E  8DF80800          STRB.W  R0, [SP,#0x48+var_40]
  08059B22  7420              MOVS    R0, #0x74 ; 't'
  08059B24  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  08059B28  0E20              MOVS    R0, #0xE
  08059B2A  8DF80A00          STRB.W  R0, [SP,#0x48+var_3E]
  08059B2E  0020              MOVS    R0, #0
  08059B30  8DF80B00          STRB.W  R0, [SP,#0x48+var_3E+1]
  08059B34  0521              MOVS    R1, #5
  08059B36  0BF17E00          ADD.W   R0, R11, #0x7E ; '~'
  08059B3A  D6F7F5F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059B3E  8DF81800          STRB.W  R0, [SP,#0x48+var_30]
  08059B42  0BF27E00          ADDW    R0, R11, #0x7E ; '~'
  08059B46  0590              STR     R0, [SP,#0x48+var_34]
  08059B48  0122              MOVS    R2, #1
  08059B4A  04A9              ADD     R1, SP, #0x48+var_38
  08059B4C  02A8              ADD     R0, SP, #0x48+var_40
  08059B4E  E0F741FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059B52  07F11C00          ADD.W   R0, R7, #0x1C
  08059B56  8DF80800          STRB.W  R0, [SP,#0x48+var_40]
  08059B5A  7420              MOVS    R0, #0x74 ; 't'
  08059B5C  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  08059B60  0020              MOVS    R0, #0
  08059B62  ADF80A00          STRH.W  R0, [SP,#0x48+var_3E]
  08059B66  CDF81C80          STR.W   R8, [SP,#0x48+var_2C]
  08059B6A  0122              MOVS    R2, #1
  08059B6C  07A9              ADD     R1, SP, #0x48+var_2C
  08059B6E  02A8              ADD     R0, SP, #0x48+var_40
  08059B70  E0F7EBFD          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08059B74  7078              LDRB    R0, [R6,#(byte_200011ED - 0x200011EC)]  ; XREF OUT: 0x200011ED:byte_200011ED
  08059B76  8245              CMP     R10, R0
  08059B78  33D1              BNE     loc_8059BE2  ; XREF OUT: 0x08059BE2:loc_8059BE2
  08059B7A  F81D              ADDS    R0, R7, #7
  08059B7C  21E0              B       loc_8059BC2  ; XREF OUT: 0x08059BC2:loc_8059BC2
loc_8059B7E:
  ; XREF IN: 0x08059AFE(Code_Near_Jump)
  08059B7E  7120              MOVS    R0, #0x71 ; 'q'
  08059B80  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  08059B84  2620              MOVS    R0, #0x26 ; '&'
  08059B86  8DF80A00          STRB.W  R0, [SP,#0x48+var_3E]
  08059B8A  0F20              MOVS    R0, #0xF
  08059B8C  8DF80B00          STRB.W  R0, [SP,#0x48+var_3E+1]
  08059B90  0521              MOVS    R1, #5
  08059B92  0BF17E00          ADD.W   R0, R11, #0x7E ; '~'
  08059B96  D6F7C7F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059B9A  8DF81800          STRB.W  R0, [SP,#0x48+var_30]
  08059B9E  0BF27E00          ADDW    R0, R11, #0x7E ; '~'
  08059BA2  0590              STR     R0, [SP,#0x48+var_34]
  08059BA4  0020              MOVS    R0, #0
  08059BA6  0190              STR     R0, [SP,#0x48+var_44]
  08059BA8  0090              STR     R0, [SP,#0x48+var_48]
  08059BAA  0023              MOVS    R3, #0
  08059BAC  04AA              ADD     R2, SP, #0x48+var_38
  08059BAE  2146              MOV     R1, R4
  08059BB0  02A8              ADD     R0, SP, #0x48+var_40
  08059BB2  E0F772FF          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08059BB6  7078              LDRB    R0, [R6,#(byte_200011ED - 0x200011EC)]  ; XREF OUT: 0x200011ED:byte_200011ED
  08059BB8  8245              CMP     R10, R0
  08059BBA  12D1              BNE     loc_8059BE2  ; XREF OUT: 0x08059BE2:loc_8059BE2
  08059BBC  9DF80800          LDRB.W  R0, [SP,#0x48+var_40]
  08059BC0  0A30              ADDS    R0, #0xA
loc_8059BC2:
  ; XREF IN: 0x08059B7C(Code_Near_Jump)
  08059BC2  8DF80800          STRB.W  R0, [SP,#0x48+var_40]
  08059BC6  7420              MOVS    R0, #0x74 ; 't'
  08059BC8  8DF80900          STRB.W  R0, [SP,#0x48+var_3F]
  08059BCC  0020              MOVS    R0, #0
  08059BCE  ADF80A00          STRH.W  R0, [SP,#0x48+var_3E]
  08059BD2  08F10800          ADD.W   R0, R8, #8
  08059BD6  0790              STR     R0, [SP,#0x48+var_2C]
  08059BD8  0122              MOVS    R2, #1
  08059BDA  07A9              ADD     R1, SP, #0x48+var_2C
  08059BDC  02A8              ADD     R0, SP, #0x48+var_40
  08059BDE  E0F7B4FD          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_8059BE2:
  ; XREF IN: 0x08059B78(Code_Near_Jump), 0x08059BBA(Code_Near_Jump)
  08059BE2  6D1C              ADDS    R5, R5, #1
  08059BE4  2837              ADDS    R7, #0x28 ; '('
  08059BE6  0BF2050B          ADDW    R11, R11, #5
  08059BEA  052D              CMP     R5, #5
  08059BEC  FFF672AF          BLT.W   loc_8059AD4  ; XREF OUT: 0x08059AD4:loc_8059AD4
  08059BF0  09B0              ADD     SP, SP, #0x24 ; '$'
  08059BF2  BDE8F08F          POP.W   {R4-R11,PC}
