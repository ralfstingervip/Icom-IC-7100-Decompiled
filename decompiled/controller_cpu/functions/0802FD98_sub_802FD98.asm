; ============================================================================
; Function: sub_802FD98
; Address:  0x0802FD98 - 0x0802FFD2 (size=570 bytes, chunks=1)
; Callers (9):
;   <- 0x08005044 (sub_8004FE4) [Code_Near_Call]
;   <- 0x080050A2 (sub_8004FE4) [Code_Near_Jump]
;   <- 0x08005472 (sub_8005416) [Code_Near_Call]
;   <- 0x080054DE (sub_8005496) [Code_Near_Call]
;   <- 0x08005586 (sub_8005540) [Code_Near_Call]
;   <- 0x0802F316 (sub_802F2E2) [Code_Near_Call]
;   <- 0x0802FD04 (sub_802FCD8) [Code_Near_Call]
;   <- 0x0802FD92 (sub_802FD88) [Code_Near_Call]
;   <- 0x0802FFFE (sub_802FFD2) [Code_Near_Call]
; Callees (5):
;   -> 0x08030650 (sub_8030650) [Code_Near_Call]
;   -> 0x0802EBA0 (sub_802EBA0) [Code_Near_Call]
;   -> 0x080048F2 (sub_80048F2) [Code_Near_Call]
;   -> 0x080055A4 (sub_80055A4) [Code_Near_Call]
;   -> 0x08030664 (sub_8030664) [Code_Near_Call]
; ============================================================================

