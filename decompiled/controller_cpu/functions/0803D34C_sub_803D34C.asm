; ============================================================================
; Function: sub_803D34C
; Address:  0x0803D34C - 0x0803D6A6 (size=858 bytes, chunks=1)
; Callers (1):
;   <- 0x0803BEFE (sub_803BDA6) [Code_Near_Call]
; Callees (6):
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
; ============================================================================

sub_803D34C:
  ; XREF IN: 0x0803BEFE(Code_Near_Call)
  0803D34C  30B5              PUSH    {R4,R5,LR}
  0803D34E  89B0              SUB     SP, SP, #0x24
  0803D350  0020              MOVS    R0, #0
  0803D352  ADF80C00          STRH.W  R0, [SP,#0x30+var_24]
  0803D356  0120              MOVS    R0, #1
  0803D358  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D35C  1820              MOVS    R0, #0x18
  0803D35E  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D362  0020              MOVS    R0, #0
  0803D364  ADF80A00          STRH.W  R0, [SP,#0x30+var_26]
  0803D368  DFF8A40D          LDR.W   R0, =unk_804CB38  ; XREF OUT: 0x0803E110:off_803E110, 0x0804CB38:unk_804CB38
  0803D36C  0790              STR     R0, [SP,#0x30+var_14]
  0803D36E  0022              MOVS    R2, #0
  0803D370  07A9              ADD     R1, SP, #0x30+var_14
  0803D372  02A8              ADD     R0, SP, #0x30+var_28
  0803D374  FDF7E9F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803D378  0120              MOVS    R0, #1
  0803D37A  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D37E  2120              MOVS    R0, #0x21 ; '!'
  0803D380  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D384  C94C              LDR     R4, =unk_20001044  ; XREF OUT: 0x0803D6AC:off_803D6AC, 0x20001044:unk_20001044
  0803D386  04F23605          ADDW    R5, R4, #0x36 ; '6'
  0803D38A  6878              LDRB    R0, [R5,#(byte_2000107B - 0x2000107A)]  ; XREF OUT: 0x2000107B:byte_2000107B
  0803D38C  0128              CMP     R0, #1
  0803D38E  06D0              BEQ     loc_803D39E  ; XREF OUT: 0x0803D39E:loc_803D39E
  0803D390  16D3              BCC     loc_803D3C0  ; XREF OUT: 0x0803D3C0:loc_803D3C0
  0803D392  0328              CMP     R0, #3
  0803D394  09D0              BEQ     loc_803D3AA  ; XREF OUT: 0x0803D3AA:loc_803D3AA
  0803D396  05D3              BCC     loc_803D3A4  ; XREF OUT: 0x0803D3A4:loc_803D3A4
  0803D398  0428              CMP     R0, #4
  0803D39A  09D0              BEQ     loc_803D3B0  ; XREF OUT: 0x0803D3B0:loc_803D3B0
  0803D39C  10E0              B       loc_803D3C0  ; XREF OUT: 0x0803D3C0:loc_803D3C0
loc_803D39E:
  ; XREF IN: 0x0803D38E(Code_Near_Jump)
  0803D39E  DFF8740D          LDR.W   R0, =unk_804CC44  ; XREF OUT: 0x0803E114:off_803E114, 0x0804CC44:unk_804CC44
  0803D3A2  07E0              B       loc_803D3B4  ; XREF OUT: 0x0803D3B4:loc_803D3B4
loc_803D3A4:
  ; XREF IN: 0x0803D396(Code_Near_Jump)
  0803D3A4  DFF8700D          LDR.W   R0, =unk_804CC4C  ; XREF OUT: 0x0803E118:off_803E118, 0x0804CC4C:unk_804CC4C
  0803D3A8  04E0              B       loc_803D3B4  ; XREF OUT: 0x0803D3B4:loc_803D3B4
loc_803D3AA:
  ; XREF IN: 0x0803D394(Code_Near_Jump)
  0803D3AA  DFF8700D          LDR.W   R0, =unk_804CC5C  ; XREF OUT: 0x0803E11C:off_803E11C, 0x0804CC5C:unk_804CC5C
  0803D3AE  01E0              B       loc_803D3B4  ; XREF OUT: 0x0803D3B4:loc_803D3B4
loc_803D3B0:
  ; XREF IN: 0x0803D39A(Code_Near_Jump)
  0803D3B0  DFF86C0D          LDR.W   R0, =unk_804CC54  ; XREF OUT: 0x0803E120:off_803E120, 0x0804CC54:unk_804CC54
loc_803D3B4:
  ; XREF IN: 0x0803D3A2(Code_Near_Jump), 0x0803D3A8(Code_Near_Jump), 0x0803D3AE(Code_Near_Jump)
  0803D3B4  0790              STR     R0, [SP,#0x30+var_14]
  0803D3B6  0022              MOVS    R2, #0
  0803D3B8  07A9              ADD     R1, SP, #0x30+var_14
  0803D3BA  02A8              ADD     R0, SP, #0x30+var_28
  0803D3BC  FDF7C5F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803D3C0:
  ; XREF IN: 0x0803D390(Code_Near_Jump), 0x0803D39C(Code_Near_Jump)
  0803D3C0  0020              MOVS    R0, #0
  0803D3C2  8DF80B00          STRB.W  R0, [SP,#0x30+var_26+1]
  0803D3C6  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0803D3CA  A878              LDRB    R0, [R5,#(byte_2000107C - 0x2000107A)]  ; XREF OUT: 0x2000107C:byte_2000107C
  0803D3CC  10B1              CBZ     R0, loc_803D3D4  ; XREF OUT: 0x0803D3D4:loc_803D3D4
  0803D3CE  0128              CMP     R0, #1
  0803D3D0  5DD0              BEQ     loc_803D48E  ; XREF OUT: 0x0803D48E:loc_803D48E
  0803D3D2  93E0              B       loc_803D4FC  ; XREF OUT: 0x0803D4FC:loc_803D4FC
loc_803D3D4:
  ; XREF IN: 0x0803D3CC(Code_Near_Jump)
  0803D3D4  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D3D6  0106              LSLS    R1, R0, #0x18
  0803D3D8  04D5              BPL     loc_803D3E4  ; XREF OUT: 0x0803D3E4:loc_803D3E4
  0803D3DA  8006              LSLS    R0, R0, #0x1A
  0803D3DC  54BF              ITE PL
  0803D3DE  0720              MOVPL   R0, #7
  0803D3E0  0820              MOVMI   R0, #8
  0803D3E2  07E0              B       loc_803D3F4  ; XREF OUT: 0x0803D3F4:loc_803D3F4
loc_803D3E4:
  ; XREF IN: 0x0803D3D8(Code_Near_Jump)
  0803D3E4  8006              LSLS    R0, R0, #0x1A
  0803D3E6  42BF              ITTT MI
  0803D3E8  0420              MOVMI   R0, #4
  0803D3EA  8DF81000          STRBMI.W R0, [SP,#0x30+var_20]
  0803D3EE  1420              MOVMI   R0, #0x14
  0803D3F0  03D4              BMI     loc_803D3FA  ; XREF OUT: 0x0803D3FA:loc_803D3FA
  0803D3F2  0320              MOVS    R0, #3
loc_803D3F4:
  ; XREF IN: 0x0803D3E2(Code_Near_Jump)
  0803D3F4  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D3F8  1720              MOVS    R0, #0x17
loc_803D3FA:
  ; XREF IN: 0x0803D3F0(Code_Near_Jump)
  0803D3FA  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D3FE  2120              MOVS    R0, #0x21 ; '!'
  0803D400  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D404  9C20              MOVS    R0, #0x9C
  0803D406  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D40A  1021              MOVS    R1, #0x10
  0803D40C  04F13900          ADD.W   R0, R4, #0x39 ; '9'
  0803D410  F2F78AFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D414  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D418  04F23900          ADDW    R0, R4, #0x39 ; '9'
  0803D41C  0590              STR     R0, [SP,#0x30+var_1C]
  0803D41E  0020              MOVS    R0, #0
  0803D420  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D424  03A8              ADD     R0, SP, #0x30+var_24
  0803D426  0190              STR     R0, [SP,#0x30+var_2C]
  0803D428  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803D42C  0090              STR     R0, [SP,#0x30+var_30]
  0803D42E  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803D432  04AA              ADD     R2, SP, #0x30+var_20
  0803D434  0021              MOVS    R1, #0
  0803D436  0020              MOVS    R0, #0
  0803D438  01F05CF8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D43C  9DF80C00          LDRB.W  R0, [SP,#0x30+var_24]
  0803D440  0090              STR     R0, [SP,#0x30+var_30]
  0803D442  9DF80D30          LDRB.W  R3, [SP,#0x30+var_24+1]
  0803D446  0022              MOVS    R2, #0
  0803D448  04A9              ADD     R1, SP, #0x30+var_20
  0803D44A  02A8              ADD     R0, SP, #0x30+var_28
  0803D44C  FDF707F9          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803D450  2120              MOVS    R0, #0x21 ; '!'
  0803D452  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D456  2520              MOVS    R0, #0x25 ; '%'
  0803D458  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D45C  3020              MOVS    R0, #0x30 ; '0'
  0803D45E  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D462  0120              MOVS    R0, #1
  0803D464  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D468  0821              MOVS    R1, #8
  0803D46A  04F14900          ADD.W   R0, R4, #0x49 ; 'I'
  0803D46E  F2F75BFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D472  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D476  04F24900          ADDW    R0, R4, #0x49 ; 'I'
  0803D47A  0590              STR     R0, [SP,#0x30+var_1C]
  0803D47C  0020              MOVS    R0, #0
  0803D47E  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D482  0246              MOV     R2, R0
  0803D484  04A9              ADD     R1, SP, #0x30+var_20
  0803D486  02A8              ADD     R0, SP, #0x30+var_28
  0803D488  FDF7A4F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803D48C  36E0              B       loc_803D4FC  ; XREF OUT: 0x0803D4FC:loc_803D4FC
loc_803D48E:
  ; XREF IN: 0x0803D3D0(Code_Near_Jump)
  0803D48E  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D490  8006              LSLS    R0, R0, #0x1A
  0803D492  42BF              ITTT MI
  0803D494  0420              MOVMI   R0, #4
  0803D496  8DF81000          STRBMI.W R0, [SP,#0x30+var_20]
  0803D49A  1920              MOVMI   R0, #0x19
  0803D49C  03D4              BMI     loc_803D4A6  ; XREF OUT: 0x0803D4A6:loc_803D4A6
  0803D49E  0320              MOVS    R0, #3
  0803D4A0  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D4A4  1C20              MOVS    R0, #0x1C
loc_803D4A6:
  ; XREF IN: 0x0803D49C(Code_Near_Jump)
  0803D4A6  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D4AA  2120              MOVS    R0, #0x21 ; '!'
  0803D4AC  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D4B0  9C20              MOVS    R0, #0x9C
  0803D4B2  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D4B6  0821              MOVS    R1, #8
  0803D4B8  04F14900          ADD.W   R0, R4, #0x49 ; 'I'
  0803D4BC  F2F734FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D4C0  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D4C4  04F24900          ADDW    R0, R4, #0x49 ; 'I'
  0803D4C8  0590              STR     R0, [SP,#0x30+var_1C]
  0803D4CA  0020              MOVS    R0, #0
  0803D4CC  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D4D0  03A8              ADD     R0, SP, #0x30+var_24
  0803D4D2  0190              STR     R0, [SP,#0x30+var_2C]
  0803D4D4  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803D4D8  0090              STR     R0, [SP,#0x30+var_30]
  0803D4DA  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803D4DE  04AA              ADD     R2, SP, #0x30+var_20
  0803D4E0  0021              MOVS    R1, #0
  0803D4E2  0020              MOVS    R0, #0
  0803D4E4  01F006F8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D4E8  9DF80C00          LDRB.W  R0, [SP,#0x30+var_24]
  0803D4EC  0090              STR     R0, [SP,#0x30+var_30]
  0803D4EE  9DF80D30          LDRB.W  R3, [SP,#0x30+var_24+1]
  0803D4F2  0022              MOVS    R2, #0
  0803D4F4  04A9              ADD     R1, SP, #0x30+var_20
  0803D4F6  02A8              ADD     R0, SP, #0x30+var_28
  0803D4F8  FDF7B1F8          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803D4FC:
  ; XREF IN: 0x0803D3D2(Code_Near_Jump), 0x0803D48C(Code_Near_Jump)
  0803D4FC  E87E              LDRB    R0, [R5,#(byte_20001095 - 0x2000107A)]  ; XREF OUT: 0x20001095:byte_20001095
  0803D4FE  80B1              CBZ     R0, loc_803D522  ; XREF OUT: 0x0803D522:loc_803D522
  0803D500  0120              MOVS    R0, #1
  0803D502  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D506  3520              MOVS    R0, #0x35 ; '5'
  0803D508  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D50C  0020              MOVS    R0, #0
  0803D50E  ADF80A00          STRH.W  R0, [SP,#0x30+var_26]
  0803D512  DFF8100C          LDR.W   R0, =unk_804CB5C  ; XREF OUT: 0x0803E124:off_803E124, 0x0804CB5C:unk_804CB5C
  0803D516  0790              STR     R0, [SP,#0x30+var_14]
  0803D518  0022              MOVS    R2, #0
  0803D51A  07A9              ADD     R1, SP, #0x30+var_14
  0803D51C  02A8              ADD     R0, SP, #0x30+var_28
  0803D51E  FDF714F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803D522:
  ; XREF IN: 0x0803D4FE(Code_Near_Jump)
  0803D522  94F87500          LDRB.W  R0, [R4,#(byte_200010B9 - 0x20001044)]  ; XREF OUT: 0x200010B9:byte_200010B9
  0803D526  0028              CMP     R0, #0
  0803D528  14BF              ITE NE
  0803D52A  8420              MOVNE   R0, #0x84
  0803D52C  9C20              MOVEQ   R0, #0x9C
  0803D52E  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D532  2120              MOVS    R0, #0x21 ; '!'
  0803D534  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D538  3320              MOVS    R0, #0x33 ; '3'
  0803D53A  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D53E  0020              MOVS    R0, #0
  0803D540  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D544  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0803D548  287F              LDRB    R0, [R5,#(byte_20001096 - 0x2000107A)]  ; XREF OUT: 0x20001096:byte_20001096
  0803D54A  18B1              CBZ     R0, loc_803D554  ; XREF OUT: 0x0803D554:loc_803D554
  0803D54C  0228              CMP     R0, #2
  0803D54E  3AD0              BEQ     loc_803D5C6  ; XREF OUT: 0x0803D5C6:loc_803D5C6
  0803D550  20D3              BCC     loc_803D594  ; XREF OUT: 0x0803D594:loc_803D594
  0803D552  67E0              B       loc_803D624  ; XREF OUT: 0x0803D624:loc_803D624
loc_803D554:
  ; XREF IN: 0x0803D54A(Code_Near_Jump)
  0803D554  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D556  0106              LSLS    R1, R0, #0x18
  0803D558  04D5              BPL     loc_803D564  ; XREF OUT: 0x0803D564:loc_803D564
  0803D55A  8006              LSLS    R0, R0, #0x1A
  0803D55C  54BF              ITE PL
  0803D55E  0720              MOVPL   R0, #7
  0803D560  0820              MOVMI   R0, #8
  0803D562  0BE0              B       loc_803D57C  ; XREF OUT: 0x0803D57C:loc_803D57C
loc_803D564:
  ; XREF IN: 0x0803D558(Code_Near_Jump)
  0803D564  8006              LSLS    R0, R0, #0x1A
  0803D566  08D5              BPL     loc_803D57A  ; XREF OUT: 0x0803D57A:loc_803D57A
  0803D568  0420              MOVS    R0, #4
  0803D56A  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D56E  9DF80900          LDRB.W  R0, [SP,#0x30+var_27]
  0803D572  C01E              SUBS    R0, R0, #3
  0803D574  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D578  02E0              B       loc_803D580  ; XREF OUT: 0x0803D580:loc_803D580
loc_803D57A:
  ; XREF IN: 0x0803D566(Code_Near_Jump)
  0803D57A  0320              MOVS    R0, #3
loc_803D57C:
  ; XREF IN: 0x0803D562(Code_Near_Jump)
  0803D57C  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
loc_803D580:
  ; XREF IN: 0x0803D578(Code_Near_Jump)
  0803D580  1021              MOVS    R1, #0x10
  0803D582  04F15300          ADD.W   R0, R4, #0x53 ; 'S'
  0803D586  F2F7CFFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D58A  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D58E  04F25300          ADDW    R0, R4, #0x53 ; 'S'
  0803D592  30E0              B       loc_803D5F6  ; XREF OUT: 0x0803D5F6:loc_803D5F6
loc_803D594:
  ; XREF IN: 0x0803D550(Code_Near_Jump)
  0803D594  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D596  8006              LSLS    R0, R0, #0x1A
  0803D598  08D5              BPL     loc_803D5AC  ; XREF OUT: 0x0803D5AC:loc_803D5AC
  0803D59A  0420              MOVS    R0, #4
  0803D59C  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D5A0  9DF80900          LDRB.W  R0, [SP,#0x30+var_27]
  0803D5A4  C01E              SUBS    R0, R0, #3
  0803D5A6  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D5AA  02E0              B       loc_803D5B2  ; XREF OUT: 0x0803D5B2:loc_803D5B2
loc_803D5AC:
  ; XREF IN: 0x0803D598(Code_Near_Jump)
  0803D5AC  0320              MOVS    R0, #3
  0803D5AE  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
loc_803D5B2:
  ; XREF IN: 0x0803D5AA(Code_Near_Jump)
  0803D5B2  0821              MOVS    R1, #8
  0803D5B4  04F16300          ADD.W   R0, R4, #0x63 ; 'c'
  0803D5B8  F2F7B6FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D5BC  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D5C0  04F26300          ADDW    R0, R4, #0x63 ; 'c'
  0803D5C4  17E0              B       loc_803D5F6  ; XREF OUT: 0x0803D5F6:loc_803D5F6
loc_803D5C6:
  ; XREF IN: 0x0803D54E(Code_Near_Jump)
  0803D5C6  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D5C8  8006              LSLS    R0, R0, #0x1A
  0803D5CA  08D5              BPL     loc_803D5DE  ; XREF OUT: 0x0803D5DE:loc_803D5DE
  0803D5CC  0420              MOVS    R0, #4
  0803D5CE  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D5D2  9DF80900          LDRB.W  R0, [SP,#0x30+var_27]
  0803D5D6  C01E              SUBS    R0, R0, #3
  0803D5D8  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D5DC  02E0              B       loc_803D5E4  ; XREF OUT: 0x0803D5E4:loc_803D5E4
loc_803D5DE:
  ; XREF IN: 0x0803D5CA(Code_Near_Jump)
  0803D5DE  0320              MOVS    R0, #3
  0803D5E0  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
loc_803D5E4:
  ; XREF IN: 0x0803D5DC(Code_Near_Jump)
  0803D5E4  0A21              MOVS    R1, #0xA
  0803D5E6  04F16B00          ADD.W   R0, R4, #0x6B ; 'k'
  0803D5EA  F2F79DFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D5EE  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D5F2  04F26B00          ADDW    R0, R4, #0x6B ; 'k'
loc_803D5F6:
  ; XREF IN: 0x0803D592(Code_Near_Jump), 0x0803D5C4(Code_Near_Jump)
  0803D5F6  0590              STR     R0, [SP,#0x30+var_1C]
  0803D5F8  03A8              ADD     R0, SP, #0x30+var_24
  0803D5FA  0190              STR     R0, [SP,#0x30+var_2C]
  0803D5FC  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803D600  0090              STR     R0, [SP,#0x30+var_30]
  0803D602  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803D606  04AA              ADD     R2, SP, #0x30+var_20
  0803D608  0121              MOVS    R1, #1
  0803D60A  0020              MOVS    R0, #0
  0803D60C  00F072FF          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D610  9DF80C00          LDRB.W  R0, [SP,#0x30+var_24]
  0803D614  0090              STR     R0, [SP,#0x30+var_30]
  0803D616  9DF80D30          LDRB.W  R3, [SP,#0x30+var_24+1]
  0803D61A  0022              MOVS    R2, #0
  0803D61C  04A9              ADD     R1, SP, #0x30+var_20
  0803D61E  02A8              ADD     R0, SP, #0x30+var_28
  0803D620  FDF71DF8          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803D624:
  ; XREF IN: 0x0803D552(Code_Near_Jump)
  0803D624  94F87500          LDRB.W  R0, [R4,#(byte_200010B9 - 0x20001044)]  ; XREF OUT: 0x200010B9:byte_200010B9
  0803D628  80B1              CBZ     R0, loc_803D64C  ; XREF OUT: 0x0803D64C:loc_803D64C
  0803D62A  AE20              MOVS    R0, #0xAE
  0803D62C  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D630  3420              MOVS    R0, #0x34 ; '4'
  0803D632  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D636  0020              MOVS    R0, #0
  0803D638  ADF80A00          STRH.W  R0, [SP,#0x30+var_26]
  0803D63C  DFF8F40D          LDR.W   R0, =unk_804CD24  ; XREF OUT: 0x0803E434:off_803E434, 0x0804CD24:unk_804CD24
  0803D640  0790              STR     R0, [SP,#0x30+var_14]
  0803D642  0022              MOVS    R2, #0
  0803D644  07A9              ADD     R1, SP, #0x30+var_14
  0803D646  02A8              ADD     R0, SP, #0x30+var_28
  0803D648  FDF77FF8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803D64C:
  ; XREF IN: 0x0803D628(Code_Near_Jump)
  0803D64C  94F83600          LDRB.W  R0, [R4,#(byte_2000107A - 0x20001044)]  ; XREF OUT: 0x2000107A:byte_2000107A
  0803D650  C0F34110          UBFX.W  R0, R0, #5, #2
  0803D654  0128              CMP     R0, #1
  0803D656  0FD1              BNE     loc_803D678  ; XREF OUT: 0x0803D678:loc_803D678
  0803D658  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D65C  1520              MOVS    R0, #0x15
  0803D65E  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D662  1C20              MOVS    R0, #0x1C
  0803D664  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D668  1920              MOVS    R0, #0x19
  0803D66A  8DF80B00          STRB.W  R0, [SP,#0x30+var_26+1]
  0803D66E  0120              MOVS    R0, #1
  0803D670  0090              STR     R0, [SP,#0x30+var_30]
  0803D672  1923              MOVS    R3, #0x19
  0803D674  1C22              MOVS    R2, #0x1C
  0803D676  11E0              B       loc_803D69C  ; XREF OUT: 0x0803D69C:loc_803D69C
loc_803D678:
  ; XREF IN: 0x0803D656(Code_Near_Jump)
  0803D678  0228              CMP     R0, #2
  0803D67A  12D1              BNE     loc_803D6A2  ; XREF OUT: 0x0803D6A2:loc_803D6A2
  0803D67C  0120              MOVS    R0, #1
  0803D67E  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D682  1520              MOVS    R0, #0x15
  0803D684  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D688  C620              MOVS    R0, #0xC6
  0803D68A  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D68E  1920              MOVS    R0, #0x19
  0803D690  8DF80B00          STRB.W  R0, [SP,#0x30+var_26+1]
  0803D694  0120              MOVS    R0, #1
  0803D696  0090              STR     R0, [SP,#0x30+var_30]
  0803D698  1923              MOVS    R3, #0x19
  0803D69A  C622              MOVS    R2, #0xC6
loc_803D69C:
  ; XREF IN: 0x0803D676(Code_Near_Jump)
  0803D69C  1521              MOVS    R1, #0x15
  0803D69E  F2F7A3FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_803D6A2:
  ; XREF IN: 0x0803D67A(Code_Near_Jump)
  0803D6A2  09B0              ADD     SP, SP, #0x24 ; '$'
  0803D6A4  30BD              POP     {R4,R5,PC}
