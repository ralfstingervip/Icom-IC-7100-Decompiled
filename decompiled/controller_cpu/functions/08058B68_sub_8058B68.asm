; ============================================================================
; Function: sub_8058B68
; Address:  0x08058B68 - 0x08058ED2 (size=874 bytes, chunks=1)
; Callers (2):
;   <- 0x080583C4 (sub_8058314) [Code_Near_Jump]
;   <- 0x0805A360 (sub_805A2E8) [Code_Near_Jump]
; Callees (7):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A7F6 (sub_803A7F6) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0803C10E (sub_803C10E) [Code_Near_Call]
; ============================================================================

sub_8058B68:
  ; XREF IN: 0x0804088C(Data_Offset)
  08058B68  30B5              PUSH    {R4,R5,LR}
  08058B6A  85B0              SUB     SP, SP, #0x14
  08058B6C  0020              MOVS    R0, #0
  08058B6E  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08058B72  5820              MOVS    R0, #0x58 ; 'X'
  08058B74  8DF80500          STRB.W  R0, [SP,#0x20+var_1B]
  08058B78  C820              MOVS    R0, #0xC8
  08058B7A  8DF80600          STRB.W  R0, [SP,#0x20+var_1A]
  08058B7E  0820              MOVS    R0, #8
  08058B80  8DF80700          STRB.W  R0, [SP,#0x20+var_19]
  08058B84  0220              MOVS    R0, #2
  08058B86  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  08058B8A  DFF83C47          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080592C8:off_80592C8, 0x20001044:unk_20001044
  08058B8E  04F29E05          ADDW    R5, R4, #0x9E
  08058B92  1421              MOVS    R1, #0x14
  08058B94  2846              MOV     R0, R5
  08058B96  D7F7C7F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058B9A  8DF81000          STRB.W  R0, [SP,#0x20+var_10]
  08058B9E  0395              STR     R5, [SP,#0x20+var_14]
  08058BA0  0020              MOVS    R0, #0
  08058BA2  8DF81100          STRB.W  R0, [SP,#0x20+var_F]
  08058BA6  8DF81200          STRB.W  R0, [SP,#0x20+var_E]
  08058BAA  0023              MOVS    R3, #0
  08058BAC  0122              MOVS    R2, #1
  08058BAE  02A9              ADD     R1, SP, #0x20+var_18
  08058BB0  01A8              ADD     R0, SP, #0x20+var_1C
  08058BB2  E1F796FE          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  08058BB6  1421              MOVS    R1, #0x14
  08058BB8  2846              MOV     R0, R5
  08058BBA  D7F7B5F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058BBE  0021              MOVS    R1, #0
  08058BC0  0091              STR     R1, [SP,#0x20+var_20]
  08058BC2  0B46              MOV     R3, R1
  08058BC4  0246              MOV     R2, R0
  08058BC6  2946              MOV     R1, R5
  08058BC8  0220              MOVS    R0, #2
  08058BCA  D7F7DDF8          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08058BCE  801D              ADDS    R0, R0, #6
  08058BD0  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08058BD4  5A20              MOVS    R0, #0x5A ; 'Z'
  08058BD6  8DF80500          STRB.W  R0, [SP,#0x20+var_1B]
  08058BDA  6E20              MOVS    R0, #0x6E ; 'n'
  08058BDC  8DF80600          STRB.W  R0, [SP,#0x20+var_1A]
  08058BE0  0020              MOVS    R0, #0
  08058BE2  8DF80700          STRB.W  R0, [SP,#0x20+var_19]
  08058BE6  0220              MOVS    R0, #2
  08058BE8  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  08058BEC  04F2B205          ADDW    R5, R4, #0xB2
  08058BF0  1421              MOVS    R1, #0x14
  08058BF2  2846              MOV     R0, R5
  08058BF4  D7F798F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058BF8  8DF81000          STRB.W  R0, [SP,#0x20+var_10]
  08058BFC  0395              STR     R5, [SP,#0x20+var_14]
  08058BFE  0020              MOVS    R0, #0
  08058C00  8DF81100          STRB.W  R0, [SP,#0x20+var_F]
  08058C04  8DF81200          STRB.W  R0, [SP,#0x20+var_E]
  08058C08  0246              MOV     R2, R0
  08058C0A  02A9              ADD     R1, SP, #0x20+var_18
  08058C0C  01A8              ADD     R0, SP, #0x20+var_1C
  08058C0E  E1F7E1FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058C12  94F8C600          LDRB.W  R0, [R4,#(byte_2000110A - 0x20001044)]  ; XREF OUT: 0x2000110A:byte_2000110A
  08058C16  90B1              CBZ     R0, loc_8058C3E  ; XREF OUT: 0x08058C3E:loc_8058C3E
  08058C18  5820              MOVS    R0, #0x58 ; 'X'
  08058C1A  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08058C1E  6620              MOVS    R0, #0x66 ; 'f'
  08058C20  8DF80500          STRB.W  R0, [SP,#0x20+var_1B]
  08058C24  3E20              MOVS    R0, #0x3E ; '>'
  08058C26  8DF80600          STRB.W  R0, [SP,#0x20+var_1A]
  08058C2A  0720              MOVS    R0, #7
  08058C2C  8DF80700          STRB.W  R0, [SP,#0x20+var_19]
  08058C30  0023              MOVS    R3, #0
  08058C32  94F8C720          LDRB.W  R2, [R4,#(byte_2000110B - 0x20001044)]  ; XREF OUT: 0x2000110B:byte_2000110B
  08058C36  0021              MOVS    R1, #0
  08058C38  01A8              ADD     R0, SP, #0x20+var_1C
  08058C3A  E1F7DCFD          BL      sub_803A7F6  ; XREF OUT: 0x0803A7F6:sub_803A7F6
loc_8058C3E:
  ; XREF IN: 0x08058C16(Code_Near_Jump)
  08058C3E  7420              MOVS    R0, #0x74 ; 't'
  08058C40  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08058C44  6520              MOVS    R0, #0x65 ; 'e'
  08058C46  8DF80500          STRB.W  R0, [SP,#0x20+var_1B]
  08058C4A  5020              MOVS    R0, #0x50 ; 'P'
  08058C4C  8DF80600          STRB.W  R0, [SP,#0x20+var_1A]
  08058C50  0020              MOVS    R0, #0
  08058C52  8DF80700          STRB.W  R0, [SP,#0x20+var_19]
  08058C56  0220              MOVS    R0, #2
  08058C58  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  08058C5C  04F2C804          ADDW    R4, R4, #0xC8
  08058C60  0A21              MOVS    R1, #0xA
  08058C62  2046              MOV     R0, R4
  08058C64  D7F760F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058C68  8DF81000          STRB.W  R0, [SP,#0x20+var_10]
  08058C6C  0394              STR     R4, [SP,#0x20+var_14]
  08058C6E  0220              MOVS    R0, #2
  08058C70  8DF81100          STRB.W  R0, [SP,#0x20+var_F]
  08058C74  0020              MOVS    R0, #0
  08058C76  8DF81200          STRB.W  R0, [SP,#0x20+var_E]
  08058C7A  0022              MOVS    R2, #0
  08058C7C  02A9              ADD     R1, SP, #0x20+var_18
  08058C7E  01A8              ADD     R0, SP, #0x20+var_1C
  08058C80  21E1              B       loc_8058EC6  ; XREF OUT: 0x08058EC6:loc_8058EC6
loc_8058C84:
  ; XREF IN: 0x080589CA(Data_Offset)
  08058C84  5353              STRH    R3, [R2,R5]
  08058C86  4200              LSLS    R2, R0, #1
loc_8058C88:
  ; XREF IN: 0x080589D8(Data_Offset)
  08058C88  4357              LDRSB   R3, [R0,R5]
  08058C8A  0000              MOVS    R0, R0
loc_8058C8C:
  ; XREF IN: 0x080589E6(Data_Offset)
  08058C8C  414D              LDR     R5, =0xF88D20AD  ; XREF OUT: 0x08058D94:dword_8058D94
  08058C8E  0000              MOVS    R0, R0
loc_8058C90:
  ; XREF IN: 0x080589EC(Data_Offset)
  08058C90  464D              LDR     R5, =0xF88D2002  ; XREF OUT: 0x08058DAC:dword_8058DAC
  08058C92  0000              MOVS    R0, R0
loc_8058C94:
  ; XREF IN: 0x080589F0(Data_Offset)
  08058C94  5746              MOV     R7, R10
  08058C96  4D00              LSLS    R5, R1, #1
loc_8058C98:
  ; XREF IN: 0x080589FC(Data_Offset)
  08058C98  4456              LDRSB   R4, [R0,R1]
  08058C9A  0000              MOVS    R0, R0
loc_8058C9C:
  ; XREF IN: 0x08058A72(Data_Offset)
  08058C9C  2D31              ADDS    R1, #0x2D ; '-'
  08058C9E  0000              MOVS    R0, R0
loc_8058CA0:
  ; XREF IN: 0x08058A78(Data_Offset)
  08058CA0  2D32              ADDS    R2, #0x2D ; '-'
  08058CA2  0000              MOVS    R0, R0
loc_8058CA4:
  ; XREF IN: 0x08058A7E(Data_Offset)
  08058CA4  2D33              ADDS    R3, #0x2D ; '-'
  08058CA6  0000              MOVS    R0, R0
off_8058CA8:
  ; XREF IN: 0x08058140(Data_Read)
  08058CA8  CCBD0408          DCD unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC
loc_8058CAC:
  ; XREF IN: 0x08040894(Data_Offset)
  08058CAC  30B5              PUSH    {R4,R5,LR}
  08058CAE  85B0              SUB     SP, SP, #0x14
  08058CB0  0020              MOVS    R0, #0
  08058CB2  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08058CB6  5820              MOVS    R0, #0x58 ; 'X'
  08058CB8  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08058CBC  C820              MOVS    R0, #0xC8
  08058CBE  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08058CC2  0820              MOVS    R0, #8
  08058CC4  8DF80300          STRB.W  R0, [SP,#0x40+var_3D]
  08058CC8  0220              MOVS    R0, #2
  08058CCA  8DF80400          STRB.W  R0, [SP,#0x40+var_3C]
  08058CCE  DFF8F845          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080592C8:off_80592C8, 0x20001044:unk_20001044
  08058CD2  04F29E05          ADDW    R5, R4, #0x9E
  08058CD6  1421              MOVS    R1, #0x14
  08058CD8  2846              MOV     R0, R5
  08058CDA  D7F725F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058CDE  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08058CE2  0295              STR     R5, [SP,#0x40+var_38]
  08058CE4  0020              MOVS    R0, #0
  08058CE6  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08058CEA  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08058CEE  0023              MOVS    R3, #0
  08058CF0  0122              MOVS    R2, #1
  08058CF2  01A9              ADD     R1, SP, #0x40+var_3C
  08058CF4  00A8              ADD     R0, SP, #0x40+var_40
  08058CF6  E1F7F4FD          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  08058CFA  2020              MOVS    R0, #0x20 ; ' '
  08058CFC  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08058D00  5A20              MOVS    R0, #0x5A ; 'Z'
  08058D02  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08058D06  5C20              MOVS    R0, #0x5C ; '\'
  08058D08  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08058D0C  0020              MOVS    R0, #0
  08058D0E  8DF80300          STRB.W  R0, [SP,#0x40+var_3D]
  08058D12  0220              MOVS    R0, #2
  08058D14  8DF80400          STRB.W  R0, [SP,#0x40+var_3C]
  08058D18  04F2B205          ADDW    R5, R4, #0xB2
  08058D1C  1221              MOVS    R1, #0x12
  08058D1E  2846              MOV     R0, R5
  08058D20  D7F702F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058D24  0146              MOV     R1, R0
  08058D26  8DF80C10          STRB.W  R1, [SP,#0x40+var_34]
  08058D2A  0295              STR     R5, [SP,#0x40+var_38]
  08058D2C  0020              MOVS    R0, #0
  08058D2E  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08058D32  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08058D36  2846              MOV     R0, R5
  08058D38  D7F785F9          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08058D3C  0022              MOVS    R2, #0
  08058D3E  01A9              ADD     R1, SP, #0x40+var_3C
  08058D40  00A8              ADD     R0, SP, #0x40+var_40
  08058D42  E1F747FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058D46  6A20              MOVS    R0, #0x6A ; 'j'
  08058D48  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  08058D4C  5A20              MOVS    R0, #0x5A ; 'Z'
  08058D4E  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  08058D52  4120              MOVS    R0, #0x41 ; 'A'
  08058D54  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  08058D58  0020              MOVS    R0, #0
  08058D5A  8DF80300          STRB.W  R0, [SP,#0x40+var_3D]
  08058D5E  0220              MOVS    R0, #2
  08058D60  8DF80400          STRB.W  R0, [SP,#0x40+var_3C]
  08058D64  04F2C405          ADDW    R5, R4, #0xC4
  08058D68  0C21              MOVS    R1, #0xC
  08058D6A  2846              MOV     R0, R5
  08058D6C  D6F7DCFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058D70  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08058D74  0295              STR     R5, [SP,#0x40+var_38]
  08058D76  0221              MOVS    R1, #2
  08058D78  8DF80D10          STRB.W  R1, [SP,#0x40+var_33]
  08058D7C  0021              MOVS    R1, #0
  08058D7E  8DF80E10          STRB.W  R1, [SP,#0x40+var_32]
  08058D82  0146              MOV     R1, R0
  08058D84  2846              MOV     R0, R5
  08058D86  D7F75EF9          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08058D8A  0022              MOVS    R2, #0
  08058D8C  01A9              ADD     R1, SP, #0x40+var_3C
  08058D8E  00A8              ADD     R0, SP, #0x40+var_40
  08058D90  E1F720FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
dword_8058D94:
  ; XREF IN: 0x08058C8C(Data_Read)
  08058D94  AD208DF8          DCD 0xF88D20AD
dword_8058DAC:
  ; XREF IN: 0x08058C90(Data_Read)
  08058DAC  02208DF8          DCD 0xF88D2002
loc_8058EC0:
  ; XREF IN: 0x080583C4(Code_Near_Jump), 0x0805A360(Code_Near_Jump)
  08058EC0  0022              MOVS    R2, #0
  08058EC2  01A9              ADD     R1, SP, #0x40+var_3C
  08058EC4  00A8              ADD     R0, SP, #0x40+var_40
loc_8058EC6:
  ; XREF IN: 0x08058C80(Code_Near_Jump)
  08058EC6  E1F785FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058ECA  E3F720F9          BL      sub_803C10E  ; XREF OUT: 0x0803C10E:sub_803C10E
  08058ECE  05B0              ADD     SP, SP, #0x14
  08058ED0  30BD              POP     {R4,R5,PC}
