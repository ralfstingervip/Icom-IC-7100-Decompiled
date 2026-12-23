; ============================================================================
; Function: sub_8057F68
; Address:  0x08057F68 - 0x080581F2 (size=650 bytes, chunks=1)
; Callees (6):
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
; Strings referenced (2):
;   0x08058B60: 'RTTY'
;   0x080581F4: 'DATA'
; ============================================================================

sub_8057F68:
  ; XREF IN: 0x0804085C(Data_Offset)
  08057F68  10B5              PUSH    {R4,LR}
  08057F6A  88B0              SUB     SP, SP, #0x20
  08057F6C  4F22              MOVS    R2, #0x4F ; 'O'
  08057F6E  3121              MOVS    R1, #0x31 ; '1'
  08057F70  0020              MOVS    R0, #0
  08057F72  D7F7C2F8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057F76  4F22              MOVS    R2, #0x4F ; 'O'
  08057F78  3121              MOVS    R1, #0x31 ; '1'
  08057F7A  3220              MOVS    R0, #0x32 ; '2'
  08057F7C  D7F7BDF8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057F80  4F22              MOVS    R2, #0x4F ; 'O'
  08057F82  3121              MOVS    R1, #0x31 ; '1'
  08057F84  6320              MOVS    R0, #0x63 ; 'c'
  08057F86  D7F7B8F8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057F8A  4F22              MOVS    R2, #0x4F ; 'O'
  08057F8C  3121              MOVS    R1, #0x31 ; '1'
  08057F8E  9420              MOVS    R0, #0x94
  08057F90  D7F7B3F8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057F94  4F22              MOVS    R2, #0x4F ; 'O'
  08057F96  3121              MOVS    R1, #0x31 ; '1'
  08057F98  C720              MOVS    R0, #0xC7
  08057F9A  D7F7AEF8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08057F9E  C822              MOVS    R2, #0xC8
  08057FA0  3121              MOVS    R1, #0x31 ; '1'
  08057FA2  0020              MOVS    R0, #0
  08057FA4  D6F782FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08057FA8  9522              MOVS    R2, #0x95
  08057FAA  4B21              MOVS    R1, #0x4B ; 'K'
  08057FAC  0020              MOVS    R0, #0
  08057FAE  D6F77DFF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08057FB2  9522              MOVS    R2, #0x95
  08057FB4  6521              MOVS    R1, #0x65 ; 'e'
  08057FB6  0020              MOVS    R0, #0
  08057FB8  D6F778FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08057FBC  C822              MOVS    R2, #0xC8
  08057FBE  7F21              MOVS    R1, #0x7F
  08057FC0  0020              MOVS    R0, #0
  08057FC2  D6F773FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08057FC6  0320              MOVS    R0, #3
  08057FC8  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08057FCC  0120              MOVS    R0, #1
  08057FCE  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  08057FD2  0020              MOVS    R0, #0
  08057FD4  8DF81600          STRB.W  R0, [SP,#0x28+var_12]
  08057FD8  0120              MOVS    R0, #1
  08057FDA  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  08057FDE  3920              MOVS    R0, #0x39 ; '9'
  08057FE0  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  08057FE4  3120              MOVS    R0, #0x31 ; '1'
  08057FE6  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  08057FEA  C8A0              ADR     R0, unk_805830C  ; XREF OUT: 0x0805830C:unk_805830C
  08057FEC  0490              STR     R0, [SP,#0x28+var_18]
  08057FEE  0320              MOVS    R0, #3
  08057FF0  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  08057FF4  0022              MOVS    R2, #0
  08057FF6  03A9              ADD     R1, SP, #0x28+var_1C
  08057FF8  02A8              ADD     R0, SP, #0x28+var_20
  08057FFA  E2F7EBFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08057FFE  3320              MOVS    R0, #0x33 ; '3'
  08058000  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  08058004  3920              MOVS    R0, #0x39 ; '9'
  08058006  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805800A  3020              MOVS    R0, #0x30 ; '0'
  0805800C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  08058010  BFA0              ADR     R0, unk_8058310  ; XREF OUT: 0x08058310:unk_8058310
  08058012  0490              STR     R0, [SP,#0x28+var_18]
  08058014  0220              MOVS    R0, #2
  08058016  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805801A  0022              MOVS    R2, #0
  0805801C  03A9              ADD     R1, SP, #0x28+var_1C
  0805801E  02A8              ADD     R0, SP, #0x28+var_20
  08058020  E2F7D8FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058024  6420              MOVS    R0, #0x64 ; 'd'
  08058026  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805802A  3920              MOVS    R0, #0x39 ; '9'
  0805802C  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  08058030  3020              MOVS    R0, #0x30 ; '0'
  08058032  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  08058036  0FF62830          ADR.W   R0, aRtty_0; "RTTY"  ; XREF OUT: 0x08058B60:aRtty_0
  0805803A  0490              STR     R0, [SP,#0x28+var_18]
  0805803C  0420              MOVS    R0, #4
  0805803E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  08058042  0022              MOVS    R2, #0
  08058044  03A9              ADD     R1, SP, #0x28+var_1C
  08058046  02A8              ADD     R0, SP, #0x28+var_20
  08058048  E2F7C4FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805804C  0120              MOVS    R0, #1
  0805804E  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  08058052  5320              MOVS    R0, #0x53 ; 'S'
  08058054  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  08058058  3120              MOVS    R0, #0x31 ; '1'
  0805805A  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805805E  DAA0              ADR     R0, unk_80583C8  ; XREF OUT: 0x080583C8:unk_80583C8
  08058060  0490              STR     R0, [SP,#0x28+var_18]
  08058062  0220              MOVS    R0, #2
  08058064  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  08058068  0022              MOVS    R2, #0
  0805806A  03A9              ADD     R1, SP, #0x28+var_1C
  0805806C  02A8              ADD     R0, SP, #0x28+var_20
  0805806E  E2F7B1FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058072  3320              MOVS    R0, #0x33 ; '3'
  08058074  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  08058078  5320              MOVS    R0, #0x53 ; 'S'
  0805807A  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805807E  3020              MOVS    R0, #0x30 ; '0'
  08058080  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  08058084  D1A0              ADR     R0, unk_80583CC  ; XREF OUT: 0x080583CC:unk_80583CC
  08058086  0490              STR     R0, [SP,#0x28+var_18]
  08058088  0220              MOVS    R0, #2
  0805808A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805808E  0022              MOVS    R2, #0
  08058090  03A9              ADD     R1, SP, #0x28+var_1C
  08058092  02A8              ADD     R0, SP, #0x28+var_20
  08058094  E2F79EFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058098  6420              MOVS    R0, #0x64 ; 'd'
  0805809A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805809E  5320              MOVS    R0, #0x53 ; 'S'
  080580A0  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  080580A4  3020              MOVS    R0, #0x30 ; '0'
  080580A6  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  080580AA  C9A0              ADR     R0, unk_80583D0  ; XREF OUT: 0x080583D0:unk_80583D0
  080580AC  0490              STR     R0, [SP,#0x28+var_18]
  080580AE  0320              MOVS    R0, #3
  080580B0  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  080580B4  0022              MOVS    R2, #0
  080580B6  03A9              ADD     R1, SP, #0x28+var_1C
  080580B8  02A8              ADD     R0, SP, #0x28+var_20
  080580BA  E2F78BFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080580BE  0120              MOVS    R0, #1
  080580C0  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  080580C4  6D20              MOVS    R0, #0x6D ; 'm'
  080580C6  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  080580CA  3120              MOVS    R0, #0x31 ; '1'
  080580CC  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  080580D0  C0A0              ADR     R0, unk_80583D4  ; XREF OUT: 0x080583D4:unk_80583D4
  080580D2  0490              STR     R0, [SP,#0x28+var_18]
  080580D4  0220              MOVS    R0, #2
  080580D6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  080580DA  0022              MOVS    R2, #0
  080580DC  03A9              ADD     R1, SP, #0x28+var_1C
  080580DE  02A8              ADD     R0, SP, #0x28+var_20
  080580E0  E2F778FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080580E4  DFF8BC46          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080587A4:off_80587A4, 0x20001044:unk_20001044
  080580E8  94F8B200          LDRB.W  R0, [R4,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080580EC  98B1              CBZ     R0, loc_8058116  ; XREF OUT: 0x08058116:loc_8058116
  080580EE  6420              MOVS    R0, #0x64 ; 'd'
  080580F0  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  080580F4  6D20              MOVS    R0, #0x6D ; 'm'
  080580F6  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  080580FA  3020              MOVS    R0, #0x30 ; '0'
  080580FC  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  08058100  0FF2F000          ADR.W   R0, aData; "DATA"  ; XREF OUT: 0x080581F4:aData
  08058104  0490              STR     R0, [SP,#0x28+var_18]
  08058106  0420              MOVS    R0, #4
  08058108  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805810C  0022              MOVS    R2, #0
  0805810E  03A9              ADD     R1, SP, #0x28+var_1C
  08058110  02A8              ADD     R0, SP, #0x28+var_20
  08058112  E2F75FFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8058116:
  ; XREF IN: 0x080580EC(Code_Near_Jump)
  08058116  9720              MOVS    R0, #0x97
  08058118  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0805811C  6920              MOVS    R0, #0x69 ; 'i'
  0805811E  8DF80100          STRB.W  R0, [SP,#0x28+var_28+1]
  08058122  2E20              MOVS    R0, #0x2E ; '.'
  08058124  8DF80200          STRB.W  R0, [SP,#0x28+var_28+2]
  08058128  1520              MOVS    R0, #0x15
  0805812A  8DF80300          STRB.W  R0, [SP,#0x28+var_28+3]
  0805812E  2A21              MOVS    R1, #0x2A ; '*'
  08058130  00A8              ADD     R0, SP, #0x28+var_28
  08058132  E2F7ABF9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08058136  2A21              MOVS    R1, #0x2A ; '*'
  08058138  0FF2C000          ADR.W   R0, dword_80581FC  ; XREF OUT: 0x080581FC:dword_80581FC
  0805813C  0068              LDR     R0, [R0]  ; XREF OUT: 0x080581FC:dword_80581FC
  0805813E  0790              STR     R0, [SP,#0x28+var_C]
  08058140  DFF8640B          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC, 0x08058CA8:off_8058CA8
  08058144  0690              STR     R0, [SP,#0x28+var_10]
  08058146  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  0805814A  3B28              CMP     R0, #0x3B ; ';'
  0805814C  08BF              IT EQ
  0805814E  2921              MOVEQ   R1, #0x29 ; ')'
  08058150  0420              MOVS    R0, #4
  08058152  0190              STR     R0, [SP,#0x28+var_24]
  08058154  0E20              MOVS    R0, #0xE
  08058156  0090              STR     R0, [SP,#0x28+var_28]
  08058158  06AB              ADD     R3, SP, #0x28+var_10
  0805815A  0022              MOVS    R2, #0
  0805815C  07A8              ADD     R0, SP, #0x28+var_C
  0805815E  E2F79CFC          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08058162  94F89700          LDRB.W  R0, [R4,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  08058166  3328              CMP     R0, #0x33 ; '3'
  08058168  05D1              BNE     loc_8058176  ; XREF OUT: 0x08058176:loc_8058176
  0805816A  0120              MOVS    R0, #1
  0805816C  0090              STR     R0, [SP,#0x28+var_28]
  0805816E  1923              MOVS    R3, #0x19
  08058170  3122              MOVS    R2, #0x31 ; '1'
  08058172  3221              MOVS    R1, #0x32 ; '2'
  08058174  39E0              B       loc_80581EA  ; XREF OUT: 0x080581EA:loc_80581EA
loc_8058176:
  ; XREF IN: 0x08058168(Code_Near_Jump)
  08058176  3428              CMP     R0, #0x34 ; '4'
  08058178  06D1              BNE     loc_8058188  ; XREF OUT: 0x08058188:loc_8058188
  0805817A  0120              MOVS    R0, #1
  0805817C  0090              STR     R0, [SP,#0x28+var_28]
  0805817E  1923              MOVS    R3, #0x19
  08058180  3022              MOVS    R2, #0x30 ; '0'
  08058182  3221              MOVS    R1, #0x32 ; '2'
  08058184  3320              MOVS    R0, #0x33 ; '3'
  08058186  30E0              B       loc_80581EA  ; XREF OUT: 0x080581EA:loc_80581EA
loc_8058188:
  ; XREF IN: 0x08058178(Code_Near_Jump)
  08058188  3528              CMP     R0, #0x35 ; '5'
  0805818A  05D1              BNE     loc_8058198  ; XREF OUT: 0x08058198:loc_8058198
  0805818C  0120              MOVS    R0, #1
  0805818E  0090              STR     R0, [SP,#0x28+var_28]
  08058190  1923              MOVS    R3, #0x19
  08058192  3022              MOVS    R2, #0x30 ; '0'
  08058194  3221              MOVS    R1, #0x32 ; '2'
  08058196  27E0              B       loc_80581E8  ; XREF OUT: 0x080581E8:loc_80581E8
loc_8058198:
  ; XREF IN: 0x0805818A(Code_Near_Jump)
  08058198  3628              CMP     R0, #0x36 ; '6'
  0805819A  05D1              BNE     loc_80581A8  ; XREF OUT: 0x080581A8:loc_80581A8
  0805819C  0120              MOVS    R0, #1
  0805819E  0090              STR     R0, [SP,#0x28+var_28]
  080581A0  1923              MOVS    R3, #0x19
  080581A2  3122              MOVS    R2, #0x31 ; '1'
  080581A4  4C21              MOVS    R1, #0x4C ; 'L'
  080581A6  20E0              B       loc_80581EA  ; XREF OUT: 0x080581EA:loc_80581EA
loc_80581A8:
  ; XREF IN: 0x0805819A(Code_Near_Jump)
  080581A8  3728              CMP     R0, #0x37 ; '7'
  080581AA  06D1              BNE     loc_80581BA  ; XREF OUT: 0x080581BA:loc_80581BA
  080581AC  0120              MOVS    R0, #1
  080581AE  0090              STR     R0, [SP,#0x28+var_28]
  080581B0  1923              MOVS    R3, #0x19
  080581B2  3022              MOVS    R2, #0x30 ; '0'
  080581B4  4C21              MOVS    R1, #0x4C ; 'L'
  080581B6  3320              MOVS    R0, #0x33 ; '3'
  080581B8  17E0              B       loc_80581EA  ; XREF OUT: 0x080581EA:loc_80581EA
loc_80581BA:
  ; XREF IN: 0x080581AA(Code_Near_Jump)
  080581BA  3928              CMP     R0, #0x39 ; '9'
  080581BC  05D1              BNE     loc_80581CA  ; XREF OUT: 0x080581CA:loc_80581CA
  080581BE  0120              MOVS    R0, #1
  080581C0  0090              STR     R0, [SP,#0x28+var_28]
  080581C2  1923              MOVS    R3, #0x19
  080581C4  3022              MOVS    R2, #0x30 ; '0'
  080581C6  4C21              MOVS    R1, #0x4C ; 'L'
  080581C8  0EE0              B       loc_80581E8  ; XREF OUT: 0x080581E8:loc_80581E8
loc_80581CA:
  ; XREF IN: 0x080581BC(Code_Near_Jump)
  080581CA  3828              CMP     R0, #0x38 ; '8'
  080581CC  05D1              BNE     loc_80581DA  ; XREF OUT: 0x080581DA:loc_80581DA
  080581CE  0120              MOVS    R0, #1
  080581D0  0090              STR     R0, [SP,#0x28+var_28]
  080581D2  1923              MOVS    R3, #0x19
  080581D4  3122              MOVS    R2, #0x31 ; '1'
  080581D6  6621              MOVS    R1, #0x66 ; 'f'
  080581D8  07E0              B       loc_80581EA  ; XREF OUT: 0x080581EA:loc_80581EA
loc_80581DA:
  ; XREF IN: 0x080581CC(Code_Near_Jump)
  080581DA  3A28              CMP     R0, #0x3A ; ':'
  080581DC  07D1              BNE     loc_80581EE  ; XREF OUT: 0x080581EE:loc_80581EE
  080581DE  0120              MOVS    R0, #1
  080581E0  0090              STR     R0, [SP,#0x28+var_28]
  080581E2  1923              MOVS    R3, #0x19
  080581E4  3022              MOVS    R2, #0x30 ; '0'
  080581E6  6621              MOVS    R1, #0x66 ; 'f'
loc_80581E8:
  ; XREF IN: 0x08058196(Code_Near_Jump), 0x080581C8(Code_Near_Jump)
  080581E8  6420              MOVS    R0, #0x64 ; 'd'
loc_80581EA:
  ; XREF IN: 0x08058174(Code_Near_Jump), 0x08058186(Code_Near_Jump), 0x080581A6(Code_Near_Jump), 0x080581B8(Code_Near_Jump), 0x080581D8(Code_Near_Jump)
  080581EA  D7F7FDFC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80581EE:
  ; XREF IN: 0x080581DC(Code_Near_Jump)
  080581EE  08B0              ADD     SP, SP, #0x20 ; ' '
  080581F0  10BD              POP     {R4,PC}
