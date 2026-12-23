; ============================================================================
; Function: sub_8059BFC
; Address:  0x08059BFC - 0x08059DD6 (size=474 bytes, chunks=1)
; Callees (9):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803C10E (sub_803C10E) [Code_Near_Call]
; ============================================================================

sub_8059BFC:
  ; XREF IN: 0x080408C4(Data_Offset)
  08059BFC  30B5              PUSH    {R4,R5,LR}
  08059BFE  89B0              SUB     SP, SP, #0x24
  08059C00  0020              MOVS    R0, #0
  08059C02  ADF80C00          STRH.W  R0, [SP,#0x30+var_24]
  08059C06  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  08059C0A  5820              MOVS    R0, #0x58 ; 'X'
  08059C0C  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  08059C10  C820              MOVS    R0, #0xC8
  08059C12  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  08059C16  0820              MOVS    R0, #8
  08059C18  8DF80B00          STRB.W  R0, [SP,#0x30+var_26+1]
  08059C1C  0220              MOVS    R0, #2
  08059C1E  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  08059C22  DFF85444          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0805A078:off_805A078, 0x20001044:unk_20001044
  08059C26  04F29E05          ADDW    R5, R4, #0x9E
  08059C2A  1421              MOVS    R1, #0x14
  08059C2C  2846              MOV     R0, R5
  08059C2E  D6F77BF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059C32  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  08059C36  0595              STR     R5, [SP,#0x30+var_1C]
  08059C38  0020              MOVS    R0, #0
  08059C3A  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059C3E  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  08059C42  0598              LDR     R0, [SP,#0x30+var_1C]
  08059C44  28B1              CBZ     R0, loc_8059C52  ; XREF OUT: 0x08059C52:loc_8059C52
  08059C46  0023              MOVS    R3, #0
  08059C48  0122              MOVS    R2, #1
  08059C4A  04A9              ADD     R1, SP, #0x30+var_20
  08059C4C  02A8              ADD     R0, SP, #0x30+var_28
  08059C4E  E0F748FE          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
loc_8059C52:
  ; XREF IN: 0x08059C44(Code_Near_Jump)
  08059C52  0020              MOVS    R0, #0
  08059C54  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  08059C58  6520              MOVS    R0, #0x65 ; 'e'
  08059C5A  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  08059C5E  1920              MOVS    R0, #0x19
  08059C60  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  08059C64  0220              MOVS    R0, #2
  08059C66  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  08059C6A  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059C6E  04F2B305          ADDW    R5, R4, #0xB3
  08059C72  0221              MOVS    R1, #2
  08059C74  2846              MOV     R0, R5
  08059C76  D6F757F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059C7A  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  08059C7E  0595              STR     R5, [SP,#0x30+var_1C]
  08059C80  0022              MOVS    R2, #0
  08059C82  04A9              ADD     R1, SP, #0x30+var_20
  08059C84  02A8              ADD     R0, SP, #0x30+var_28
  08059C86  E0F7A5FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059C8A  1920              MOVS    R0, #0x19
  08059C8C  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  08059C90  6520              MOVS    R0, #0x65 ; 'e'
  08059C92  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  08059C96  0C20              MOVS    R0, #0xC
  08059C98  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  08059C9C  0220              MOVS    R0, #2
  08059C9E  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  08059CA2  0020              MOVS    R0, #0
  08059CA4  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059CA8  0220              MOVS    R0, #2
  08059CAA  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  08059CAE  04F2B500          ADDW    R0, R4, #0xB5
  08059CB2  0590              STR     R0, [SP,#0x30+var_1C]
  08059CB4  0022              MOVS    R2, #0
  08059CB6  04A9              ADD     R1, SP, #0x30+var_20
  08059CB8  02A8              ADD     R0, SP, #0x30+var_28
  08059CBA  E0F78BFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059CBE  94F8B200          LDRB.W  R0, [R4,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08059CC2  0006              LSLS    R0, R0, #0x18
  08059CC4  10D5              BPL     loc_8059CE8  ; XREF OUT: 0x08059CE8:loc_8059CE8
  08059CC6  0320              MOVS    R0, #3
  08059CC8  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  08059CCC  6620              MOVS    R0, #0x66 ; 'f'
  08059CCE  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  08059CD2  0020              MOVS    R0, #0
  08059CD4  ADF80A00          STRH.W  R0, [SP,#0x30+var_26]
  08059CD8  DFF8DC08          LDR.W   R0, =unk_804C3E4  ; XREF OUT: 0x0804C3E4:unk_804C3E4, 0x0805A5B8:off_805A5B8
  08059CDC  0790              STR     R0, [SP,#0x30+var_14]
  08059CDE  0022              MOVS    R2, #0
  08059CE0  07A9              ADD     R1, SP, #0x30+var_14
  08059CE2  02A8              ADD     R0, SP, #0x30+var_28
  08059CE4  E0F731FD          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_8059CE8:
  ; XREF IN: 0x08059CC4(Code_Near_Jump)
  08059CE8  04F1B200          ADD.W   R0, R4, #0xB2
  08059CEC  4079              LDRB    R0, [R0,#(byte_200010FB - 0x200010F6)]  ; XREF OUT: 0x200010FB:byte_200010FB
  08059CEE  411E              SUBS    R1, R0, #1
  08059CF0  0129              CMP     R1, #1
  08059CF2  0AD8              BHI     loc_8059D0A  ; XREF OUT: 0x08059D0A:loc_8059D0A
  08059CF4  0023              MOVS    R3, #0
  08059CF6  DFF8C418          LDR.W   R1, =unk_804D2C8  ; XREF OUT: 0x0804D2C8:unk_804D2C8, 0x0805A5BC:off_805A5BC
  08059CFA  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08059CFE  A0F10802          SUB.W   R2, R0, #8
  08059D02  6721              MOVS    R1, #0x67 ; 'g'
  08059D04  0120              MOVS    R0, #1
  08059D06  E2F7B7F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8059D0A:
  ; XREF IN: 0x08059CF2(Code_Near_Jump)
  08059D0A  3720              MOVS    R0, #0x37 ; '7'
  08059D0C  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  08059D10  5A20              MOVS    R0, #0x5A ; 'Z'
  08059D12  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  08059D16  3820              MOVS    R0, #0x38 ; '8'
  08059D18  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  08059D1C  0220              MOVS    R0, #2
  08059D1E  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  08059D22  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059D26  04F2B805          ADDW    R5, R4, #0xB8
  08059D2A  0A21              MOVS    R1, #0xA
  08059D2C  2846              MOV     R0, R5
  08059D2E  D5F7FBFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08059D32  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  08059D36  0595              STR     R5, [SP,#0x30+var_1C]
  08059D38  0022              MOVS    R2, #0
  08059D3A  04A9              ADD     R1, SP, #0x30+var_20
  08059D3C  02A8              ADD     R0, SP, #0x30+var_28
  08059D3E  E0F749FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059D42  7620              MOVS    R0, #0x76 ; 'v'
  08059D44  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  08059D48  5A20              MOVS    R0, #0x5A ; 'Z'
  08059D4A  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  08059D4E  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  08059D52  0220              MOVS    R0, #2
  08059D54  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  08059D58  0020              MOVS    R0, #0
  08059D5A  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059D5E  0620              MOVS    R0, #6
  08059D60  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  08059D64  04F2C200          ADDW    R0, R4, #0xC2
  08059D68  0590              STR     R0, [SP,#0x30+var_1C]
  08059D6A  0022              MOVS    R2, #0
  08059D6C  04A9              ADD     R1, SP, #0x30+var_20
  08059D6E  02A8              ADD     R0, SP, #0x30+var_28
  08059D70  E0F730FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08059D74  0022              MOVS    R2, #0
  08059D76  04A9              ADD     R1, SP, #0x30+var_20
  08059D78  0020              MOVS    R0, #0
  08059D7A  E6F794FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08059D7E  3720              MOVS    R0, #0x37 ; '7'
  08059D80  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  08059D84  6420              MOVS    R0, #0x64 ; 'd'
  08059D86  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  08059D8A  9020              MOVS    R0, #0x90
  08059D8C  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  08059D90  0020              MOVS    R0, #0
  08059D92  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  08059D96  1020              MOVS    R0, #0x10
  08059D98  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  08059D9C  04F2C800          ADDW    R0, R4, #0xC8
  08059DA0  0590              STR     R0, [SP,#0x30+var_1C]
  08059DA2  03A8              ADD     R0, SP, #0x30+var_24
  08059DA4  0190              STR     R0, [SP,#0x30+var_2C]
  08059DA6  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  08059DAA  0090              STR     R0, [SP,#0x30+var_30]
  08059DAC  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  08059DB0  04AA              ADD     R2, SP, #0x30+var_20
  08059DB2  0021              MOVS    R1, #0
  08059DB4  0820              MOVS    R0, #8
  08059DB6  E4F79DFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08059DBA  9DF80C00          LDRB.W  R0, [SP,#0x30+var_24]
  08059DBE  0090              STR     R0, [SP,#0x30+var_30]
  08059DC0  9DF80D30          LDRB.W  R3, [SP,#0x30+var_24+1]
  08059DC4  0022              MOVS    R2, #0
  08059DC6  04A9              ADD     R1, SP, #0x30+var_20
  08059DC8  02A8              ADD     R0, SP, #0x30+var_28
  08059DCA  E0F748FC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08059DCE  E2F79EF9          BL      sub_803C10E  ; XREF OUT: 0x0803C10E:sub_803C10E
  08059DD2  09B0              ADD     SP, SP, #0x24 ; '$'
  08059DD4  30BD              POP     {R4,R5,PC}
