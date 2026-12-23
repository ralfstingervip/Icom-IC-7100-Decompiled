; ============================================================================
; Function: sub_805FAA0
; Address:  0x0805FAA0 - 0x0805FE52 (size=946 bytes, chunks=1)
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802E7BC (sub_802E7BC) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A6F0 (sub_803A6F0) [Code_Near_Call]
; ============================================================================

sub_805FAA0:
  ; XREF IN: 0x0804095C(Data_Offset)
  0805FAA0  30B5              PUSH    {R4,R5,LR}
  0805FAA2  8DB0              SUB     SP, SP, #0x34
  0805FAA4  06AA              ADD     R2, SP, #0x40+var_28
  0805FAA6  0021              MOVS    R1, #0
  0805FAA8  0020              MOVS    R0, #0
  0805FAAA  E0F7FCFC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805FAAE  0620              MOVS    R0, #6
  0805FAB0  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FAB4  0820              MOVS    R0, #8
  0805FAB6  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FABA  BE20              MOVS    R0, #0xBE
  0805FABC  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FAC0  7520              MOVS    R0, #0x75 ; 'u'
  0805FAC2  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0805FAC6  0122              MOVS    R2, #1
  0805FAC8  0221              MOVS    R1, #2
  0805FACA  02A8              ADD     R0, SP, #0x40+var_38
  0805FACC  DBF7C6F8          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  0805FAD0  7220              MOVS    R0, #0x72 ; 'r'
  0805FAD2  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FAD6  1020              MOVS    R0, #0x10
  0805FAD8  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FADC  3C20              MOVS    R0, #0x3C ; '<'
  0805FADE  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FAE2  0C20              MOVS    R0, #0xC
  0805FAE4  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0805FAE8  0720              MOVS    R0, #7
  0805FAEA  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0805FAEE  0220              MOVS    R0, #2
  0805FAF0  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0805FAF4  0020              MOVS    R0, #0
  0805FAF6  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0805FAFA  D64C              LDR     R4, =unk_20001044  ; XREF OUT: 0x0805FE54:off_805FE54, 0x20001044:unk_20001044
  0805FAFC  04F22135          ADDW    R5, R4, #0x321
  0805FB00  0A21              MOVS    R1, #0xA
  0805FB02  2846              MOV     R0, R5
  0805FB04  D0F710F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805FB08  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FB0C  0495              STR     R5, [SP,#0x40+var_30]
  0805FB0E  0022              MOVS    R2, #0
  0805FB10  03A9              ADD     R1, SP, #0x40+var_34
  0805FB12  02A8              ADD     R0, SP, #0x40+var_38
  0805FB14  DAF75EFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FB18  6C20              MOVS    R0, #0x6C ; 'l'
  0805FB1A  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FB1E  2220              MOVS    R0, #0x22 ; '"'
  0805FB20  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FB24  4220              MOVS    R0, #0x42 ; 'B'
  0805FB26  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FB2A  0220              MOVS    R0, #2
  0805FB2C  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0805FB30  0720              MOVS    R0, #7
  0805FB32  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0805FB36  0020              MOVS    R0, #0
  0805FB38  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0805FB3C  04F22B35          ADDW    R5, R4, #0x32B
  0805FB40  0B21              MOVS    R1, #0xB
  0805FB42  2846              MOV     R0, R5
  0805FB44  D0F7F0F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805FB48  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FB4C  0495              STR     R5, [SP,#0x40+var_30]
  0805FB4E  0022              MOVS    R2, #0
  0805FB50  03A9              ADD     R1, SP, #0x40+var_34
  0805FB52  02A8              ADD     R0, SP, #0x40+var_38
  0805FB54  DAF73EFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FB58  6620              MOVS    R0, #0x66 ; 'f'
  0805FB5A  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FB5E  3420              MOVS    R0, #0x34 ; '4'
  0805FB60  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FB64  1E20              MOVS    R0, #0x1E
  0805FB66  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FB6A  0220              MOVS    R0, #2
  0805FB6C  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0805FB70  0720              MOVS    R0, #7
  0805FB72  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0805FB76  0020              MOVS    R0, #0
  0805FB78  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0805FB7C  9DF81800          LDRB.W  R0, [SP,#0x40+var_28]
  0805FB80  0128              CMP     R0, #1
  0805FB82  02BF              ITTT EQ
  0805FB84  0520              MOVEQ   R0, #5
  0805FB86  8DF81400          STRBEQ.W R0, [SP,#0x40+var_2C]
  0805FB8A  B348              LDREQ   R0, =0x8062530  ; XREF OUT: 0x0805FE58:dword_805FE58
  0805FB8C  03D0              BEQ     loc_805FB96  ; XREF OUT: 0x0805FB96:loc_805FB96
  0805FB8E  0420              MOVS    R0, #4
  0805FB90  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FB94  B148              LDR     R0, =0x8062538  ; XREF OUT: 0x0805FE5C:dword_805FE5C
loc_805FB96:
  ; XREF IN: 0x0805FB8C(Code_Near_Jump)
  0805FB96  0490              STR     R0, [SP,#0x40+var_30]
  0805FB98  0022              MOVS    R2, #0
  0805FB9A  03A9              ADD     R1, SP, #0x40+var_34
  0805FB9C  02A8              ADD     R0, SP, #0x40+var_38
  0805FB9E  DAF719FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FBA2  8820              MOVS    R0, #0x88
  0805FBA4  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FBA8  3420              MOVS    R0, #0x34 ; '4'
  0805FBAA  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FBAE  3020              MOVS    R0, #0x30 ; '0'
  0805FBB0  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FBB4  0020              MOVS    R0, #0
  0805FBB6  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0805FBBA  0720              MOVS    R0, #7
  0805FBBC  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0805FBC0  0020              MOVS    R0, #0
  0805FBC2  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0805FBC6  04F23635          ADDW    R5, R4, #0x336
  0805FBCA  0821              MOVS    R1, #8
  0805FBCC  2846              MOV     R0, R5
  0805FBCE  D0F7ABF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805FBD2  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FBD6  0495              STR     R5, [SP,#0x40+var_30]
  0805FBD8  0022              MOVS    R2, #0
  0805FBDA  03A9              ADD     R1, SP, #0x40+var_34
  0805FBDC  02A8              ADD     R0, SP, #0x40+var_38
  0805FBDE  DAF7F9FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FBE2  6620              MOVS    R0, #0x66 ; 'f'
  0805FBE4  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FBE8  4620              MOVS    R0, #0x46 ; 'F'
  0805FBEA  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FBEE  1E20              MOVS    R0, #0x1E
  0805FBF0  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FBF4  0220              MOVS    R0, #2
  0805FBF6  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0805FBFA  0720              MOVS    R0, #7
  0805FBFC  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0805FC00  0020              MOVS    R0, #0
  0805FC02  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0805FC06  9DF81800          LDRB.W  R0, [SP,#0x40+var_28]
  0805FC0A  0128              CMP     R0, #1
  0805FC0C  02BF              ITTT EQ
  0805FC0E  0520              MOVEQ   R0, #5
  0805FC10  8DF81400          STRBEQ.W R0, [SP,#0x40+var_2C]
  0805FC14  9248              LDREQ   R0, =0x8062540  ; XREF OUT: 0x0805FE60:dword_805FE60
  0805FC16  03D0              BEQ     loc_805FC20  ; XREF OUT: 0x0805FC20:loc_805FC20
  0805FC18  0420              MOVS    R0, #4
  0805FC1A  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FC1E  9148              LDR     R0, =0x8062548  ; XREF OUT: 0x0805FE64:dword_805FE64
loc_805FC20:
  ; XREF IN: 0x0805FC16(Code_Near_Jump)
  0805FC20  0490              STR     R0, [SP,#0x40+var_30]
  0805FC22  0022              MOVS    R2, #0
  0805FC24  03A9              ADD     R1, SP, #0x40+var_34
  0805FC26  02A8              ADD     R0, SP, #0x40+var_38
  0805FC28  DAF7D4FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FC2C  8820              MOVS    R0, #0x88
  0805FC2E  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FC32  4620              MOVS    R0, #0x46 ; 'F'
  0805FC34  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FC38  2A20              MOVS    R0, #0x2A ; '*'
  0805FC3A  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FC3E  0020              MOVS    R0, #0
  0805FC40  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0805FC44  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0805FC48  0720              MOVS    R0, #7
  0805FC4A  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0805FC4E  04F23E35          ADDW    R5, R4, #0x33E
  0805FC52  0721              MOVS    R1, #7
  0805FC54  2846              MOV     R0, R5
  0805FC56  D0F767F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805FC5A  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FC5E  0495              STR     R5, [SP,#0x40+var_30]
  0805FC60  0022              MOVS    R2, #0
  0805FC62  03A9              ADD     R1, SP, #0x40+var_34
  0805FC64  02A8              ADD     R0, SP, #0x40+var_38
  0805FC66  DAF7B5FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FC6A  6C20              MOVS    R0, #0x6C ; 'l'
  0805FC6C  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FC70  5820              MOVS    R0, #0x58 ; 'X'
  0805FC72  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FC76  3C20              MOVS    R0, #0x3C ; '<'
  0805FC78  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FC7C  0020              MOVS    R0, #0
  0805FC7E  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0805FC82  0720              MOVS    R0, #7
  0805FC84  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0805FC88  0020              MOVS    R0, #0
  0805FC8A  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0805FC8E  04F24535          ADDW    R5, R4, #0x345
  0805FC92  0A21              MOVS    R1, #0xA
  0805FC94  2846              MOV     R0, R5
  0805FC96  D0F747F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805FC9A  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FC9E  0495              STR     R5, [SP,#0x40+var_30]
  0805FCA0  0022              MOVS    R2, #0
  0805FCA2  03A9              ADD     R1, SP, #0x40+var_34
  0805FCA4  02A8              ADD     R0, SP, #0x40+var_38
  0805FCA6  DAF795FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FCAA  94F81F03          LDRB.W  R0, [R4,#(byte_20001363 - 0x20001044)]  ; XREF OUT: 0x20001363:byte_20001363
  0805FCAE  0106              LSLS    R1, R0, #0x18
  0805FCB0  39D5              BPL     loc_805FD26  ; XREF OUT: 0x0805FD26:loc_805FD26
  0805FCB2  4106              LSLS    R1, R0, #0x19
  0805FCB4  26D5              BPL     loc_805FD04  ; XREF OUT: 0x0805FD04:loc_805FD04
  0805FCB6  C0F30111          UBFX.W  R1, R0, #4, #2
  0805FCBA  19B3              CBZ     R1, loc_805FD04  ; XREF OUT: 0x0805FD04:loc_805FD04
  0805FCBC  0129              CMP     R1, #1
  0805FCBE  0FD1              BNE     loc_805FCE0  ; XREF OUT: 0x0805FCE0:loc_805FCE0
  0805FCC0  04F21F31          ADDW    R1, R4, #0x31F
  0805FCC4  4978              LDRB    R1, [R1,#(byte_20001364 - 0x20001363)]  ; XREF OUT: 0x20001364:byte_20001364
  0805FCC6  0022              MOVS    R2, #0
  0805FCC8  0192              STR     R2, [SP,#0x40+var_3C]
  0805FCCA  C0F38010          UBFX.W  R0, R0, #6, #1
  0805FCCE  0090              STR     R0, [SP,#0x40+var_40]
  0805FCD0  01F00F00          AND.W   R0, R1, #0xF
  0805FCD4  431C              ADDS    R3, R0, #1
  0805FCD6  DBB2              UXTB    R3, R3
  0805FCD8  0809              LSRS    R0, R1, #4
  0805FCDA  421C              ADDS    R2, R0, #1
  0805FCDC  D2B2              UXTB    R2, R2
  0805FCDE  1EE0              B       loc_805FD1E  ; XREF OUT: 0x0805FD1E:loc_805FD1E
loc_805FCE0:
  ; XREF IN: 0x0805FCBE(Code_Near_Jump)
  0805FCE0  0229              CMP     R1, #2
  0805FCE2  20D1              BNE     loc_805FD26  ; XREF OUT: 0x0805FD26:loc_805FD26
  0805FCE4  04F21F31          ADDW    R1, R4, #0x31F
  0805FCE8  4978              LDRB    R1, [R1,#(byte_20001364 - 0x20001363)]  ; XREF OUT: 0x20001364:byte_20001364
  0805FCEA  0122              MOVS    R2, #1
  0805FCEC  0192              STR     R2, [SP,#0x40+var_3C]
  0805FCEE  C0F38010          UBFX.W  R0, R0, #6, #1
  0805FCF2  0090              STR     R0, [SP,#0x40+var_40]
  0805FCF4  01F00F00          AND.W   R0, R1, #0xF
  0805FCF8  431C              ADDS    R3, R0, #1
  0805FCFA  DBB2              UXTB    R3, R3
  0805FCFC  0809              LSRS    R0, R1, #4
  0805FCFE  421C              ADDS    R2, R0, #1
  0805FD00  D2B2              UXTB    R2, R2
  0805FD02  0CE0              B       loc_805FD1E  ; XREF OUT: 0x0805FD1E:loc_805FD1E
loc_805FD04:
  ; XREF IN: 0x0805FCB4(Code_Near_Jump), 0x0805FCBA(Code_Near_Jump)
  0805FD04  0021              MOVS    R1, #0
  0805FD06  0191              STR     R1, [SP,#0x40+var_3C]
  0805FD08  C0F38010          UBFX.W  R0, R0, #6, #1
  0805FD0C  0090              STR     R0, [SP,#0x40+var_40]
  0805FD0E  04F21F30          ADDW    R0, R4, #0x31F
  0805FD12  4078              LDRB    R0, [R0,#(byte_20001364 - 0x20001363)]  ; XREF OUT: 0x20001364:byte_20001364
  0805FD14  00F00F00          AND.W   R0, R0, #0xF
  0805FD18  431C              ADDS    R3, R0, #1
  0805FD1A  DBB2              UXTB    R3, R3
  0805FD1C  0022              MOVS    R2, #0
loc_805FD1E:
  ; XREF IN: 0x0805FCDE(Code_Near_Jump), 0x0805FD02(Code_Near_Jump)
  0805FD1E  1621              MOVS    R1, #0x16
  0805FD20  1620              MOVS    R0, #0x16
  0805FD22  CEF74BFD          BL      sub_802E7BC  ; XREF OUT: 0x0802E7BC:sub_802E7BC
loc_805FD26:
  ; XREF IN: 0x0805FCB0(Code_Near_Jump), 0x0805FCE2(Code_Near_Jump)
  0805FD26  0B20              MOVS    R0, #0xB
  0805FD28  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FD2C  6C20              MOVS    R0, #0x6C ; 'l'
  0805FD2E  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0805FD32  B220              MOVS    R0, #0xB2
  0805FD34  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FD38  0C20              MOVS    R0, #0xC
  0805FD3A  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0805FD3E  0020              MOVS    R0, #0
  0805FD40  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0805FD44  03A8              ADD     R0, SP, #0x40+var_34
  0805FD46  0021              MOVS    R1, #0
  0805FD48  0022              MOVS    R2, #0
  0805FD4A  0B46              MOV     R3, R1
  0805FD4C  0EC0              STM     R0!, {R1-R3}
  0805FD4E  07A8              ADD     R0, SP, #0x40+var_24
  0805FD50  0EC0              STM     R0!, {R1-R3}
  0805FD52  0EC0              STM     R0!, {R1-R3}
  0805FD54  0AA9              ADD     R1, SP, #0x40+var_18
  0805FD56  1046              MOV     R0, R2
  0805FD58  E0F7A5FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805FD5C  0720              MOVS    R0, #7
  0805FD5E  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0805FD62  0020              MOVS    R0, #0
  0805FD64  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0805FD68  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0805FD6C  94F84F03          LDRB.W  R0, [R4,#(byte_20001393 - 0x20001044)]  ; XREF OUT: 0x20001393:byte_20001393
  0805FD70  4009              LSRS    R0, R0, #5
  0805FD72  0228              CMP     R0, #2
  0805FD74  02D0              BEQ     loc_805FD7C  ; XREF OUT: 0x0805FD7C:loc_805FD7C
  0805FD76  0328              CMP     R0, #3
  0805FD78  17D0              BEQ     loc_805FDAA  ; XREF OUT: 0x0805FDAA:loc_805FDAA
  0805FD7A  31E0              B       loc_805FDE0  ; XREF OUT: 0x0805FDE0:loc_805FDE0
loc_805FD7C:
  ; XREF IN: 0x0805FD74(Code_Near_Jump)
  0805FD7C  0420              MOVS    R0, #4
  0805FD7E  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FD82  3948              LDR     R0, =0x8062550  ; XREF OUT: 0x0805FE68:dword_805FE68
  0805FD84  0490              STR     R0, [SP,#0x40+var_30]
  0805FD86  0320              MOVS    R0, #3
  0805FD88  8DF81C00          STRB.W  R0, [SP,#0x40+var_24]
  0805FD8C  94F87203          LDRB.W  R0, [R4,#(byte_200013B6 - 0x20001044)]  ; XREF OUT: 0x200013B6:byte_200013B6
  0805FD90  8DF82400          STRB.W  R0, [SP,#0x40+var_1C]
  0805FD94  04F26530          ADDW    R0, R4, #0x365
  0805FD98  0890              STR     R0, [SP,#0x40+var_20]
  0805FD9A  04F24F30          ADDW    R0, R4, #0x34F
  0805FD9E  407D              LDRB    R0, [R0,#(byte_200013A8 - 0x20001393)]  ; XREF OUT: 0x200013A8:byte_200013A8
  0805FDA0  8DF83000          STRB.W  R0, [SP,#0x40+var_10]
  0805FDA4  04F25030          ADDW    R0, R4, #0x350
  0805FDA8  19E0              B       loc_805FDDE  ; XREF OUT: 0x0805FDDE:loc_805FDDE
loc_805FDAA:
  ; XREF IN: 0x0805FD78(Code_Near_Jump)
  0805FDAA  0420              MOVS    R0, #4
  0805FDAC  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0805FDB0  2E48              LDR     R0, =0x8062558  ; XREF OUT: 0x0805FE6C:dword_805FE6C
  0805FDB2  0490              STR     R0, [SP,#0x40+var_30]
  0805FDB4  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0805FDB6  0006              LSLS    R0, R0, #0x18
  0805FDB8  54BF              ITE PL
  0805FDBA  0320              MOVPL   R0, #3
  0805FDBC  0620              MOVMI   R0, #6
  0805FDBE  8DF81C00          STRB.W  R0, [SP,#0x40+var_24]
  0805FDC2  04F24F30          ADDW    R0, R4, #0x34F
  0805FDC6  407D              LDRB    R0, [R0,#(byte_200013A8 - 0x20001393)]  ; XREF OUT: 0x200013A8:byte_200013A8
  0805FDC8  8DF82400          STRB.W  R0, [SP,#0x40+var_1C]
  0805FDCC  04F25030          ADDW    R0, R4, #0x350
  0805FDD0  0890              STR     R0, [SP,#0x40+var_20]
  0805FDD2  0320              MOVS    R0, #3
  0805FDD4  8DF82800          STRB.W  R0, [SP,#0x40+var_18]
  0805FDD8  0020              MOVS    R0, #0
  0805FDDA  8DF83000          STRB.W  R0, [SP,#0x40+var_10]
loc_805FDDE:
  ; XREF IN: 0x0805FDA8(Code_Near_Jump)
  0805FDDE  0B90              STR     R0, [SP,#0x40+var_14]
loc_805FDE0:
  ; XREF IN: 0x0805FD7A(Code_Near_Jump)
  0805FDE0  0498              LDR     R0, [SP,#0x40+var_30]
  0805FDE2  0028              CMP     R0, #0
  0805FDE4  1CBF              ITT NE
  0805FDE6  0898              LDRNE   R0, [SP,#0x40+var_20]
  0805FDE8  0028              CMPNE   R0, #0
  0805FDEA  30D0              BEQ     loc_805FE4E  ; XREF OUT: 0x0805FE4E:loc_805FE4E
  0805FDEC  0022              MOVS    R2, #0
  0805FDEE  03A9              ADD     R1, SP, #0x40+var_34
  0805FDF0  02A8              ADD     R0, SP, #0x40+var_38
  0805FDF2  DAF7EFFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805FDF6  0020              MOVS    R0, #0
  0805FDF8  0090              STR     R0, [SP,#0x40+var_40]
  0805FDFA  0023              MOVS    R3, #0
  0805FDFC  9DF81420          LDRB.W  R2, [SP,#0x40+var_2C]
  0805FE00  0499              LDR     R1, [SP,#0x40+var_30]
  0805FE02  9DF80C00          LDRB.W  R0, [SP,#0x40+var_34]
  0805FE06  CFF7BFFF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0805FE0A  0D30              ADDS    R0, #0xD
  0805FE0C  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0805FE10  0020              MOVS    R0, #0
  0805FE12  0090              STR     R0, [SP,#0x40+var_40]
  0805FE14  0346              MOV     R3, R0
  0805FE16  9DF81420          LDRB.W  R2, [SP,#0x40+var_2C]
  0805FE1A  0499              LDR     R1, [SP,#0x40+var_30]
  0805FE1C  9DF80C00          LDRB.W  R0, [SP,#0x40+var_34]
  0805FE20  CFF7B2FF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0805FE24  C0F1B000          RSB.W   R0, R0, #0xB0
  0805FE28  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0805FE2C  94F84F03          LDRB.W  R0, [R4,#(byte_20001393 - 0x20001044)]  ; XREF OUT: 0x20001393:byte_20001393
  0805FE30  0009              LSRS    R0, R0, #4
  0805FE32  00F00100          AND.W   R0, R0, #1
  0805FE36  80F00100          EOR.W   R0, R0, #1
  0805FE3A  0190              STR     R0, [SP,#0x40+var_3C]
  0805FE3C  94F87303          LDRB.W  R0, [R4,#(byte_200013B7 - 0x20001044)]  ; XREF OUT: 0x200013B7:byte_200013B7
  0805FE40  0090              STR     R0, [SP,#0x40+var_40]
  0805FE42  0023              MOVS    R3, #0
  0805FE44  0AAA              ADD     R2, SP, #0x40+var_18
  0805FE46  07A9              ADD     R1, SP, #0x40+var_24
  0805FE48  02A8              ADD     R0, SP, #0x40+var_38
  0805FE4A  DAF751FC          BL      sub_803A6F0  ; XREF OUT: 0x0803A6F0:sub_803A6F0
loc_805FE4E:
  ; XREF IN: 0x0805FDEA(Code_Near_Jump)
  0805FE4E  0DB0              ADD     SP, SP, #0x34 ; '4'
  0805FE50  30BD              POP     {R4,R5,PC}
