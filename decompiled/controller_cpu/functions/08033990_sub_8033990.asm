; ============================================================================
; Function: sub_8033990
; Address:  0x08033990 - 0x08034050 (size=1728 bytes, chunks=1)
; Callees (15):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0802EC0C (sub_802EC0C) [Code_Near_Call]
;   -> 0x0803AC68 (sub_803AC68) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803B280 (sub_803B280) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803AF92 (sub_803AF92) [Code_Near_Call]
;   -> 0x0802F180 (sub_802F180) [Code_Near_Call]
;   -> 0x0803B380 (sub_803B380) [Code_Near_Call]
;   -> 0x0802F270 (sub_802F270) [Code_Near_Call]
;   -> 0x0802F2E2 (sub_802F2E2) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_8033990:
  ; XREF IN: 0x0804073C(Data_Offset)
  08033990  F0B5              PUSH    {R4-R7,LR}
  08033992  89B0              SUB     SP, SP, #0x24
  08033994  02A8              ADD     R0, SP, #0x38+var_30
  08033996  0021              MOVS    R1, #0
  08033998  0160              STR     R1, [R0]
  0803399A  06A8              ADD     R0, SP, #0x38+var_20
  0803399C  0160              STR     R1, [R0]
  0803399E  0321              MOVS    R1, #3
  080339A0  07A8              ADD     R0, SP, #0x38+var_1C
  080339A2  FCF751FE          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  080339A6  DFF8CC49          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08034374:off_8034374, 0x20001044:unk_20001044
  080339AA  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080339AE  0006              LSLS    R0, R0, #0x18
  080339B0  06D5              BPL     loc_80339C0  ; XREF OUT: 0x080339C0:loc_80339C0
  080339B2  0023              MOVS    R3, #0
  080339B4  DFF8C029          LDR.W   R2, =unk_804AB08  ; XREF OUT: 0x08034378:off_8034378, 0x0804AB08:unk_804AB08
  080339B8  0021              MOVS    R1, #0
  080339BA  0846              MOV     R0, R1
  080339BC  08F05CFB          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80339C0:
  ; XREF IN: 0x080339B0(Code_Near_Jump)
  080339C0  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080339C4  0009              LSRS    R0, R0, #4
  080339C6  00F00700          AND.W   R0, R0, #7
  080339CA  411E              SUBS    R1, R0, #1
  080339CC  0329              CMP     R1, #3
  080339CE  0AD8              BHI     loc_80339E6  ; XREF OUT: 0x080339E6:loc_80339E6
  080339D0  0023              MOVS    R3, #0
  080339D2  DFF8A819          LDR.W   R1, =unk_804ABB0  ; XREF OUT: 0x0803437C:off_803437C, 0x0804ABB0:unk_804ABB0
  080339D6  01EBC000          ADD.W   R0, R1, R0,LSL#3
  080339DA  A0F10802          SUB.W   R2, R0, #8
  080339DE  0A21              MOVS    R1, #0xA
  080339E0  0020              MOVS    R0, #0
  080339E2  08F049FB          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80339E6:
  ; XREF IN: 0x080339CE(Code_Near_Jump)
  080339E6  0021              MOVS    R1, #0
  080339E8  1C20              MOVS    R0, #0x1C
  080339EA  FBF70FF9          BL      sub_802EC0C  ; XREF OUT: 0x0802EC0C:sub_802EC0C
  080339EE  94F85100          LDRB.W  R0, [R4,#(byte_20001095 - 0x20001044)]  ; XREF OUT: 0x20001095:byte_20001095
  080339F2  0107              LSLS    R1, R0, #0x1C
  080339F4  1FD5              BPL     loc_8033A36  ; XREF OUT: 0x08033A36:loc_8033A36
  080339F6  4821              MOVS    R1, #0x48 ; 'H'
  080339F8  8DF80810          STRB.W  R1, [SP,#0x38+var_30]
  080339FC  0021              MOVS    R1, #0
  080339FE  8DF80910          STRB.W  R1, [SP,#0x38+var_2F]
  08033A02  1D21              MOVS    R1, #0x1D
  08033A04  8DF80A10          STRB.W  R1, [SP,#0x38+var_2E]
  08033A08  0021              MOVS    R1, #0
  08033A0A  8DF80B10          STRB.W  R1, [SP,#0x38+var_2D]
  08033A0E  04F25106          ADDW    R6, R4, #0x51 ; 'Q'
  08033A12  7178              LDRB    R1, [R6,#(byte_20001096 - 0x20001095)]  ; XREF OUT: 0x20001096:byte_20001096
  08033A14  8DF81910          STRB.W  R1, [SP,#0x38+var_1F]
  08033A18  B178              LDRB    R1, [R6,#(byte_20001097 - 0x20001095)]  ; XREF OUT: 0x20001097:byte_20001097
  08033A1A  8DF81A10          STRB.W  R1, [SP,#0x38+var_1E]
  08033A1E  C0F34001          UBFX.W  R1, R0, #1, #1
  08033A22  8DF81810          STRB.W  R1, [SP,#0x38+var_20]
  08033A26  C0F38000          UBFX.W  R0, R0, #2, #1
  08033A2A  8DF81B00          STRB.W  R0, [SP,#0x38+var_1D]
  08033A2E  06A9              ADD     R1, SP, #0x38+var_20
  08033A30  02A8              ADD     R0, SP, #0x38+var_30
  08033A32  07F019F9          BL      sub_803AC68  ; XREF OUT: 0x0803AC68:sub_803AC68
loc_8033A36:
  ; XREF IN: 0x080339F4(Code_Near_Jump)
  08033A36  04F22705          ADDW    R5, R4, #0x27 ; '''
  08033A3A  E87C              LDRB    R0, [R5,#(byte_2000107E - 0x2000106B)]  ; XREF OUT: 0x2000107E:byte_2000107E
  08033A3C  4009              LSRS    R0, R0, #5
  08033A3E  411E              SUBS    R1, R0, #1
  08033A40  0429              CMP     R1, #4
  08033A42  0AD8              BHI     loc_8033A5A  ; XREF OUT: 0x08033A5A:loc_8033A5A
  08033A44  0023              MOVS    R3, #0
  08033A46  DFF83819          LDR.W   R1, =unk_804B39C  ; XREF OUT: 0x08034380:off_8034380, 0x0804B39C:unk_804B39C
  08033A4A  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033A4E  A0F10802          SUB.W   R2, R0, #8
  08033A52  0A21              MOVS    R1, #0xA
  08033A54  4B20              MOVS    R0, #0x4B ; 'K'
  08033A56  08F00FFB          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033A5A:
  ; XREF IN: 0x08033A42(Code_Near_Jump)
  08033A5A  94F85100          LDRB.W  R0, [R4,#(byte_20001095 - 0x20001044)]  ; XREF OUT: 0x20001095:byte_20001095
  08033A5E  0106              LSLS    R1, R0, #0x18
  08033A60  20D5              BPL     loc_8033AA4  ; XREF OUT: 0x08033AA4:loc_8033AA4
  08033A62  0009              LSRS    R0, R0, #4
  08033A64  00F00700          AND.W   R0, R0, #7
  08033A68  411E              SUBS    R1, R0, #1
  08033A6A  0329              CMP     R1, #3
  08033A6C  1AD8              BHI     loc_8033AA4  ; XREF OUT: 0x08033AA4:loc_8033AA4
  08033A6E  6721              MOVS    R1, #0x67 ; 'g'
  08033A70  8DF80810          STRB.W  R1, [SP,#0x38+var_30]
  08033A74  0021              MOVS    R1, #0
  08033A76  8DF80910          STRB.W  R1, [SP,#0x38+var_2F]
  08033A7A  1B21              MOVS    R1, #0x1B
  08033A7C  8DF80A10          STRB.W  R1, [SP,#0x38+var_2E]
  08033A80  0F21              MOVS    R1, #0xF
  08033A82  8DF80B10          STRB.W  R1, [SP,#0x38+var_2D]
  08033A86  DFF8FC18          LDR.W   R1, =unk_804B550  ; XREF OUT: 0x08034384:off_8034384, 0x0804B550:unk_804B550
  08033A8A  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033A8E  0838              SUBS    R0, #8
  08033A90  0890              STR     R0, [SP,#0x38+var_18]
  08033A92  0020              MOVS    R0, #0
  08033A94  0190              STR     R0, [SP,#0x38+var_34]
  08033A96  0090              STR     R0, [SP,#0x38+var_38]
  08033A98  08AB              ADD     R3, SP, #0x38+var_18
  08033A9A  0022              MOVS    R2, #0
  08033A9C  2A21              MOVS    R1, #0x2A ; '*'
  08033A9E  02A8              ADD     R0, SP, #0x38+var_30
  08033AA0  06F0FBFF          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
loc_8033AA4:
  ; XREF IN: 0x08033A60(Code_Near_Jump), 0x08033A6C(Code_Near_Jump)
  08033AA4  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08033AA8  0007              LSLS    R0, R0, #0x1C
  08033AAA  06D5              BPL     loc_8033ABA  ; XREF OUT: 0x08033ABA:loc_8033ABA
  08033AAC  0023              MOVS    R3, #0
  08033AAE  DFF8D828          LDR.W   R2, =unk_804ABD4  ; XREF OUT: 0x08034388:off_8034388, 0x0804ABD4:unk_804ABD4
  08033AB2  0021              MOVS    R1, #0
  08033AB4  8520              MOVS    R0, #0x85
  08033AB6  08F0DFFA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033ABA:
  ; XREF IN: 0x08033AAA(Code_Near_Jump)
  08033ABA  04F25106          ADDW    R6, R4, #0x51 ; 'Q'
  08033ABE  7079              LDRB    R0, [R6,#(byte_2000109A - 0x20001095)]  ; XREF OUT: 0x2000109A:byte_2000109A
  08033AC0  8006              LSLS    R0, R0, #0x1A
  08033AC2  06D5              BPL     loc_8033AD2  ; XREF OUT: 0x08033AD2:loc_8033AD2
  08033AC4  0023              MOVS    R3, #0
  08033AC6  DFF8C428          LDR.W   R2, =unk_804AC14  ; XREF OUT: 0x0803438C:off_803438C, 0x0804AC14:unk_804AC14
  08033ACA  0021              MOVS    R1, #0
  08033ACC  8B20              MOVS    R0, #0x8B
  08033ACE  08F0D3FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033AD2:
  ; XREF IN: 0x08033AC2(Code_Near_Jump)
  08033AD2  7079              LDRB    R0, [R6,#(byte_2000109A - 0x20001095)]  ; XREF OUT: 0x2000109A:byte_2000109A
  08033AD4  8009              LSRS    R0, R0, #6
  08033AD6  0128              CMP     R0, #1
  08033AD8  04BF              ITT EQ
  08033ADA  0023              MOVEQ   R3, #0
  08033ADC  DFF8B028          LDREQ.W R2, =unk_804ABF4  ; XREF OUT: 0x08034390:off_8034390, 0x0804ABF4:unk_804ABF4
  08033AE0  04D0              BEQ     loc_8033AEC  ; XREF OUT: 0x08033AEC:loc_8033AEC
  08033AE2  0228              CMP     R0, #2
  08033AE4  06D1              BNE     loc_8033AF4  ; XREF OUT: 0x08033AF4:loc_8033AF4
  08033AE6  0023              MOVS    R3, #0
  08033AE8  DFF8A828          LDR.W   R2, =unk_804ABFC  ; XREF OUT: 0x08034394:off_8034394, 0x0804ABFC:unk_804ABFC
loc_8033AEC:
  ; XREF IN: 0x08033AE0(Code_Near_Jump)
  08033AEC  0021              MOVS    R1, #0
  08033AEE  9920              MOVS    R0, #0x99
  08033AF0  08F0C2FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033AF4:
  ; XREF IN: 0x08033AE4(Code_Near_Jump)
  08033AF4  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08033AF8  4008              LSRS    R0, R0, #1
  08033AFA  00F00300          AND.W   R0, R0, #3
  08033AFE  411E              SUBS    R1, R0, #1
  08033B00  0129              CMP     R1, #1
  08033B02  0AD8              BHI     loc_8033B1A  ; XREF OUT: 0x08033B1A:loc_8033B1A
  08033B04  0023              MOVS    R3, #0
  08033B06  DFF89018          LDR.W   R1, =unk_804AC2C  ; XREF OUT: 0x08034398:off_8034398, 0x0804AC2C:unk_804AC2C
  08033B0A  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033B0E  A0F10802          SUB.W   R2, R0, #8
  08033B12  0021              MOVS    R1, #0
  08033B14  A320              MOVS    R0, #0xA3
  08033B16  08F0AFFA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033B1A:
  ; XREF IN: 0x08033B02(Code_Near_Jump)
  08033B1A  AD20              MOVS    R0, #0xAD
  08033B1C  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08033B20  0020              MOVS    R0, #0
  08033B22  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  08033B26  0B20              MOVS    R0, #0xB
  08033B28  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  08033B2C  0220              MOVS    R0, #2
  08033B2E  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  08033B32  0421              MOVS    R1, #4
  08033B34  04F13500          ADD.W   R0, R4, #0x35 ; '5'
  08033B38  FCF7F6F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08033B3C  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08033B40  04F23500          ADDW    R0, R4, #0x35 ; '5'
  08033B44  0490              STR     R0, [SP,#0x38+var_28]
  08033B46  0020              MOVS    R0, #0
  08033B48  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  08033B4C  8DF81600          STRB.W  R0, [SP,#0x38+var_22]
  08033B50  0023              MOVS    R3, #0
  08033B52  AA7C              LDRB    R2, [R5,#(byte_2000107D - 0x2000106B)]  ; XREF OUT: 0x2000107D:byte_2000107D
  08033B54  03A9              ADD     R1, SP, #0x38+var_2C
  08033B56  02A8              ADD     R0, SP, #0x38+var_30
  08033B58  07F092FB          BL      sub_803B280  ; XREF OUT: 0x0803B280:sub_803B280
  08033B5C  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08033B5E  4009              LSRS    R0, R0, #5
  08033B60  00F00300          AND.W   R0, R0, #3
  08033B64  0128              CMP     R0, #1
  08033B66  02D0              BEQ     loc_8033B6E  ; XREF OUT: 0x08033B6E:loc_8033B6E
  08033B68  0228              CMP     R0, #2
  08033B6A  0ED0              BEQ     loc_8033B8A  ; XREF OUT: 0x08033B8A:loc_8033B8A
  08033B6C  1EE0              B       loc_8033BAC  ; XREF OUT: 0x08033BAC:loc_8033BAC
loc_8033B6E:
  ; XREF IN: 0x08033B66(Code_Near_Jump)
  08033B6E  B07D              LDRB    R0, [R6,#(byte_200010AB - 0x20001095)]  ; XREF OUT: 0x200010AB:byte_200010AB
  08033B70  0528              CMP     R0, #5
  08033B72  06D1              BNE     loc_8033B82  ; XREF OUT: 0x08033B82:loc_8033B82
  08033B74  E87C              LDRB    R0, [R5,#(byte_2000107E - 0x2000106B)]  ; XREF OUT: 0x2000107E:byte_2000107E
  08033B76  C007              LSLS    R0, R0, #0x1F
  08033B78  5CBF              ITT PL
  08033B7A  0023              MOVPL   R3, #0
  08033B7C  DFF81C28          LDRPL.W R2, =unk_804AF14  ; XREF OUT: 0x0803439C:off_803439C, 0x0804AF14:unk_804AF14
  08033B80  10D5              BPL     loc_8033BA4  ; XREF OUT: 0x08033BA4:loc_8033BA4
loc_8033B82:
  ; XREF IN: 0x08033B72(Code_Near_Jump)
  08033B82  0023              MOVS    R3, #0
  08033B84  DFF81828          LDR.W   R2, =unk_804AF04  ; XREF OUT: 0x080343A0:off_80343A0, 0x0804AF04:unk_804AF04
  08033B88  0CE0              B       loc_8033BA4  ; XREF OUT: 0x08033BA4:loc_8033BA4
loc_8033B8A:
  ; XREF IN: 0x08033B6A(Code_Near_Jump)
  08033B8A  B07D              LDRB    R0, [R6,#(byte_200010AB - 0x20001095)]  ; XREF OUT: 0x200010AB:byte_200010AB
  08033B8C  0528              CMP     R0, #5
  08033B8E  06D1              BNE     loc_8033B9E  ; XREF OUT: 0x08033B9E:loc_8033B9E
  08033B90  E87C              LDRB    R0, [R5,#(byte_2000107E - 0x2000106B)]  ; XREF OUT: 0x2000107E:byte_2000107E
  08033B92  C007              LSLS    R0, R0, #0x1F
  08033B94  5CBF              ITT PL
  08033B96  0023              MOVPL   R3, #0
  08033B98  DFF80828          LDRPL.W R2, =unk_804AF1C  ; XREF OUT: 0x080343A4:off_80343A4, 0x0804AF1C:unk_804AF1C
  08033B9C  02D5              BPL     loc_8033BA4  ; XREF OUT: 0x08033BA4:loc_8033BA4
loc_8033B9E:
  ; XREF IN: 0x08033B8E(Code_Near_Jump)
  08033B9E  0023              MOVS    R3, #0
  08033BA0  DFF80428          LDR.W   R2, =unk_804AF0C  ; XREF OUT: 0x080343A8:off_80343A8, 0x0804AF0C:unk_804AF0C
loc_8033BA4:
  ; XREF IN: 0x08033B80(Code_Near_Jump), 0x08033B88(Code_Near_Jump), 0x08033B9C(Code_Near_Jump)
  08033BA4  1421              MOVS    R1, #0x14
  08033BA6  B920              MOVS    R0, #0xB9
  08033BA8  08F066FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033BAC:
  ; XREF IN: 0x08033B6C(Code_Near_Jump)
  08033BAC  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08033BAE  0006              LSLS    R0, R0, #0x18
  08033BB0  44BF              ITT MI
  08033BB2  0023              MOVMI   R3, #0
  08033BB4  DFF8F427          LDRMI.W R2, =unk_804AE7C  ; XREF OUT: 0x080343AC:off_80343AC, 0x0804AE7C:unk_804AE7C
  08033BB8  31D4              BMI     loc_8033C1E  ; XREF OUT: 0x08033C1E:loc_8033C1E
  08033BBA  94F85100          LDRB.W  R0, [R4,#(byte_20001095 - 0x20001044)]  ; XREF OUT: 0x20001095:byte_20001095
  08033BBE  C007              LSLS    R0, R0, #0x1F
  08033BC0  06D5              BPL     loc_8033BD0  ; XREF OUT: 0x08033BD0:loc_8033BD0
  08033BC2  0023              MOVS    R3, #0
  08033BC4  DFF8E827          LDR.W   R2, =unk_804B674  ; XREF OUT: 0x080343B0:off_80343B0, 0x0804B674:unk_804B674
  08033BC8  0A21              MOVS    R1, #0xA
  08033BCA  AC20              MOVS    R0, #0xAC
  08033BCC  08F054FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033BD0:
  ; XREF IN: 0x08033BC0(Code_Near_Jump)
  08033BD0  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08033BD2  00F01F00          AND.W   R0, R0, #0x1F
  08033BD6  411E              SUBS    R1, R0, #1
  08033BD8  0729              CMP     R1, #7
  08033BDA  0AD8              BHI     loc_8033BF2  ; XREF OUT: 0x08033BF2:loc_8033BF2
  08033BDC  0023              MOVS    R3, #0
  08033BDE  DFF8801C          LDR.W   R1, =unk_804ADBC  ; XREF OUT: 0x08034860:off_8034860, 0x0804ADBC:unk_804ADBC
  08033BE2  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033BE6  A0F10802          SUB.W   R2, R0, #8
  08033BEA  0A21              MOVS    R1, #0xA
  08033BEC  9920              MOVS    R0, #0x99
  08033BEE  08F043FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033BF2:
  ; XREF IN: 0x08033BDA(Code_Near_Jump)
  08033BF2  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08033BF4  8006              LSLS    R0, R0, #0x1A
  08033BF6  06D5              BPL     loc_8033C06  ; XREF OUT: 0x08033C06:loc_8033C06
  08033BF8  0023              MOVS    R3, #0
  08033BFA  DFF86C2C          LDR.W   R2, =unk_804AC84  ; XREF OUT: 0x08034868:off_8034868, 0x0804AC84:unk_804AC84
  08033BFE  0A21              MOVS    R1, #0xA
  08033C00  9220              MOVS    R0, #0x92
  08033C02  08F039FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033C06:
  ; XREF IN: 0x08033BF6(Code_Near_Jump)
  08033C06  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08033C08  8009              LSRS    R0, R0, #6
  08033C0A  411E              SUBS    R1, R0, #1
  08033C0C  0229              CMP     R1, #2
  08033C0E  0AD8              BHI     loc_8033C26  ; XREF OUT: 0x08033C26:loc_8033C26
  08033C10  0023              MOVS    R3, #0
  08033C12  DFF85C1C          LDR.W   R1, =unk_804AC60  ; XREF OUT: 0x08034870:off_8034870, 0x0804AC60:unk_804AC60
  08033C16  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033C1A  A0F10802          SUB.W   R2, R0, #8
loc_8033C1E:
  ; XREF IN: 0x08033BB8(Code_Near_Jump)
  08033C1E  0A21              MOVS    R1, #0xA
  08033C20  8820              MOVS    R0, #0x88
  08033C22  08F029FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033C26:
  ; XREF IN: 0x08033C0E(Code_Near_Jump)
  08033C26  F07B              LDRB    R0, [R6,#(byte_200010A4 - 0x20001095)]  ; XREF OUT: 0x200010A4:byte_200010A4
  08033C28  C8B3              CBZ     R0, loc_8033C9E  ; XREF OUT: 0x08033C9E:loc_8033C9E
  08033C2A  0520              MOVS    R0, #5
  08033C2C  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  08033C30  3920              MOVS    R0, #0x39 ; '9'
  08033C32  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08033C36  1420              MOVS    R0, #0x14
  08033C38  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  08033C3C  2F20              MOVS    R0, #0x2F ; '/'
  08033C3E  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  08033C42  0220              MOVS    R0, #2
  08033C44  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  08033C48  0421              MOVS    R1, #4
  08033C4A  04F16100          ADD.W   R0, R4, #0x61 ; 'a'
  08033C4E  FCF76BF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08033C52  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08033C56  04F26100          ADDW    R0, R4, #0x61 ; 'a'
  08033C5A  0490              STR     R0, [SP,#0x38+var_28]
  08033C5C  0022              MOVS    R2, #0
  08033C5E  03A9              ADD     R1, SP, #0x38+var_2C
  08033C60  02A8              ADD     R0, SP, #0x38+var_30
  08033C62  06F0B7FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08033C66  6820              MOVS    R0, #0x68 ; 'h'
  08033C68  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08033C6C  1420              MOVS    R0, #0x14
  08033C6E  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  08033C72  1A20              MOVS    R0, #0x1A
  08033C74  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  08033C78  0020              MOVS    R0, #0
  08033C7A  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  08033C7E  0221              MOVS    R1, #2
  08033C80  04F16500          ADD.W   R0, R4, #0x65 ; 'e'
  08033C84  FCF750F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08033C88  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08033C8C  04F26500          ADDW    R0, R4, #0x65 ; 'e'
  08033C90  0490              STR     R0, [SP,#0x38+var_28]
  08033C92  0022              MOVS    R2, #0
  08033C94  03A9              ADD     R1, SP, #0x38+var_2C
  08033C96  02A8              ADD     R0, SP, #0x38+var_30
  08033C98  06F09CFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08033C9C  45E0              B       loc_8033D2A  ; XREF OUT: 0x08033D2A:loc_8033D2A
loc_8033C9E:
  ; XREF IN: 0x08033C28(Code_Near_Jump)
  08033C9E  0921              MOVS    R1, #9
  08033CA0  04F15700          ADD.W   R0, R4, #0x57 ; 'W'
  08033CA4  FCF740F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08033CA8  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  08033CAC  04F25700          ADDW    R0, R4, #0x57 ; 'W'
  08033CB0  0490              STR     R0, [SP,#0x38+var_28]
  08033CB2  0020              MOVS    R0, #0
  08033CB4  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  08033CB8  0220              MOVS    R0, #2
  08033CBA  8DF81600          STRB.W  R0, [SP,#0x38+var_22]
  08033CBE  3079              LDRB    R0, [R6,#(byte_20001099 - 0x20001095)]  ; XREF OUT: 0x20001099:byte_20001099
  08033CC0  0107              LSLS    R1, R0, #0x1C
  08033CC2  4CBF              ITE MI
  08033CC4  8021              MOVMI   R1, #0x80
  08033CC6  0821              MOVPL   R1, #8
  08033CC8  C206              LSLS    R2, R0, #0x1B
  08033CCA  46BF              ITTE MI
  08033CCC  4FF48072          MOVMI.W R2, #0x100
  08033CD0  1143              ORRMI   R1, R2
  08033CD2  41F00801          ORRPL.W R1, R1, #8
  08033CD6  8206              LSLS    R2, R0, #0x1A
  08033CD8  4CBF              ITE MI
  08033CDA  41F02001          ORRMI.W R1, R1, #0x20 ; ' '
  08033CDE  41F01001          ORRPL.W R1, R1, #0x10
  08033CE2  4006              LSLS    R0, R0, #0x19
  08033CE4  4CBF              ITE MI
  08033CE6  41F04003          ORRMI.W R3, R1, #0x40 ; '@'
  08033CEA  41F01003          ORRPL.W R3, R1, #0x10
  08033CEE  04F19800          ADD.W   R0, R4, #0x98
  08033CF2  4079              LDRB    R0, [R0,#(byte_200010E1 - 0x200010DC)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08033CF4  0228              CMP     R0, #2
  08033CF6  02D0              BEQ     loc_8033CFE  ; XREF OUT: 0x08033CFE:loc_8033CFE
  08033CF8  E87C              LDRB    R0, [R5,#(byte_2000107E - 0x2000106B)]  ; XREF OUT: 0x2000107E:byte_2000107E
  08033CFA  C007              LSLS    R0, R0, #0x1F
  08033CFC  07D5              BPL     loc_8033D0E  ; XREF OUT: 0x08033D0E:loc_8033D0E
loc_8033CFE:
  ; XREF IN: 0x08033CF6(Code_Near_Jump)
  08033CFE  1B20              MOVS    R0, #0x1B
  08033D00  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08033D04  1520              MOVS    R0, #0x15
  08033D06  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  08033D0A  0220              MOVS    R0, #2
  08033D0C  06E0              B       loc_8033D1C  ; XREF OUT: 0x08033D1C:loc_8033D1C
loc_8033D0E:
  ; XREF IN: 0x08033CFC(Code_Near_Jump)
  08033D0E  0020              MOVS    R0, #0
  08033D10  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08033D14  1520              MOVS    R0, #0x15
  08033D16  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  08033D1A  0020              MOVS    R0, #0
loc_8033D1C:
  ; XREF IN: 0x08033D0C(Code_Near_Jump)
  08033D1C  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  08033D20  0022              MOVS    R2, #0
  08033D22  03A9              ADD     R1, SP, #0x38+var_2C
  08033D24  02A8              ADD     R0, SP, #0x38+var_30
  08033D26  07F034F9          BL      sub_803AF92  ; XREF OUT: 0x0803AF92:sub_803AF92
loc_8033D2A:
  ; XREF IN: 0x08033C9C(Code_Near_Jump)
  08033D2A  04F29807          ADDW    R7, R4, #0x98
  08033D2E  7879              LDRB    R0, [R7,#(byte_200010E1 - 0x200010DC)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08033D30  0028              CMP     R0, #0
  08033D32  1CBF              ITT NE
  08033D34  94F89800          LDRBNE.W R0, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  08033D38  0A28              CMPNE   R0, #0xA
  08033D3A  40F0FD80          BNE.W   loc_8033F38  ; XREF OUT: 0x08033F38:loc_8033F38
  08033D3E  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08033D40  C008              LSRS    R0, R0, #3
  08033D42  00F00300          AND.W   R0, R0, #3
  08033D46  411E              SUBS    R1, R0, #1
  08033D48  0229              CMP     R1, #2
  08033D4A  0AD8              BHI     loc_8033D62  ; XREF OUT: 0x08033D62:loc_8033D62
  08033D4C  0023              MOVS    R3, #0
  08033D4E  DFF82C1B          LDR.W   R1, =unk_804AF84  ; XREF OUT: 0x0803487C:off_803487C, 0x0804AF84:unk_804AF84
  08033D52  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033D56  A0F10802          SUB.W   R2, R0, #8
  08033D5A  3021              MOVS    R1, #0x30 ; '0'
  08033D5C  0020              MOVS    R0, #0
  08033D5E  08F08BF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033D62:
  ; XREF IN: 0x08033D4A(Code_Near_Jump)
  08033D62  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08033D64  00F00700          AND.W   R0, R0, #7
  08033D68  411E              SUBS    R1, R0, #1
  08033D6A  0329              CMP     R1, #3
  08033D6C  0AD8              BHI     loc_8033D84  ; XREF OUT: 0x08033D84:loc_8033D84
  08033D6E  0023              MOVS    R3, #0
  08033D70  DFF8101B          LDR.W   R1, =unk_804B02C  ; XREF OUT: 0x08034884:off_8034884, 0x0804B02C:unk_804B02C
  08033D74  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033D78  A0F10802          SUB.W   R2, R0, #8
  08033D7C  3021              MOVS    R1, #0x30 ; '0'
  08033D7E  2420              MOVS    R0, #0x24 ; '$'
  08033D80  08F07AF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033D84:
  ; XREF IN: 0x08033D6C(Code_Near_Jump)
  08033D84  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08033D86  4009              LSRS    R0, R0, #5
  08033D88  411E              SUBS    R1, R0, #1
  08033D8A  0329              CMP     R1, #3
  08033D8C  0AD8              BHI     loc_8033DA4  ; XREF OUT: 0x08033DA4:loc_8033DA4
  08033D8E  0023              MOVS    R3, #0
  08033D90  DFF8F41A          LDR.W   R1, =unk_804B0FC  ; XREF OUT: 0x08034888:off_8034888, 0x0804B0FC:unk_804B0FC
  08033D94  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033D98  A0F10802          SUB.W   R2, R0, #8
  08033D9C  3021              MOVS    R1, #0x30 ; '0'
  08033D9E  4A20              MOVS    R0, #0x4A ; 'J'
  08033DA0  08F06AF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033DA4:
  ; XREF IN: 0x08033D8C(Code_Near_Jump)
  08033DA4  287D              LDRB    R0, [R5,#(byte_2000107F - 0x2000106B)]  ; XREF OUT: 0x2000107F:byte_2000107F
  08033DA6  C008              LSRS    R0, R0, #3
  08033DA8  00F00300          AND.W   R0, R0, #3
  08033DAC  411E              SUBS    R1, R0, #1
  08033DAE  0129              CMP     R1, #1
  08033DB0  0AD8              BHI     loc_8033DC8  ; XREF OUT: 0x08033DC8:loc_8033DC8
  08033DB2  0023              MOVS    R3, #0
  08033DB4  DFF8D41A          LDR.W   R1, =unk_804B6AC  ; XREF OUT: 0x0803488C:off_803488C, 0x0804B6AC:unk_804B6AC
  08033DB8  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033DBC  A0F10802          SUB.W   R2, R0, #8
  08033DC0  3021              MOVS    R1, #0x30 ; '0'
  08033DC2  7A20              MOVS    R0, #0x7A ; 'z'
  08033DC4  08F058F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033DC8:
  ; XREF IN: 0x08033DB0(Code_Near_Jump)
  08033DC8  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08033DCA  C007              LSLS    R0, R0, #0x1F
  08033DCC  06D5              BPL     loc_8033DDC  ; XREF OUT: 0x08033DDC:loc_8033DDC
  08033DCE  0023              MOVS    R3, #0
  08033DD0  DFF8BC2A          LDR.W   R2, =unk_804B234  ; XREF OUT: 0x08034890:off_8034890, 0x0804B234:unk_804B234
  08033DD4  3021              MOVS    R1, #0x30 ; '0'
  08033DD6  9720              MOVS    R0, #0x97
  08033DD8  08F04EF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033DDC:
  ; XREF IN: 0x08033DCC(Code_Near_Jump)
  08033DDC  3021              MOVS    R1, #0x30 ; '0'
  08033DDE  A720              MOVS    R0, #0xA7
  08033DE0  FBF7CEF9          BL      sub_802F180  ; XREF OUT: 0x0802F180:sub_802F180
  08033DE4  A87A              LDRB    R0, [R5,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  08033DE6  0006              LSLS    R0, R0, #0x18
  08033DE8  06D5              BPL     loc_8033DF8  ; XREF OUT: 0x08033DF8:loc_8033DF8
  08033DEA  0023              MOVS    R3, #0
  08033DEC  DFF8A42A          LDR.W   R2, =unk_804B278  ; XREF OUT: 0x08034894:off_8034894, 0x0804B278:unk_804B278
  08033DF0  3A21              MOVS    R1, #0x3A ; ':'
  08033DF2  0020              MOVS    R0, #0
  08033DF4  08F040F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033DF8:
  ; XREF IN: 0x08033DE8(Code_Near_Jump)
  08033DF8  A87A              LDRB    R0, [R5,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  08033DFA  4006              LSLS    R0, R0, #0x19
  08033DFC  06D5              BPL     loc_8033E0C  ; XREF OUT: 0x08033E0C:loc_8033E0C
  08033DFE  0023              MOVS    R3, #0
  08033E00  DFF8942A          LDR.W   R2, =unk_804B29C  ; XREF OUT: 0x08034898:off_8034898, 0x0804B29C:unk_804B29C
  08033E04  3A21              MOVS    R1, #0x3A ; ':'
  08033E06  1F20              MOVS    R0, #0x1F
  08033E08  08F036F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033E0C:
  ; XREF IN: 0x08033DFC(Code_Near_Jump)
  08033E0C  A87A              LDRB    R0, [R5,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  08033E0E  8006              LSLS    R0, R0, #0x1A
  08033E10  06D5              BPL     loc_8033E20  ; XREF OUT: 0x08033E20:loc_8033E20
  08033E12  0023              MOVS    R3, #0
  08033E14  DFF8842A          LDR.W   R2, =unk_804B2C4  ; XREF OUT: 0x0803489C:off_803489C, 0x0804B2C4:unk_804B2C4
  08033E18  3A21              MOVS    R1, #0x3A ; ':'
  08033E1A  2F20              MOVS    R0, #0x2F ; '/'
  08033E1C  08F02CF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033E20:
  ; XREF IN: 0x08033E10(Code_Near_Jump)
  08033E20  A87A              LDRB    R0, [R5,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  08033E22  C008              LSRS    R0, R0, #3
  08033E24  00F00300          AND.W   R0, R0, #3
  08033E28  411E              SUBS    R1, R0, #1
  08033E2A  0129              CMP     R1, #1
  08033E2C  0AD8              BHI     loc_8033E44  ; XREF OUT: 0x08033E44:loc_8033E44
  08033E2E  0023              MOVS    R3, #0
  08033E30  DFF86C1A          LDR.W   R1, =unk_804B314  ; XREF OUT: 0x080348A0:off_80348A0, 0x0804B314:unk_804B314
  08033E34  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033E38  A0F10802          SUB.W   R2, R0, #8
  08033E3C  3A21              MOVS    R1, #0x3A ; ':'
  08033E3E  4020              MOVS    R0, #0x40 ; '@'
  08033E40  08F01AF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033E44:
  ; XREF IN: 0x08033E2C(Code_Near_Jump)
  08033E44  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08033E46  0007              LSLS    R0, R0, #0x1C
  08033E48  06D5              BPL     loc_8033E58  ; XREF OUT: 0x08033E58:loc_8033E58
  08033E4A  0023              MOVS    R3, #0
  08033E4C  DFF8542A          LDR.W   R2, =unk_804B180  ; XREF OUT: 0x080348A4:off_80348A4, 0x0804B180:unk_804B180
  08033E50  3A21              MOVS    R1, #0x3A ; ':'
  08033E52  5320              MOVS    R0, #0x53 ; 'S'
  08033E54  08F010F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033E58:
  ; XREF IN: 0x08033E48(Code_Near_Jump)
  08033E58  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08033E5A  C006              LSLS    R0, R0, #0x1B
  08033E5C  06D5              BPL     loc_8033E6C  ; XREF OUT: 0x08033E6C:loc_8033E6C
  08033E5E  0023              MOVS    R3, #0
  08033E60  DFF8442A          LDR.W   R2, =unk_804B144  ; XREF OUT: 0x080348A8:off_80348A8, 0x0804B144:unk_804B144
  08033E64  3A21              MOVS    R1, #0x3A ; ':'
  08033E66  6E20              MOVS    R0, #0x6E ; 'n'
  08033E68  08F006F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033E6C:
  ; XREF IN: 0x08033E5C(Code_Near_Jump)
  08033E6C  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08033E6E  4008              LSRS    R0, R0, #1
  08033E70  00F00300          AND.W   R0, R0, #3
  08033E74  411E              SUBS    R1, R0, #1
  08033E76  0229              CMP     R1, #2
  08033E78  0AD8              BHI     loc_8033E90  ; XREF OUT: 0x08033E90:loc_8033E90
  08033E7A  0023              MOVS    R3, #0
  08033E7C  DFF82C1A          LDR.W   R1, =unk_804B20C  ; XREF OUT: 0x080348AC:off_80348AC, 0x0804B20C:unk_804B20C
  08033E80  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033E84  A0F10802          SUB.W   R2, R0, #8
  08033E88  3A21              MOVS    R1, #0x3A ; ':'
  08033E8A  8320              MOVS    R0, #0x83
  08033E8C  08F0F4F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033E90:
  ; XREF IN: 0x08033E78(Code_Near_Jump)
  08033E90  94F89800          LDRB.W  R0, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  08033E94  0A28              CMP     R0, #0xA
  08033E96  15D0              BEQ     loc_8033EC4  ; XREF OUT: 0x08033EC4:loc_8033EC4
  08033E98  0020              MOVS    R0, #0
  08033E9A  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08033E9E  4520              MOVS    R0, #0x45 ; 'E'
  08033EA0  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  08033EA4  E87A              LDRB    R0, [R5,#(byte_20001076 - 0x2000106B)]  ; XREF OUT: 0x20001076:byte_20001076
  08033EA6  8DF81C00          STRB.W  R0, [SP,#0x38+var_1C]
  08033EAA  287B              LDRB    R0, [R5,#(byte_20001077 - 0x2000106B)]  ; XREF OUT: 0x20001077:byte_20001077
  08033EAC  8DF81D00          STRB.W  R0, [SP,#0x38+var_1B]
  08033EB0  687B              LDRB    R0, [R5,#(byte_20001078 - 0x2000106B)]  ; XREF OUT: 0x20001078:byte_20001078
  08033EB2  8DF81E00          STRB.W  R0, [SP,#0x38+var_1A]
  08033EB6  A87A              LDRB    R0, [R5,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  08033EB8  00F00702          AND.W   R2, R0, #7
  08033EBC  07A9              ADD     R1, SP, #0x38+var_1C
  08033EBE  02A8              ADD     R0, SP, #0x38+var_30
  08033EC0  07F05EFA          BL      sub_803B380  ; XREF OUT: 0x0803B380:sub_803B380
loc_8033EC4:
  ; XREF IN: 0x08033E96(Code_Near_Jump)
  08033EC4  287D              LDRB    R0, [R5,#(byte_2000107F - 0x2000106B)]  ; XREF OUT: 0x2000107F:byte_2000107F
  08033EC6  4009              LSRS    R0, R0, #5
  08033EC8  0428              CMP     R0, #4
  08033ECA  1FD0              BEQ     loc_8033F0C  ; XREF OUT: 0x08033F0C:loc_8033F0C
  08033ECC  411E              SUBS    R1, R0, #1
  08033ECE  0229              CMP     R1, #2
  08033ED0  0AD8              BHI     loc_8033EE8  ; XREF OUT: 0x08033EE8:loc_8033EE8
  08033ED2  0023              MOVS    R3, #0
  08033ED4  DFF8D819          LDR.W   R1, =unk_804B418  ; XREF OUT: 0x080348B0:off_80348B0, 0x0804B418:unk_804B418
  08033ED8  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033EDC  A0F10802          SUB.W   R2, R0, #8
  08033EE0  3A21              MOVS    R1, #0x3A ; ':'
  08033EE2  AD20              MOVS    R0, #0xAD
  08033EE4  08F0C8F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033EE8:
  ; XREF IN: 0x08033ED0(Code_Near_Jump)
  08033EE8  E87C              LDRB    R0, [R5,#(byte_2000107E - 0x2000106B)]  ; XREF OUT: 0x2000107E:byte_2000107E
  08033EEA  4008              LSRS    R0, R0, #1
  08033EEC  00F00300          AND.W   R0, R0, #3
  08033EF0  411E              SUBS    R1, R0, #1
  08033EF2  0129              CMP     R1, #1
  08033EF4  0AD8              BHI     loc_8033F0C  ; XREF OUT: 0x08033F0C:loc_8033F0C
  08033EF6  0023              MOVS    R3, #0
  08033EF8  DFF8B819          LDR.W   R1, =unk_804B460  ; XREF OUT: 0x080348B4:off_80348B4, 0x0804B460:unk_804B460
  08033EFC  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033F00  A0F10802          SUB.W   R2, R0, #8
  08033F04  4A21              MOVS    R1, #0x4A ; 'J'
  08033F06  9020              MOVS    R0, #0x90
  08033F08  08F0B6F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033F0C:
  ; XREF IN: 0x08033ECA(Code_Near_Jump), 0x08033EF4(Code_Near_Jump)
  08033F0C  287D              LDRB    R0, [R5,#(byte_2000107F - 0x2000106B)]  ; XREF OUT: 0x2000107F:byte_2000107F
  08033F0E  4008              LSRS    R0, R0, #1
  08033F10  00F00300          AND.W   R0, R0, #3
  08033F14  411E              SUBS    R1, R0, #1
  08033F16  0129              CMP     R1, #1
  08033F18  0AD8              BHI     loc_8033F30  ; XREF OUT: 0x08033F30:loc_8033F30
  08033F1A  0023              MOVS    R3, #0
  08033F1C  DFF89819          LDR.W   R1, =unk_804D290  ; XREF OUT: 0x080348B8:off_80348B8, 0x0804D290:unk_804D290
  08033F20  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08033F24  A0F10802          SUB.W   R2, R0, #8
  08033F28  4A21              MOVS    R1, #0x4A ; 'J'
  08033F2A  9F20              MOVS    R0, #0x9F
  08033F2C  08F0A4F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8033F30:
  ; XREF IN: 0x08033F18(Code_Near_Jump)
  08033F30  4421              MOVS    R1, #0x44 ; 'D'
  08033F32  AA20              MOVS    R0, #0xAA
  08033F34  FBF79CF9          BL      sub_802F270  ; XREF OUT: 0x0802F270:sub_802F270
loc_8033F38:
  ; XREF IN: 0x08033D3A(Code_Near_Jump)
  08033F38  7879              LDRB    R0, [R7,#(byte_200010E1 - 0x200010DC)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08033F3A  0028              CMP     R0, #0
  08033F3C  1CBF              ITT NE
  08033F3E  94F89810          LDRBNE.W R1, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  08033F42  0A29              CMPNE   R1, #0xA
  08033F44  07D0              BEQ     loc_8033F56  ; XREF OUT: 0x08033F56:loc_8033F56
  08033F46  0129              CMP     R1, #1
  08033F48  18BF              IT NE
  08033F4A  0229              CMPNE   R1, #2
  08033F4C  03D0              BEQ     loc_8033F56  ; XREF OUT: 0x08033F56:loc_8033F56
  08033F4E  0228              CMP     R0, #2
  08033F50  08D0              BEQ     loc_8033F64  ; XREF OUT: 0x08033F64:loc_8033F64
  08033F52  1129              CMP     R1, #0x11
  08033F54  06D1              BNE     loc_8033F64  ; XREF OUT: 0x08033F64:loc_8033F64
loc_8033F56:
  ; XREF IN: 0x08033F44(Code_Near_Jump), 0x08033F4C(Code_Near_Jump)
  08033F56  E87C              LDRB    R0, [R5,#(byte_2000107E - 0x2000106B)]  ; XREF OUT: 0x2000107E:byte_2000107E
  08033F58  C007              LSLS    R0, R0, #0x1F
  08033F5A  03D5              BPL     loc_8033F64  ; XREF OUT: 0x08033F64:loc_8033F64
  08033F5C  2321              MOVS    R1, #0x23 ; '#'
  08033F5E  3A20              MOVS    R0, #0x3A ; ':'
  08033F60  FBF7BFF9          BL      sub_802F2E2  ; XREF OUT: 0x0802F2E2:sub_802F2E2
loc_8033F64:
  ; XREF IN: 0x08033F50(Code_Near_Jump), 0x08033F54(Code_Near_Jump), 0x08033F5A(Code_Near_Jump)
  08033F64  B07D              LDRB    R0, [R6,#(byte_200010AB - 0x20001095)]  ; XREF OUT: 0x200010AB:byte_200010AB
  08033F66  0128              CMP     R0, #1
  08033F68  0BD1              BNE     loc_8033F82  ; XREF OUT: 0x08033F82:loc_8033F82
  08033F6A  0090              STR     R0, [SP,#0x38+var_38]
  08033F6C  0B23              MOVS    R3, #0xB
  08033F6E  2622              MOVS    R2, #0x26 ; '&'
  08033F70  0221              MOVS    R1, #2
  08033F72  1E20              MOVS    R0, #0x1E
  08033F74  FBF738FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08033F78  0F23              MOVS    R3, #0xF
  08033F7A  2A22              MOVS    R2, #0x2A ; '*'
  08033F7C  0021              MOVS    R1, #0
  08033F7E  1C20              MOVS    R0, #0x1C
  08033F80  0DE0              B       loc_8033F9E  ; XREF OUT: 0x08033F9E:loc_8033F9E
loc_8033F82:
  ; XREF IN: 0x08033F68(Code_Near_Jump)
  08033F82  0228              CMP     R0, #2
  08033F84  0DD1              BNE     loc_8033FA2  ; XREF OUT: 0x08033FA2:loc_8033FA2
  08033F86  0120              MOVS    R0, #1
  08033F88  0090              STR     R0, [SP,#0x38+var_38]
  08033F8A  0B23              MOVS    R3, #0xB
  08033F8C  1722              MOVS    R2, #0x17
  08033F8E  0221              MOVS    R1, #2
  08033F90  6920              MOVS    R0, #0x69 ; 'i'
  08033F92  FBF729FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08033F96  0F23              MOVS    R3, #0xF
  08033F98  1B22              MOVS    R2, #0x1B
  08033F9A  0021              MOVS    R1, #0
  08033F9C  6720              MOVS    R0, #0x67 ; 'g'
loc_8033F9E:
  ; XREF IN: 0x08033F80(Code_Near_Jump)
  08033F9E  FBF730F8          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8033FA2:
  ; XREF IN: 0x08033F84(Code_Near_Jump)
  08033FA2  F07B              LDRB    R0, [R6,#(byte_200010A4 - 0x20001095)]  ; XREF OUT: 0x200010A4:byte_200010A4
  08033FA4  0028              CMP     R0, #0
  08033FA6  51D1              BNE     loc_803404C  ; XREF OUT: 0x0803404C:loc_803404C
  08033FA8  7879              LDRB    R0, [R7,#(byte_200010E1 - 0x200010DC)]  ; XREF OUT: 0x200010E1:byte_200010E1
  08033FAA  0228              CMP     R0, #2
  08033FAC  02D0              BEQ     loc_8033FB4  ; XREF OUT: 0x08033FB4:loc_8033FB4
  08033FAE  E87C              LDRB    R0, [R5,#(byte_2000107E - 0x2000106B)]  ; XREF OUT: 0x2000107E:byte_2000107E
  08033FB0  C007              LSLS    R0, R0, #0x1F
  08033FB2  1BD5              BPL     loc_8033FEC  ; XREF OUT: 0x08033FEC:loc_8033FEC
loc_8033FB4:
  ; XREF IN: 0x08033FAC(Code_Near_Jump)
  08033FB4  B07D              LDRB    R0, [R6,#(byte_200010AB - 0x20001095)]  ; XREF OUT: 0x200010AB:byte_200010AB
  08033FB6  0328              CMP     R0, #3
  08033FB8  06D1              BNE     loc_8033FC8  ; XREF OUT: 0x08033FC8:loc_8033FC8
  08033FBA  0120              MOVS    R0, #1
  08033FBC  0090              STR     R0, [SP,#0x38+var_38]
  08033FBE  0E23              MOVS    R3, #0xE
  08033FC0  3022              MOVS    R2, #0x30 ; '0'
  08033FC2  1421              MOVS    R1, #0x14
  08033FC4  1A20              MOVS    R0, #0x1A
  08033FC6  3FE0              B       loc_8034048  ; XREF OUT: 0x08034048:loc_8034048
loc_8033FC8:
  ; XREF IN: 0x08033FB8(Code_Near_Jump)
  08033FC8  0428              CMP     R0, #4
  08033FCA  06D1              BNE     loc_8033FDA  ; XREF OUT: 0x08033FDA:loc_8033FDA
  08033FCC  0120              MOVS    R0, #1
  08033FCE  0090              STR     R0, [SP,#0x38+var_38]
  08033FD0  0E23              MOVS    R3, #0xE
  08033FD2  3022              MOVS    R2, #0x30 ; '0'
  08033FD4  1421              MOVS    R1, #0x14
  08033FD6  4C20              MOVS    R0, #0x4C ; 'L'
  08033FD8  36E0              B       loc_8034048  ; XREF OUT: 0x08034048:loc_8034048
loc_8033FDA:
  ; XREF IN: 0x08033FCA(Code_Near_Jump)
  08033FDA  0528              CMP     R0, #5
  08033FDC  36D1              BNE     loc_803404C  ; XREF OUT: 0x0803404C:loc_803404C
  08033FDE  0120              MOVS    R0, #1
  08033FE0  0090              STR     R0, [SP,#0x38+var_38]
  08033FE2  0E23              MOVS    R3, #0xE
  08033FE4  3022              MOVS    R2, #0x30 ; '0'
  08033FE6  1421              MOVS    R1, #0x14
  08033FE8  7E20              MOVS    R0, #0x7E ; '~'
  08033FEA  2DE0              B       loc_8034048  ; XREF OUT: 0x08034048:loc_8034048
loc_8033FEC:
  ; XREF IN: 0x08033FB2(Code_Near_Jump)
  08033FEC  B07D              LDRB    R0, [R6,#(byte_200010AB - 0x20001095)]  ; XREF OUT: 0x200010AB:byte_200010AB
  08033FEE  0328              CMP     R0, #3
  08033FF0  06D1              BNE     loc_8034000  ; XREF OUT: 0x08034000:loc_8034000
  08033FF2  0120              MOVS    R0, #1
  08033FF4  0090              STR     R0, [SP,#0x38+var_38]
  08033FF6  1C23              MOVS    R3, #0x1C
  08033FF8  4022              MOVS    R2, #0x40 ; '@'
  08033FFA  1421              MOVS    R1, #0x14
  08033FFC  0020              MOVS    R0, #0
  08033FFE  23E0              B       loc_8034048  ; XREF OUT: 0x08034048:loc_8034048
loc_8034000:
  ; XREF IN: 0x08033FF0(Code_Near_Jump)
  08034000  0428              CMP     R0, #4
  08034002  06D1              BNE     loc_8034012  ; XREF OUT: 0x08034012:loc_8034012
  08034004  0120              MOVS    R0, #1
  08034006  0090              STR     R0, [SP,#0x38+var_38]
  08034008  1C23              MOVS    R3, #0x1C
  0803400A  4122              MOVS    R2, #0x41 ; 'A'
  0803400C  1421              MOVS    R1, #0x14
  0803400E  4620              MOVS    R0, #0x46 ; 'F'
  08034010  1AE0              B       loc_8034048  ; XREF OUT: 0x08034048:loc_8034048
loc_8034012:
  ; XREF IN: 0x08034002(Code_Near_Jump)
  08034012  0528              CMP     R0, #5
  08034014  1AD1              BNE     loc_803404C  ; XREF OUT: 0x0803404C:loc_803404C
  08034016  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08034018  C0F34110          UBFX.W  R0, R0, #5, #2
  0803401C  70B1              CBZ     R0, loc_803403C  ; XREF OUT: 0x0803403C:loc_803403C
  0803401E  0120              MOVS    R0, #1
  08034020  0090              STR     R0, [SP,#0x38+var_38]
  08034022  1C23              MOVS    R3, #0x1C
  08034024  2C22              MOVS    R2, #0x2C ; ','
  08034026  1421              MOVS    R1, #0x14
  08034028  8D20              MOVS    R0, #0x8D
  0803402A  FBF7DDFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803402E  0120              MOVS    R0, #1
  08034030  0090              STR     R0, [SP,#0x38+var_38]
  08034032  1323              MOVS    R3, #0x13
  08034034  0F22              MOVS    R2, #0xF
  08034036  1D21              MOVS    R1, #0x1D
  08034038  B920              MOVS    R0, #0xB9
  0803403A  05E0              B       loc_8034048  ; XREF OUT: 0x08034048:loc_8034048
loc_803403C:
  ; XREF IN: 0x0803401C(Code_Near_Jump)
  0803403C  0120              MOVS    R0, #1
  0803403E  0090              STR     R0, [SP,#0x38+var_38]
  08034040  1C23              MOVS    R3, #0x1C
  08034042  3B22              MOVS    R2, #0x3B ; ';'
  08034044  1421              MOVS    R1, #0x14
  08034046  8D20              MOVS    R0, #0x8D
loc_8034048:
  ; XREF IN: 0x08033FC6(Code_Near_Jump), 0x08033FD8(Code_Near_Jump), 0x08033FEA(Code_Near_Jump), 0x08033FFE(Code_Near_Jump), 0x08034010(Code_Near_Jump), 0x0803403A(Code_Near_Jump)
  08034048  FBF7CEFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_803404C:
  ; XREF IN: 0x08033FA6(Code_Near_Jump), 0x08033FDC(Code_Near_Jump), 0x08034014(Code_Near_Jump)
  0803404C  09B0              ADD     SP, SP, #0x24 ; '$'
  0803404E  F0BD              POP     {R4-R7,PC}
