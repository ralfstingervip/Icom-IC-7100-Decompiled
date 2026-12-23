; ============================================================================
; Function: sub_8066D40
; Address:  0x08066D40 - 0x08066EC6 (size=390 bytes, chunks=1)
; Callers (1):
;   <- 0x080406F8 (sub_804054E) [Code_Near_Jump]
; Callees (5):
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x08066EC6 (sub_8066EC6) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A6F0 (sub_803A6F0) [Code_Near_Call]
; Strings referenced (4):
;   0x08066EF4: 'MSG:'
;   0x08066EFC: 'UR?:'
;   0x08066F04: 'RPT?:'
;   0x08066F0C: 'SET  '
; ============================================================================

sub_8066D40:
  ; XREF IN: 0x080406F8(Code_Near_Jump), 0x0804099C(Data_Offset)
  08066D40  10B5              PUSH    {R4,LR}
  08066D42  8CB0              SUB     SP, SP, #0x30
  08066D44  0220              MOVS    R0, #2
  08066D46  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08066D4A  5B20              MOVS    R0, #0x5B ; '['
  08066D4C  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  08066D50  C520              MOVS    R0, #0xC5
  08066D52  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  08066D56  1420              MOVS    R0, #0x14
  08066D58  8DF80B00          STRB.W  R0, [SP,#0x38+var_2D]
  08066D5C  0122              MOVS    R2, #1
  08066D5E  0221              MOVS    R1, #2
  08066D60  02A8              ADD     R0, SP, #0x38+var_30
  08066D62  D3F77BFF          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  08066D66  0720              MOVS    R0, #7
  08066D68  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08066D6C  5C20              MOVS    R0, #0x5C ; '\'
  08066D6E  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  08066D72  BA20              MOVS    R0, #0xBA
  08066D74  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  08066D78  0020              MOVS    R0, #0
  08066D7A  8DF80B00          STRB.W  R0, [SP,#0x38+var_2D]
  08066D7E  03A8              ADD     R0, SP, #0x38+var_2C
  08066D80  0021              MOVS    R1, #0
  08066D82  0022              MOVS    R2, #0
  08066D84  0B46              MOV     R3, R1
  08066D86  0EC0              STM     R0!, {R1-R3}
  08066D88  09A8              ADD     R0, SP, #0x38+var_14
  08066D8A  0EC0              STM     R0!, {R1-R3}
  08066D8C  06A8              ADD     R0, SP, #0x38+var_20
  08066D8E  0EC0              STM     R0!, {R1-R3}
  08066D90  0420              MOVS    R0, #4
  08066D92  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  08066D96  8DF81510          STRB.W  R1, [SP,#0x38+var_23]
  08066D9A  8DF81610          STRB.W  R1, [SP,#0x38+var_22]
  08066D9E  544C              LDR     R4, =unk_20001044  ; XREF OUT: 0x08066EF0:off_8066EF0, 0x20001044:unk_20001044
  08066DA0  94F88803          LDRB.W  R0, [R4,#(byte_200013CC - 0x20001044)]  ; XREF OUT: 0x200013CC:byte_200013CC
  08066DA4  4009              LSRS    R0, R0, #5
  08066DA6  0628              CMP     R0, #6; switch 7 cases
  08066DA8  54D8              BHI     def_8066DAA; jumptable 08066DAA default case  ; XREF OUT: 0x08066E54:def_8066DAA
  08066DAA  DFE800F0          TBB.W   [PC,R0]; switch jump  ; XREF OUT: 0x08066DB6:loc_8066DB6, 0x08066DC0:loc_8066DC0, 0x08066DCA:loc_8066DCA, 0x08066DD4:loc_8066DD4
jpt_8066DAA:
  08066DAE  04                DCB 4; jump table for switch statement
  08066DAF  09                DCB 9
  08066DB0  0E                DCB 0xE
  08066DB1  13                DCB 0x13
  08066DB2  2B                DCB 0x2B
  08066DB3  31                DCB 0x31
  08066DB4  37                DCB 0x37
  08066DB5  00                ALIGN 2
loc_8066DB6:
  ; XREF IN: 0x08066DAA(Code_Near_Jump)
  08066DB6  0420              MOVS    R0, #4; jumptable 08066DAA case 0
  08066DB8  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08066DBC  49A0              ADR     R0, unk_8066EE4  ; XREF OUT: 0x08066EE4:unk_8066EE4
  08066DBE  32E0              B       loc_8066E26  ; XREF OUT: 0x08066E26:loc_8066E26
loc_8066DC0:
  ; XREF IN: 0x08066DAA(Code_Near_Jump)
  08066DC0  0420              MOVS    R0, #4; jumptable 08066DAA case 1
  08066DC2  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08066DC6  48A0              ADR     R0, unk_8066EE8  ; XREF OUT: 0x08066EE8:unk_8066EE8
  08066DC8  2DE0              B       loc_8066E26  ; XREF OUT: 0x08066E26:loc_8066E26
loc_8066DCA:
  ; XREF IN: 0x08066DAA(Code_Near_Jump)
  08066DCA  0420              MOVS    R0, #4; jumptable 08066DAA case 2
  08066DCC  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08066DD0  46A0              ADR     R0, unk_8066EEC  ; XREF OUT: 0x08066EEC:unk_8066EEC
  08066DD2  28E0              B       loc_8066E26  ; XREF OUT: 0x08066E26:loc_8066E26
loc_8066DD4:
  ; XREF IN: 0x08066DAA(Code_Near_Jump)
  08066DD4  0520              MOVS    R0, #5; jumptable 08066DAA case 3
  08066DD6  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08066DDA  0FF21810          ADR.W   R0, aMsg; "MSG:"  ; XREF OUT: 0x08066EF4:aMsg
  08066DDE  0490              STR     R0, [SP,#0x38+var_28]
  08066DE0  0420              MOVS    R0, #4
  08066DE2  8DF82400          STRB.W  R0, [SP,#0x38+var_14]
  08066DE6  04F28830          ADDW    R0, R4, #0x388
  08066DEA  407D              LDRB    R0, [R0,#(byte_200013E1 - 0x200013CC)]  ; XREF OUT: 0x200013E1:byte_200013E1
  08066DEC  8DF82C00          STRB.W  R0, [SP,#0x38+var_C]
  08066DF0  04F28930          ADDW    R0, R4, #0x389
  08066DF4  0A90              STR     R0, [SP,#0x38+var_10]
  08066DF6  0420              MOVS    R0, #4
  08066DF8  8DF81800          STRB.W  R0, [SP,#0x38+var_20]
  08066DFC  8DF82010          STRB.W  R1, [SP,#0x38+var_18]
  08066E00  0791              STR     R1, [SP,#0x38+var_1C]
  08066E02  27E0              B       def_8066DAA; jumptable 08066DAA default case  ; XREF OUT: 0x08066E54:def_8066DAA
loc_8066E04:
  ; XREF IN: 0x08066DAA(Code_Near_Jump)
  08066E04  0520              MOVS    R0, #5; jumptable 08066DAA case 4
  08066E06  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08066E0A  0FF2F000          ADR.W   R0, aUr; "UR?:"  ; XREF OUT: 0x08066EFC:aUr
  08066E0E  0AE0              B       loc_8066E26  ; XREF OUT: 0x08066E26:loc_8066E26
loc_8066E10:
  ; XREF IN: 0x08066DAA(Code_Near_Jump)
  08066E10  0620              MOVS    R0, #6; jumptable 08066DAA case 5
  08066E12  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08066E16  0FF2EC00          ADR.W   R0, aRpt; "RPT?:"  ; XREF OUT: 0x08066F04:aRpt
  08066E1A  04E0              B       loc_8066E26  ; XREF OUT: 0x08066E26:loc_8066E26
loc_8066E1C:
  ; XREF IN: 0x08066DAA(Code_Near_Jump)
  08066E1C  0820              MOVS    R0, #8; jumptable 08066DAA case 6
  08066E1E  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08066E22  0FF2E800          ADR.W   R0, unk_8066F0C  ; XREF OUT: 0x08066F0C:unk_8066F0C
loc_8066E26:
  ; XREF IN: 0x08066DBE(Code_Near_Jump), 0x08066DC8(Code_Near_Jump), 0x08066DD2(Code_Near_Jump), 0x08066E0E(Code_Near_Jump), 0x08066E1A(Code_Near_Jump)
  08066E26  0490              STR     R0, [SP,#0x38+var_28]
  08066E28  0420              MOVS    R0, #4
  08066E2A  8DF82400          STRB.W  R0, [SP,#0x38+var_14]
  08066E2E  94F8AB03          LDRB.W  R0, [R4,#(byte_200013EF - 0x20001044)]  ; XREF OUT: 0x200013EF:byte_200013EF
  08066E32  8DF82C00          STRB.W  R0, [SP,#0x38+var_C]
  08066E36  04F29E30          ADDW    R0, R4, #0x39E
  08066E3A  0A90              STR     R0, [SP,#0x38+var_10]
  08066E3C  00F043F8          BL      sub_8066EC6  ; XREF OUT: 0x08066EC6:sub_8066EC6
  08066E40  8DF81800          STRB.W  R0, [SP,#0x38+var_20]
  08066E44  04F28830          ADDW    R0, R4, #0x388
  08066E48  407D              LDRB    R0, [R0,#(byte_200013E1 - 0x200013CC)]  ; XREF OUT: 0x200013E1:byte_200013E1
  08066E4A  8DF82000          STRB.W  R0, [SP,#0x38+var_18]
  08066E4E  04F28930          ADDW    R0, R4, #0x389
  08066E52  0790              STR     R0, [SP,#0x38+var_1C]
def_8066DAA:
  ; XREF IN: 0x08066DA8(Code_Near_Jump), 0x08066E02(Code_Near_Jump)
  08066E54  0498              LDR     R0, [SP,#0x38+var_28]; jumptable 08066DAA default case
  08066E56  0028              CMP     R0, #0
  08066E58  1CBF              ITT NE
  08066E5A  0A98              LDRNE   R0, [SP,#0x38+var_10]
  08066E5C  0028              CMPNE   R0, #0
  08066E5E  30D0              BEQ     loc_8066EC2  ; XREF OUT: 0x08066EC2:loc_8066EC2
  08066E60  0022              MOVS    R2, #0
  08066E62  03A9              ADD     R1, SP, #0x38+var_2C
  08066E64  02A8              ADD     R0, SP, #0x38+var_30
  08066E66  D3F7B5FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08066E6A  0020              MOVS    R0, #0
  08066E6C  0090              STR     R0, [SP,#0x38+var_38]
  08066E6E  0023              MOVS    R3, #0
  08066E70  9DF81420          LDRB.W  R2, [SP,#0x38+var_24]
  08066E74  0499              LDR     R1, [SP,#0x38+var_28]
  08066E76  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  08066E7A  C8F785FF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08066E7E  C01D              ADDS    R0, R0, #7
  08066E80  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08066E84  0020              MOVS    R0, #0
  08066E86  0090              STR     R0, [SP,#0x38+var_38]
  08066E88  0346              MOV     R3, R0
  08066E8A  9DF81420          LDRB.W  R2, [SP,#0x38+var_24]
  08066E8E  0499              LDR     R1, [SP,#0x38+var_28]
  08066E90  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  08066E94  C8F778FF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08066E98  C0F1BA00          RSB.W   R0, R0, #0xBA
  08066E9C  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  08066EA0  94F88803          LDRB.W  R0, [R4,#(byte_200013CC - 0x20001044)]  ; XREF OUT: 0x200013CC:byte_200013CC
  08066EA4  0009              LSRS    R0, R0, #4
  08066EA6  00F00100          AND.W   R0, R0, #1
  08066EAA  80F00100          EOR.W   R0, R0, #1
  08066EAE  0190              STR     R0, [SP,#0x38+var_34]
  08066EB0  94F8AC03          LDRB.W  R0, [R4,#(byte_200013F0 - 0x20001044)]  ; XREF OUT: 0x200013F0:byte_200013F0
  08066EB4  0090              STR     R0, [SP,#0x38+var_38]
  08066EB6  0023              MOVS    R3, #0
  08066EB8  06AA              ADD     R2, SP, #0x38+var_20
  08066EBA  09A9              ADD     R1, SP, #0x38+var_14
  08066EBC  02A8              ADD     R0, SP, #0x38+var_30
  08066EBE  D3F717FC          BL      sub_803A6F0  ; XREF OUT: 0x0803A6F0:sub_803A6F0
loc_8066EC2:
  ; XREF IN: 0x08066E5E(Code_Near_Jump)
  08066EC2  0CB0              ADD     SP, SP, #0x30 ; '0'
  08066EC4  10BD              POP     {R4,PC}
