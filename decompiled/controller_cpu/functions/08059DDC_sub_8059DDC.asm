; ============================================================================
; Function: sub_8059DDC
; Address:  0x08059DDC - 0x0805A078 (size=668 bytes, chunks=1)
; Callees (9):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
; ============================================================================

sub_8059DDC:
  ; XREF IN: 0x080408CC(Data_Offset)
  08059DDC  2DE9F043          PUSH.W  {R4-R9,LR}
  08059DE0  89B0              SUB     SP, SP, #0x24
  08059DE2  0020              MOVS    R0, #0
  08059DE4  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08059DE8  5820              MOVS    R0, #0x58 ; 'X'
  08059DEA  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059DEE  C820              MOVS    R0, #0xC8
  08059DF0  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08059DF4  0820              MOVS    R0, #8
  08059DF6  8DF80F00          STRB.W  R0, [SP,#0x40+var_32+1]
  08059DFA  0220              MOVS    R0, #2
  08059DFC  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  08059E00  DFF87482          LDR.W   R8, =unk_20001044  ; XREF OUT: 0x0805A078:off_805A078, 0x20001044:unk_20001044
  08059E04  08F29E05          ADDW    R5, R8, #0x9E
  08059E08  1421              MOVS    R1, #0x14
  08059E0A  2846              MOV     R0, R5
  08059E0C  D5F78CFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059E10  8DF81C00          STRB.W  R0, [SP,#0x40+var_24]
  08059E14  0695              STR     R5, [SP,#0x40+var_28]
  08059E16  0020              MOVS    R0, #0
  08059E18  8DF81D00          STRB.W  R0, [SP,#0x40+var_23]
  08059E1C  8DF81E00          STRB.W  R0, [SP,#0x40+var_22]
  08059E20  0023              MOVS    R3, #0
  08059E22  0122              MOVS    R2, #1
  08059E24  05A9              ADD     R1, SP, #0x40+var_2C
  08059E26  03A8              ADD     R0, SP, #0x40+var_34
  08059E28  E0F75BFD          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  08059E2C  AC20              MOVS    R0, #0xAC
  08059E2E  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08059E32  6520              MOVS    R0, #0x65 ; 'e'
  08059E34  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059E38  1420              MOVS    R0, #0x14
  08059E3A  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08059E3E  0220              MOVS    R0, #2
  08059E40  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  08059E44  8DF81D00          STRB.W  R0, [SP,#0x40+var_23]
  08059E48  08F2B605          ADDW    R5, R8, #0xB6
  08059E4C  0421              MOVS    R1, #4
  08059E4E  2846              MOV     R0, R5
  08059E50  D5F76AFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059E54  8DF81C00          STRB.W  R0, [SP,#0x40+var_24]
  08059E58  0695              STR     R5, [SP,#0x40+var_28]
  08059E5A  0022              MOVS    R2, #0
  08059E5C  05A9              ADD     R1, SP, #0x40+var_2C
  08059E5E  03A8              ADD     R0, SP, #0x40+var_34
  08059E60  E0F7B8FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059E64  08F29705          ADDW    R5, R8, #0x97
  08059E68  687F              LDRB    R0, [R5,#(byte_200010F8 - 0x200010DB)]  ; XREF OUT: 0x200010F8:byte_200010F8
  08059E6A  80B1              CBZ     R0, loc_8059E8E  ; XREF OUT: 0x08059E8E:loc_8059E8E
  08059E6C  2220              MOVS    R0, #0x22 ; '"'
  08059E6E  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08059E72  6A20              MOVS    R0, #0x6A ; 'j'
  08059E74  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059E78  0020              MOVS    R0, #0
  08059E7A  ADF80E00          STRH.W  R0, [SP,#0x40+var_32]
  08059E7E  DFF84007          LDR.W   R0, =unk_804C204  ; XREF OUT: 0x0804C204:unk_804C204, 0x0805A5C0:off_805A5C0
  08059E82  0490              STR     R0, [SP,#0x40+var_30]
  08059E84  0022              MOVS    R2, #0
  08059E86  04A9              ADD     R1, SP, #0x40+var_30
  08059E88  03A8              ADD     R0, SP, #0x40+var_34
  08059E8A  E0F75EFC          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_8059E8E:
  ; XREF IN: 0x08059E6A(Code_Near_Jump)
  08059E8E  A87F              LDRB    R0, [R5,#(byte_200010F9 - 0x200010DB)]  ; XREF OUT: 0x200010F9:byte_200010F9
  08059E90  80B1              CBZ     R0, loc_8059EB4  ; XREF OUT: 0x08059EB4:loc_8059EB4
  08059E92  A320              MOVS    R0, #0xA3
  08059E94  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08059E98  6A20              MOVS    R0, #0x6A ; 'j'
  08059E9A  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059E9E  0020              MOVS    R0, #0
  08059EA0  ADF80E00          STRH.W  R0, [SP,#0x40+var_32]
  08059EA4  DFF81C07          LDR.W   R0, =unk_804C20C  ; XREF OUT: 0x0804C20C:unk_804C20C, 0x0805A5C4:off_805A5C4
  08059EA8  0490              STR     R0, [SP,#0x40+var_30]
  08059EAA  0022              MOVS    R2, #0
  08059EAC  04A9              ADD     R1, SP, #0x40+var_30
  08059EAE  03A8              ADD     R0, SP, #0x40+var_34
  08059EB0  E0F74BFC          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_8059EB4:
  ; XREF IN: 0x08059E90(Code_Near_Jump)
  08059EB4  2720              MOVS    R0, #0x27 ; '''
  08059EB6  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08059EBA  6A20              MOVS    R0, #0x6A ; 'j'
  08059EBC  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059EC0  0020              MOVS    R0, #0
  08059EC2  ADF80E00          STRH.W  R0, [SP,#0x40+var_32]
  08059EC6  DFF80007          LDR.W   R0, =unk_804C1F4  ; XREF OUT: 0x0804C1F4:unk_804C1F4, 0x0805A5C8:off_805A5C8
  08059ECA  0490              STR     R0, [SP,#0x40+var_30]
  08059ECC  0022              MOVS    R2, #0
  08059ECE  04A9              ADD     R1, SP, #0x40+var_30
  08059ED0  03A8              ADD     R0, SP, #0x40+var_34
  08059ED2  E0F73AFC          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08059ED6  0220              MOVS    R0, #2
  08059ED8  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08059EDC  0026              MOVS    R6, #0
  08059EDE  4746              MOV     R7, R8
  08059EE0  2724              MOVS    R4, #0x27 ; '''
  08059EE2  DFF8E896          LDR.W   R9, =unk_804C21C  ; XREF OUT: 0x0804C21C:unk_804C21C, 0x0805A5CC:off_805A5CC
loc_8059EE6:
  ; XREF IN: 0x08059F76(Code_Near_Jump)
  08059EE6  8DF80C40          STRB.W  R4, [SP,#0x40+var_34]
  08059EEA  97F8BA30          LDRB.W  R3, [R7,#0xBA]
  08059EEE  C3F16A01          RSB.W   R1, R3, #0x6A ; 'j'
  08059EF2  8DF80D10          STRB.W  R1, [SP,#0x40+var_33]
  08059EF6  8DF80F30          STRB.W  R3, [SP,#0x40+var_32+1]
  08059EFA  0020              MOVS    R0, #0
  08059EFC  0090              STR     R0, [SP,#0x40+var_40]
  08059EFE  9DF80E20          LDRB.W  R2, [SP,#0x40+var_32]
  08059F02  C9B2              UXTB    R1, R1
  08059F04  9DF80C00          LDRB.W  R0, [SP,#0x40+var_34]
  08059F08  D5F76EFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08059F0C  701C              ADDS    R0, R6, #1
  08059F0E  297F              LDRB    R1, [R5,#(byte_200010F7 - 0x200010DB)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08059F10  8842              CMP     R0, R1
  08059F12  2CD1              BNE     loc_8059F6E  ; XREF OUT: 0x08059F6E:loc_8059F6E
  08059F14  A01E              SUBS    R0, R4, #2
  08059F16  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08059F1A  6B20              MOVS    R0, #0x6B ; 'k'
  08059F1C  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059F20  0620              MOVS    R0, #6
  08059F22  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08059F26  0320              MOVS    R0, #3
  08059F28  8DF80F00          STRB.W  R0, [SP,#0x40+var_32+1]
  08059F2C  CDF81090          STR.W   R9, [SP,#0x40+var_30]
  08059F30  0323              MOVS    R3, #3
  08059F32  0622              MOVS    R2, #6
  08059F34  6B21              MOVS    R1, #0x6B ; 'k'
  08059F36  9DF80C00          LDRB.W  R0, [SP,#0x40+var_34]
  08059F3A  D6F790F8          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  08059F3E  0022              MOVS    R2, #0
  08059F40  04A9              ADD     R1, SP, #0x40+var_30
  08059F42  03A8              ADD     R0, SP, #0x40+var_34
  08059F44  E0F701FC          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08059F48  8DF80C40          STRB.W  R4, [SP,#0x40+var_34]
  08059F4C  6A20              MOVS    R0, #0x6A ; 'j'
  08059F4E  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059F52  0220              MOVS    R0, #2
  08059F54  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08059F58  0120              MOVS    R0, #1
  08059F5A  8DF80F00          STRB.W  R0, [SP,#0x40+var_32+1]
  08059F5E  0090              STR     R0, [SP,#0x40+var_40]
  08059F60  0346              MOV     R3, R0
  08059F62  0222              MOVS    R2, #2
  08059F64  6A21              MOVS    R1, #0x6A ; 'j'
  08059F66  9DF80C00          LDRB.W  R0, [SP,#0x40+var_34]
  08059F6A  D5F73DFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8059F6E:
  ; XREF IN: 0x08059F12(Code_Near_Jump)
  08059F6E  761C              ADDS    R6, R6, #1
  08059F70  A41C              ADDS    R4, R4, #2
  08059F72  7F1C              ADDS    R7, R7, #1
  08059F74  3D2E              CMP     R6, #0x3D ; '='
  08059F76  B6DB              BLT     loc_8059EE6  ; XREF OUT: 0x08059EE6:loc_8059EE6
  08059F78  2620              MOVS    R0, #0x26 ; '&'
  08059F7A  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08059F7E  0F20              MOVS    R0, #0xF
  08059F80  8DF80F00          STRB.W  R0, [SP,#0x40+var_32+1]
  08059F84  0220              MOVS    R0, #2
  08059F86  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  08059F8A  0120              MOVS    R0, #1
  08059F8C  8DF81D00          STRB.W  R0, [SP,#0x40+var_23]
  08059F90  0020              MOVS    R0, #0
  08059F92  8DF81E00          STRB.W  R0, [SP,#0x40+var_22]
  08059F96  DFF83866          LDR.W   R6, =unk_804C168  ; XREF OUT: 0x0804C168:unk_804C168, 0x0805A5D0:off_805A5D0
  08059F9A  98F89700          LDRB.W  R0, [R8,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08059F9E  3328              CMP     R0, #0x33 ; '3'
  08059FA0  22D1              BNE     loc_8059FE8  ; XREF OUT: 0x08059FE8:loc_8059FE8
  08059FA2  0120              MOVS    R0, #1
  08059FA4  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08059FA8  7120              MOVS    R0, #0x71 ; 'q'
  08059FAA  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059FAE  2620              MOVS    R0, #0x26 ; '&'
  08059FB0  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08059FB4  0F20              MOVS    R0, #0xF
  08059FB6  8DF80F00          STRB.W  R0, [SP,#0x40+var_32+1]
  08059FBA  2921              MOVS    R1, #0x29 ; ')'
  08059FBC  03A8              ADD     R0, SP, #0x40+var_34
  08059FBE  E0F765FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08059FC2  0B20              MOVS    R0, #0xB
  08059FC4  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08059FC8  7420              MOVS    R0, #0x74 ; 't'
  08059FCA  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08059FCE  E87E              LDRB    R0, [R5,#(byte_200010F6 - 0x200010DB)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08059FD0  0028              CMP     R0, #0
  08059FD2  1ABF              ITTE NE
  08059FD4  06F10800          ADDNE.W R0, R6, #8
  08059FD8  0490              STRNE   R0, [SP,#0x40+var_30]
  08059FDA  0496              STREQ   R6, [SP,#0x40+var_30]
  08059FDC  0122              MOVS    R2, #1
  08059FDE  04A9              ADD     R1, SP, #0x40+var_30
  08059FE0  03A8              ADD     R0, SP, #0x40+var_34
  08059FE2  E0F7B2FB          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08059FE6  14E0              B       loc_805A012  ; XREF OUT: 0x0805A012:loc_805A012
loc_8059FE8:
  ; XREF IN: 0x08059FA0(Code_Near_Jump)
  08059FE8  E87E              LDRB    R0, [R5,#(byte_200010F6 - 0x200010DB)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08059FEA  38B1              CBZ     R0, loc_8059FFC  ; XREF OUT: 0x08059FFC:loc_8059FFC
  08059FEC  0320              MOVS    R0, #3
  08059FEE  0290              STR     R0, [SP,#0x40+var_38]
  08059FF0  0A20              MOVS    R0, #0xA
  08059FF2  0190              STR     R0, [SP,#0x40+var_3C]
  08059FF4  06F10800          ADD.W   R0, R6, #8
  08059FF8  0090              STR     R0, [SP,#0x40+var_40]
  08059FFA  04E0              B       loc_805A006  ; XREF OUT: 0x0805A006:loc_805A006
loc_8059FFC:
  ; XREF IN: 0x08059FEA(Code_Near_Jump)
  08059FFC  0320              MOVS    R0, #3
  08059FFE  0290              STR     R0, [SP,#0x40+var_38]
  0805A000  0A20              MOVS    R0, #0xA
  0805A002  0190              STR     R0, [SP,#0x40+var_3C]
  0805A004  0096              STR     R6, [SP,#0x40+var_40]
loc_805A006:
  ; XREF IN: 0x08059FFA(Code_Near_Jump)
  0805A006  0F23              MOVS    R3, #0xF
  0805A008  2622              MOVS    R2, #0x26 ; '&'
  0805A00A  7121              MOVS    R1, #0x71 ; 'q'
  0805A00C  0120              MOVS    R0, #1
  0805A00E  E2F766F8          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
loc_805A012:
  ; XREF IN: 0x08059FE6(Code_Near_Jump)
  0805A012  0125              MOVS    R5, #1
  0805A014  08F20506          ADDW    R6, R8, #5
  0805A018  2927              MOVS    R7, #0x29 ; ')'
loc_805A01A:
  ; XREF IN: 0x0805A070(Code_Near_Jump)
  0805A01A  05F13300          ADD.W   R0, R5, #0x33 ; '3'
  0805A01E  98F89710          LDRB.W  R1, [R8,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  0805A022  8842              CMP     R0, R1
  0805A024  0CBF              ITE EQ
  0805A026  2924              MOVEQ   R4, #0x29 ; ')'
  0805A028  2A24              MOVNE   R4, #0x2A ; '*'
  0805A02A  8DF80C70          STRB.W  R7, [SP,#0x40+var_34]
  0805A02E  7120              MOVS    R0, #0x71 ; 'q'
  0805A030  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  0805A034  2620              MOVS    R0, #0x26 ; '&'
  0805A036  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  0805A03A  0F20              MOVS    R0, #0xF
  0805A03C  8DF80F00          STRB.W  R0, [SP,#0x40+var_32+1]
  0805A040  0521              MOVS    R1, #5
  0805A042  06F17E00          ADD.W   R0, R6, #0x7E ; '~'
  0805A046  D5F76FFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A04A  8DF81C00          STRB.W  R0, [SP,#0x40+var_24]
  0805A04E  06F27E00          ADDW    R0, R6, #0x7E ; '~'
  0805A052  0690              STR     R0, [SP,#0x40+var_28]
  0805A054  0020              MOVS    R0, #0
  0805A056  0190              STR     R0, [SP,#0x40+var_3C]
  0805A058  0090              STR     R0, [SP,#0x40+var_40]
  0805A05A  0023              MOVS    R3, #0
  0805A05C  05AA              ADD     R2, SP, #0x40+var_2C
  0805A05E  2146              MOV     R1, R4
  0805A060  03A8              ADD     R0, SP, #0x40+var_34
  0805A062  E0F71AFD          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0805A066  6D1C              ADDS    R5, R5, #1
  0805A068  2837              ADDS    R7, #0x28 ; '('
  0805A06A  06F20506          ADDW    R6, R6, #5
  0805A06E  052D              CMP     R5, #5
  0805A070  D3DB              BLT     loc_805A01A  ; XREF OUT: 0x0805A01A:loc_805A01A
  0805A072  09B0              ADD     SP, SP, #0x24 ; '$'
  0805A074  BDE8F083          POP.W   {R4-R9,PC}