sub_802FD98:
  ; XREF IN: 0x08005044(Code_Near_Call), 0x08005472(Code_Near_Call), 0x080054DE(Code_Near_Call), 0x08005586(Code_Near_Call), 0x0802F316(Code_Near_Call), 0x0802FD04(Code_Near_Call), 0x0802FD92(Code_Near_Call), 0x0802FFFE(Code_Near_Call)
  0802FD98  2DE9F04F          PUSH.W  {R4-R11,LR}
  0802FD9C  87B0              SUB     SP, SP, #0x1C
  0802FD9E  0446              MOV     R4, R0
  0802FDA0  8A46              MOV     R10, R1
  0802FDA2  1646              MOV     R6, R2
  0802FDA4  1F46              MOV     R7, R3
  0802FDA6  4FF00008          MOV.W   R8, #0
  0802FDAA  0020              MOVS    R0, #0
  0802FDAC  0090              STR     R0, [SP,#0x40+var_40]
  0802FDAE  8146              MOV     R9, R0
  0802FDB0  0120              MOVS    R0, #1
  0802FDB2  0490              STR     R0, [SP,#0x40+var_30]
  0802FDB4  4046              MOV     R0, R8
  0802FDB6  0590              STR     R0, [SP,#0x40+var_2C]
  0802FDB8  1198              LDR     R0, [SP,#0x40+arg_4]
  0802FDBA  10B1              CBZ     R0, loc_802FDC2  ; XREF OUT: 0x0802FDC2:loc_802FDC2
  0802FDBC  1198              LDR     R0, [SP,#0x40+arg_4]
  0802FDBE  0021              MOVS    R1, #0
  0802FDC0  0170              STRB    R1, [R0]
loc_802FDC2:
  ; XREF IN: 0x0802FDBA(Code_Near_Jump)
  0802FDC2  DFF83808          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x080305FC:off_80305FC, 0x20001044:unk_20001044
  0802FDC6  407A              LDRB    R0, [R0,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0802FDC8  0006              LSLS    R0, R0, #0x18
  0802FDCA  5CBF              ITT PL
  0802FDCC  0120              MOVPL   R0, #1
  0802FDCE  0090              STRPL   R0, [SP,#0x40+var_40]
  0802FDD0  062C              CMP     R4, #6
  0802FDD2  00F08080          BEQ.W   loc_802FED6  ; XREF OUT: 0x0802FED6:loc_802FED6
  0802FDD6  072C              CMP     R4, #7
  0802FDD8  1CBF              ITT NE
  0802FDDA  082C              CMPNE   R4, #8
  0802FDDC  092C              CMPNE   R4, #9
  0802FDDE  08D1              BNE     loc_802FDF2  ; XREF OUT: 0x0802FDF2:loc_802FDF2
  0802FDE0  0120              MOVS    R0, #1
  0802FDE2  0590              STR     R0, [SP,#0x40+var_2C]
  0802FDE4  072C              CMP     R4, #7
  0802FDE6  04D0              BEQ     loc_802FDF2  ; XREF OUT: 0x0802FDF2:loc_802FDF2
  0802FDE8  0220              MOVS    R0, #2
  0802FDEA  0490              STR     R0, [SP,#0x40+var_30]
  0802FDEC  01E0              B       loc_802FDF2  ; XREF OUT: 0x0802FDF2:loc_802FDF2
loc_802FDEE:
  ; XREF IN: 0x0802FEC4(Code_Near_Jump), 0x0802FEC8(Code_Near_Jump), 0x0802FECC(Code_Near_Jump)
  0802FDEE  07B1              CBZ     R7, loc_802FDF2  ; XREF OUT: 0x0802FDF2:loc_802FDF2
  0802FDF0  7F1E              SUBS    R7, R7, #1
loc_802FDF2:
  ; XREF IN: 0x0802FDDE(Code_Near_Jump), 0x0802FDE6(Code_Near_Jump), 0x0802FDEC(Code_Near_Jump), 0x0802FDEE(Code_Near_Jump), 0x0802FED0(Code_Near_Jump)
  0802FDF2  F6B2              UXTB    R6, R6
  0802FDF4  002E              CMP     R6, #0
  0802FDF6  00F0E880          BEQ.W   loc_802FFCA  ; XREF OUT: 0x0802FFCA:loc_802FFCA
  0802FDFA  0025              MOVS    R5, #0
  0802FDFC  0598              LDR     R0, [SP,#0x40+var_2C]
  0802FDFE  38B1              CBZ     R0, loc_802FE10  ; XREF OUT: 0x0802FE10:loc_802FE10
  0802FE00  5046              MOV     R0, R10
  0802FE02  00F025FC          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  0802FE06  0546              MOV     R5, R0
  0802FE08  002D              CMP     R5, #0
  0802FE0A  0CBF              ITE EQ
  0802FE0C  0A24              MOVEQ   R4, #0xA
  0802FE0E  0B24              MOVNE   R4, #0xB
loc_802FE10:
  ; XREF IN: 0x0802FDFE(Code_Near_Jump)
  0802FE10  0098              LDR     R0, [SP,#0x40+var_40]
  0802FE12  00B9              CBNZ    R0, loc_802FE16  ; XREF OUT: 0x0802FE16:loc_802FE16
  0802FE14  9DB9              CBNZ    R5, loc_802FE3E  ; XREF OUT: 0x0802FE3E:loc_802FE3E
loc_802FE16:
  ; XREF IN: 0x0802FE12(Code_Near_Jump)
  0802FE16  50B1              CBZ     R0, loc_802FE2E  ; XREF OUT: 0x0802FE2E:loc_802FE2E
  0802FE18  5046              MOV     R0, R10
  0802FE1A  00F019FC          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  0802FE1E  30B1              CBZ     R0, loc_802FE2E  ; XREF OUT: 0x0802FE2E:loc_802FE2E
  0802FE20  1021              MOVS    R1, #0x10
  0802FE22  2046              MOV     R0, R4
  0802FE24  FEF7BCFE          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  0802FE28  022E              CMP     R6, #2
  0802FE2A  05D3              BCC     loc_802FE38  ; XREF OUT: 0x0802FE38:loc_802FE38
  0802FE2C  0DE0              B       loc_802FE4A  ; XREF OUT: 0x0802FE4A:loc_802FE4A
loc_802FE2E:
  ; XREF IN: 0x0802FE16(Code_Near_Jump), 0x0802FE1E(Code_Near_Jump)
  0802FE2E  9AF80010          LDRB.W  R1, [R10]
  0802FE32  2046              MOV     R0, R4
  0802FE34  FEF7B4FE          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
loc_802FE38:
  ; XREF IN: 0x0802FE2A(Code_Near_Jump)
  0802FE38  4FF0010B          MOV.W   R11, #1
  0802FE3C  07E0              B       loc_802FE4E  ; XREF OUT: 0x0802FE4E:loc_802FE4E
loc_802FE3E:
  ; XREF IN: 0x0802FE14(Code_Near_Jump)
  0802FE3E  022E              CMP     R6, #2
  0802FE40  C0F0B880          BCC.W   loc_802FFB4  ; XREF OUT: 0x0802FFB4:loc_802FFB4
  0802FE44  5046              MOV     R0, R10
  0802FE46  D4F754FD          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
loc_802FE4A:
  ; XREF IN: 0x0802FE2C(Code_Near_Jump)
  0802FE4A  4FF0020B          MOV.W   R11, #2
loc_802FE4E:
  ; XREF IN: 0x0802FE3C(Code_Near_Jump)
  0802FE4E  01AB              ADD     R3, SP, #0x40+var_3C
  0802FE50  0246              MOV     R2, R0
  0802FE52  2146              MOV     R1, R4
  0802FE54  02A8              ADD     R0, SP, #0x40+var_38
  0802FE56  D5F7A5FB          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  0802FE5A  FFB2              UXTB    R7, R7
  0802FE5C  57B9              CBNZ    R7, loc_802FE74  ; XREF OUT: 0x0802FE74:loc_802FE74
  0802FE5E  9DF80800          LDRB.W  R0, [SP,#0x40+var_38]
  0802FE62  9DF80410          LDRB.W  R1, [SP,#0x40+var_3C]
  0802FE66  0818              ADDS    R0, R1, R0
  0802FE68  0499              LDR     R1, [SP,#0x40+var_30]
  0802FE6A  01FB0088          MLA.W   R8, R1, R0, R8
  0802FE6E  1FFA88F8          UXTH.W  R8, R8
  0802FE72  11E0              B       loc_802FE98  ; XREF OUT: 0x0802FE98:loc_802FE98
loc_802FE74:
  ; XREF IN: 0x0802FE5C(Code_Near_Jump)
  0802FE74  0098              LDR     R0, [SP,#0x40+var_40]
  0802FE76  78B9              CBNZ    R0, loc_802FE98  ; XREF OUT: 0x0802FE98:loc_802FE98
  0802FE78  75B1              CBZ     R5, loc_802FE98  ; XREF OUT: 0x0802FE98:loc_802FE98
  0802FE7A  012F              CMP     R7, #1
  0802FE7C  0CD1              BNE     loc_802FE98  ; XREF OUT: 0x0802FE98:loc_802FE98
  0802FE7E  9DF80800          LDRB.W  R0, [SP,#0x40+var_38]
  0802FE82  9DF80410          LDRB.W  R1, [SP,#0x40+var_3C]
  0802FE86  0818              ADDS    R0, R1, R0
  0802FE88  0499              LDR     R1, [SP,#0x40+var_30]
  0802FE8A  4843              MULS    R0, R1
  0802FE8C  00EBD070          ADD.W   R0, R0, R0,LSR#31
  0802FE90  08EB6000          ADD.W   R0, R8, R0,ASR#1
  0802FE94  1FFA80F8          UXTH.W  R8, R0
loc_802FE98:
  ; XREF IN: 0x0802FE72(Code_Near_Jump), 0x0802FE76(Code_Near_Jump), 0x0802FE78(Code_Near_Jump), 0x0802FE7C(Code_Near_Jump)
  0802FE98  B9F1000F          CMP.W   R9, #0
  0802FE9C  0DD1              BNE     loc_802FEBA  ; XREF OUT: 0x0802FEBA:loc_802FEBA
  0802FE9E  1198              LDR     R0, [SP,#0x40+arg_4]
  0802FEA0  18B1              CBZ     R0, loc_802FEAA  ; XREF OUT: 0x0802FEAA:loc_802FEAA
  0802FEA2  9DF84000          LDRB.W  R0, [SP,#0x40+arg_0]
  0802FEA6  4045              CMP     R0, R8
  0802FEA8  02D2              BCS     loc_802FEB0  ; XREF OUT: 0x0802FEB0:loc_802FEB0
loc_802FEAA:
  ; XREF IN: 0x0802FEA0(Code_Near_Jump)
  0802FEAA  4FF00109          MOV.W   R9, #1
  0802FEAE  04E0              B       loc_802FEBA  ; XREF OUT: 0x0802FEBA:loc_802FEBA
loc_802FEB0:
  ; XREF IN: 0x0802FEA8(Code_Near_Jump)
  0802FEB0  1198              LDR     R0, [SP,#0x40+arg_4]
  0802FEB2  0078              LDRB    R0, [R0]
  0802FEB4  5844              ADD     R0, R11
  0802FEB6  1199              LDR     R1, [SP,#0x40+arg_4]
  0802FEB8  0870              STRB    R0, [R1]
loc_802FEBA:
  ; XREF IN: 0x0802FE9C(Code_Near_Jump), 0x0802FEAE(Code_Near_Jump)
  0802FEBA  DA44              ADD     R10, R11
  0802FEBC  A6EB0B06          SUB.W   R6, R6, R11
  0802FEC0  0098              LDR     R0, [SP,#0x40+var_40]
  0802FEC2  0028              CMP     R0, #0
  0802FEC4  93D1              BNE     loc_802FDEE  ; XREF OUT: 0x0802FDEE:loc_802FDEE
  0802FEC6  002D              CMP     R5, #0
  0802FEC8  91D0              BEQ     loc_802FDEE  ; XREF OUT: 0x0802FDEE:loc_802FDEE
  0802FECA  022F              CMP     R7, #2
  0802FECC  8FD3              BCC     loc_802FDEE  ; XREF OUT: 0x0802FDEE:loc_802FDEE
  0802FECE  BF1E              SUBS    R7, R7, #2
  0802FED0  8FE7              B       loc_802FDF2  ; XREF OUT: 0x0802FDF2:loc_802FDF2
loc_802FED2:
  ; XREF IN: 0x0802FFA2(Code_Near_Jump), 0x0802FFAA(Code_Near_Jump), 0x0802FFAE(Code_Near_Jump)
  0802FED2  07B1              CBZ     R7, loc_802FED6  ; XREF OUT: 0x0802FED6:loc_802FED6
  0802FED4  7F1E              SUBS    R7, R7, #1
loc_802FED6:
  ; XREF IN: 0x0802FDD2(Code_Near_Jump), 0x0802FED2(Code_Near_Jump), 0x0802FFB2(Code_Near_Jump)
  0802FED6  F6B2              UXTB    R6, R6
  0802FED8  002E              CMP     R6, #0
  0802FEDA  76D0              BEQ     loc_802FFCA  ; XREF OUT: 0x0802FFCA:loc_802FFCA
  0802FEDC  5046              MOV     R0, R10
  0802FEDE  00F0C1FB          BL      sub_8030664  ; XREF OUT: 0x08030664:sub_8030664
  0802FEE2  0546              MOV     R5, R0
  0802FEE4  012D              CMP     R5, #1
  0802FEE6  08BF              IT EQ
  0802FEE8  0B24              MOVEQ   R4, #0xB
  0802FEEA  03D0              BEQ     loc_802FEF4  ; XREF OUT: 0x0802FEF4:loc_802FEF4
  0802FEEC  022D              CMP     R5, #2
  0802FEEE  0CBF              ITE EQ
  0802FEF0  0A24              MOVEQ   R4, #0xA
  0802FEF2  0324              MOVNE   R4, #3
loc_802FEF4:
  ; XREF IN: 0x0802FEEA(Code_Near_Jump)
  0802FEF4  0098              LDR     R0, [SP,#0x40+var_40]
  0802FEF6  18B9              CBNZ    R0, loc_802FF00  ; XREF OUT: 0x0802FF00:loc_802FF00
  0802FEF8  002D              CMP     R5, #0
  0802FEFA  18BF              IT NE
  0802FEFC  022D              CMPNE   R5, #2
  0802FEFE  13D1              BNE     loc_802FF28  ; XREF OUT: 0x0802FF28:loc_802FF28
loc_802FF00:
  ; XREF IN: 0x0802FEF6(Code_Near_Jump)
  0802FF00  48B1              CBZ     R0, loc_802FF16  ; XREF OUT: 0x0802FF16:loc_802FF16
  0802FF02  012D              CMP     R5, #1
  0802FF04  07D1              BNE     loc_802FF16  ; XREF OUT: 0x0802FF16:loc_802FF16
  0802FF06  1021              MOVS    R1, #0x10
  0802FF08  2046              MOV     R0, R4
  0802FF0A  FEF749FE          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  0802FF0E  0246              MOV     R2, R0
  0802FF10  022E              CMP     R6, #2
  0802FF12  06D3              BCC     loc_802FF22  ; XREF OUT: 0x0802FF22:loc_802FF22
  0802FF14  0EE0              B       loc_802FF34  ; XREF OUT: 0x0802FF34:loc_802FF34
loc_802FF16:
  ; XREF IN: 0x0802FF00(Code_Near_Jump), 0x0802FF04(Code_Near_Jump)
  0802FF16  9AF80010          LDRB.W  R1, [R10]
  0802FF1A  2046              MOV     R0, R4
  0802FF1C  FEF740FE          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  0802FF20  0246              MOV     R2, R0
loc_802FF22:
  ; XREF IN: 0x0802FF12(Code_Near_Jump)
  0802FF22  4FF0010B          MOV.W   R11, #1
  0802FF26  07E0              B       loc_802FF38  ; XREF OUT: 0x0802FF38:loc_802FF38
loc_802FF28:
  ; XREF IN: 0x0802FEFE(Code_Near_Jump)
  0802FF28  022E              CMP     R6, #2
  0802FF2A  43D3              BCC     loc_802FFB4  ; XREF OUT: 0x0802FFB4:loc_802FFB4
  0802FF2C  5046              MOV     R0, R10
  0802FF2E  D4F7E0FC          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
  0802FF32  0246              MOV     R2, R0
loc_802FF34:
  ; XREF IN: 0x0802FF14(Code_Near_Jump)
  0802FF34  4FF0020B          MOV.W   R11, #2
loc_802FF38:
  ; XREF IN: 0x0802FF26(Code_Near_Jump)
  0802FF38  01AB              ADD     R3, SP, #0x40+var_3C
  0802FF3A  2146              MOV     R1, R4
  0802FF3C  02A8              ADD     R0, SP, #0x40+var_38
  0802FF3E  D5F731FB          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  0802FF42  FFB2              UXTB    R7, R7
  0802FF44  37B9              CBNZ    R7, loc_802FF54  ; XREF OUT: 0x0802FF54:loc_802FF54
  0802FF46  9DF80800          LDRB.W  R0, [SP,#0x40+var_38]
  0802FF4A  4044              ADD     R0, R8
  0802FF4C  9DF80410          LDRB.W  R1, [SP,#0x40+var_3C]
  0802FF50  0818              ADDS    R0, R1, R0
  0802FF52  0EE0              B       loc_802FF72  ; XREF OUT: 0x0802FF72:loc_802FF72
loc_802FF54:
  ; XREF IN: 0x0802FF44(Code_Near_Jump)
  0802FF54  0098              LDR     R0, [SP,#0x40+var_40]
  0802FF56  0028              CMP     R0, #0
  0802FF58  04BF              ITT EQ
  0802FF5A  012D              CMPEQ   R5, #1
  0802FF5C  012F              CMPEQ   R7, #1
  0802FF5E  0AD1              BNE     loc_802FF76  ; XREF OUT: 0x0802FF76:loc_802FF76
  0802FF60  9DF80800          LDRB.W  R0, [SP,#0x40+var_38]
  0802FF64  9DF80410          LDRB.W  R1, [SP,#0x40+var_3C]
  0802FF68  0818              ADDS    R0, R1, R0
  0802FF6A  00EBD070          ADD.W   R0, R0, R0,LSR#31
  0802FF6E  08EB6000          ADD.W   R0, R8, R0,ASR#1
loc_802FF72:
  ; XREF IN: 0x0802FF52(Code_Near_Jump)
  0802FF72  1FFA80F8          UXTH.W  R8, R0
loc_802FF76:
  ; XREF IN: 0x0802FF5E(Code_Near_Jump)
  0802FF76  B9F1000F          CMP.W   R9, #0
  0802FF7A  0DD1              BNE     loc_802FF98  ; XREF OUT: 0x0802FF98:loc_802FF98
  0802FF7C  1198              LDR     R0, [SP,#0x40+arg_4]
  0802FF7E  18B1              CBZ     R0, loc_802FF88  ; XREF OUT: 0x0802FF88:loc_802FF88
  0802FF80  9DF84000          LDRB.W  R0, [SP,#0x40+arg_0]
  0802FF84  4045              CMP     R0, R8
  0802FF86  02D2              BCS     loc_802FF8E  ; XREF OUT: 0x0802FF8E:loc_802FF8E
loc_802FF88:
  ; XREF IN: 0x0802FF7E(Code_Near_Jump)
  0802FF88  4FF00109          MOV.W   R9, #1
  0802FF8C  04E0              B       loc_802FF98  ; XREF OUT: 0x0802FF98:loc_802FF98
loc_802FF8E:
  ; XREF IN: 0x0802FF86(Code_Near_Jump)
  0802FF8E  1198              LDR     R0, [SP,#0x40+arg_4]
  0802FF90  0078              LDRB    R0, [R0]
  0802FF92  5844              ADD     R0, R11
  0802FF94  1199              LDR     R1, [SP,#0x40+arg_4]
  0802FF96  0870              STRB    R0, [R1]
loc_802FF98:
  ; XREF IN: 0x0802FF7A(Code_Near_Jump), 0x0802FF8C(Code_Near_Jump)
  0802FF98  DA44              ADD     R10, R11
  0802FF9A  A6EB0B06          SUB.W   R6, R6, R11
  0802FF9E  0098              LDR     R0, [SP,#0x40+var_40]
  0802FFA0  0028              CMP     R0, #0
  0802FFA2  96D1              BNE     loc_802FED2  ; XREF OUT: 0x0802FED2:loc_802FED2
  0802FFA4  002D              CMP     R5, #0
  0802FFA6  18BF              IT NE
  0802FFA8  022D              CMPNE   R5, #2
  0802FFAA  92D0              BEQ     loc_802FED2  ; XREF OUT: 0x0802FED2:loc_802FED2
  0802FFAC  022F              CMP     R7, #2
  0802FFAE  90D3              BCC     loc_802FED2  ; XREF OUT: 0x0802FED2:loc_802FED2
  0802FFB0  BF1E              SUBS    R7, R7, #2
  0802FFB2  90E7              B       loc_802FED6  ; XREF OUT: 0x0802FED6:loc_802FED6
loc_802FFB4:
  ; XREF IN: 0x0802FE40(Code_Near_Jump), 0x0802FF2A(Code_Near_Jump)
  0802FFB4  B9F1000F          CMP.W   R9, #0
  0802FFB8  04BF              ITT EQ
  0802FFBA  FFB2              UXTBEQ  R7, R7
  0802FFBC  002F              CMPEQ   R7, #0
  0802FFBE  04D1              BNE     loc_802FFCA  ; XREF OUT: 0x0802FFCA:loc_802FFCA
  0802FFC0  1198              LDR     R0, [SP,#0x40+arg_4]
  0802FFC2  0078              LDRB    R0, [R0]
  0802FFC4  3018              ADDS    R0, R6, R0
  0802FFC6  1199              LDR     R1, [SP,#0x40+arg_4]
  0802FFC8  0870              STRB    R0, [R1]
loc_802FFCA:
  ; XREF IN: 0x0802FDF6(Code_Near_Jump), 0x0802FEDA(Code_Near_Jump), 0x0802FFBE(Code_Near_Jump)
  0802FFCA  4046              MOV     R0, R8
loc_802FFCC:
  ; XREF IN: 0x080050A2(Code_Near_Jump)
  0802FFCC  07B0              ADD     SP, SP, #0x1C
  0802FFCE  BDE8F08F          POP.W   {R4-R11,PC}
