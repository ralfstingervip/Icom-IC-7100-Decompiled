; ============================================================================
; Function: sub_8004BA0
; Address:  0x08004BA0 - 0x08004D84 (size=484 bytes, chunks=1)
; Callers (29):
;   <- 0x080043EE (sub_8004258) [Code_Near_Jump]
;   <- 0x08004F68 (sub_8004D84) [Code_Near_Jump]
;   <- 0x0802E9C6 (sub_802E7BC) [Code_Near_Jump]
;   <- 0x0802EE36 (sub_802ED60) [Code_Near_Call]
;   <- 0x0802F1AC (sub_802F180) [Code_Near_Call]
;   <- 0x0802F1D0 (sub_802F180) [Code_Near_Call]
;   <- 0x0802F1F6 (sub_802F180) [Code_Near_Call]
;   <- 0x0802F21C (sub_802F180) [Code_Near_Call]
;   <- 0x0802F242 (sub_802F180) [Code_Near_Call]
;   <- 0x0802F268 (sub_802F180) [Code_Near_Call]
;   <- 0x0802F2A0 (sub_802F270) [Code_Near_Call]
;   <- 0x0802F34A (sub_802F2E2) [Code_Near_Call]
;   <- 0x0802F476 (sub_802F358) [Code_Near_Call]
;   <- 0x0802FCD0 (sub_802FC9C) [Code_Near_Call]
;   <- 0x0802FD22 (sub_802FCD8) [Code_Near_Call]
;   <- 0x0803001E (sub_802FFD2) [Code_Near_Call]
;   <- 0x08031BD4 (sub_8031BA6) [Code_Near_Call]
;   <- 0x08031D98 (sub_8031CEE) [Code_Near_Call]
;   <- 0x08036C04 (sub_8036142) [Code_Near_Call]
;   <- 0x08036F44 (sub_8036142) [Code_Near_Call]
;   <- 0x080371E8 (sub_8036142) [Code_Near_Call]
;   <- 0x08037234 (sub_8036142) [Code_Near_Call]
;   <- 0x080372C6 (sub_8036142) [Code_Near_Call]
;   <- 0x08037312 (sub_8036142) [Code_Near_Call]
;   <- 0x0803A3DA (sub_803A2E0) [Code_Near_Call]
;   <- 0x0803A656 (sub_803A5D4) [Code_Near_Call]
;   <- 0x0803A7D4 (sub_803A76A) [Code_Near_Call]
;   <- 0x0803C9A0 (sub_803C850) [Code_Near_Call]
;   <- 0x08043466 (sub_80432BE) [Code_Near_Call]
; Callees (7):
;   -> 0x080048B4 (sub_80048B4) [Code_Near_Call]
;   -> 0x08030650 (sub_8030650) [Code_Near_Call]
;   -> 0x0802EBA0 (sub_802EBA0) [Code_Near_Call]
;   -> 0x080055A4 (sub_80055A4) [Code_Near_Call]
;   -> 0x080048F2 (sub_80048F2) [Code_Near_Call]
;   -> 0x080045D4 (sub_80045D4) [Code_Near_Call]
;   -> 0x08030664 (sub_8030664) [Code_Near_Call]
; ============================================================================

sub_8004BA0:
  ; XREF IN: 0x0802EE36(Code_Near_Call), 0x0802F1AC(Code_Near_Call), 0x0802F1D0(Code_Near_Call), 0x0802F1F6(Code_Near_Call), 0x0802F21C(Code_Near_Call), 0x0802F242(Code_Near_Call), 0x0802F268(Code_Near_Call), 0x0802F2A0(Code_Near_Call), ... (+18)
  08004BA0  2DE9F04F          PUSH.W  {R4-R11,LR}
  08004BA4  89B0              SUB     SP, SP, #0x24
  08004BA6  0446              MOV     R4, R0
  08004BA8  0D46              MOV     R5, R1
  08004BAA  1646              MOV     R6, R2
  08004BAC  1F46              MOV     R7, R3
  08004BAE  0020              MOVS    R0, #0
  08004BB0  8DF81000          STRB.W  R0, [SP,#0x48+var_38]
  08004BB4  0890              STR     R0, [SP,#0x48+var_28]
  08004BB6  8046              MOV     R8, R0
  08004BB8  0120              MOVS    R0, #1
  08004BBA  0790              STR     R0, [SP,#0x48+var_2C]
  08004BBC  DFF8D809          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08005598:off_8005598, 0x20001044:unk_20001044
  08004BC0  407A              LDRB    R0, [R0,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  08004BC2  0006              LSLS    R0, R0, #0x18
  08004BC4  07D4              BMI     loc_8004BD6  ; XREF OUT: 0x08004BD6:loc_8004BD6
  08004BC6  DFF8D499          LDR.W   R9, =unk_20001D90  ; XREF OUT: 0x0800559C:off_800559C, 0x20001D90:unk_20001D90
  08004BCA  4946              MOV     R1, R9
  08004BCC  2846              MOV     R0, R5
  08004BCE  FFF771FE          BL      sub_80048B4  ; XREF OUT: 0x080048B4:sub_80048B4
  08004BD2  0646              MOV     R6, R0
  08004BD4  4D46              MOV     R5, R9
loc_8004BD6:
  ; XREF IN: 0x08004BC4(Code_Near_Jump)
  08004BD6  062C              CMP     R4, #6
  08004BD8  4FF6FF7A          MOVW    R10, #0xFFFF
  08004BDC  72D0              BEQ     loc_8004CC4  ; XREF OUT: 0x08004CC4:loc_8004CC4
  08004BDE  072C              CMP     R4, #7
  08004BE0  1CBF              ITT NE
  08004BE2  082C              CMPNE   R4, #8
  08004BE4  092C              CMPNE   R4, #9
  08004BE6  0ED1              BNE     loc_8004C06  ; XREF OUT: 0x08004C06:loc_8004C06
  08004BE8  0120              MOVS    R0, #1
  08004BEA  0890              STR     R0, [SP,#0x48+var_28]
  08004BEC  082C              CMP     R4, #8
  08004BEE  08BF              IT EQ
  08004BF0  8046              MOVEQ   R8, R0
  08004BF2  03D0              BEQ     loc_8004BFC  ; XREF OUT: 0x08004BFC:loc_8004BFC
  08004BF4  092C              CMP     R4, #9
  08004BF6  06D1              BNE     loc_8004C06  ; XREF OUT: 0x08004C06:loc_8004C06
  08004BF8  4FF00208          MOV.W   R8, #2
loc_8004BFC:
  ; XREF IN: 0x08004BF2(Code_Near_Jump)
  08004BFC  0220              MOVS    R0, #2
  08004BFE  0790              STR     R0, [SP,#0x48+var_2C]
  08004C00  01E0              B       loc_8004C06  ; XREF OUT: 0x08004C06:loc_8004C06
loc_8004C02:
  ; XREF IN: 0x08004CB8(Code_Near_Jump)
  08004C02  AD1C              ADDS    R5, R5, #2
  08004C04  B61E              SUBS    R6, R6, #2
loc_8004C06:
  ; XREF IN: 0x08004BE6(Code_Near_Jump), 0x08004BF6(Code_Near_Jump), 0x08004C00(Code_Near_Jump), 0x08004CBE(Code_Near_Jump)
  08004C06  F6B2              UXTB    R6, R6
  08004C08  002E              CMP     R6, #0
  08004C0A  00F0B880          BEQ.W   loc_8004D7E  ; XREF OUT: 0x08004D7E:loc_8004D7E
  08004C0E  4FF00009          MOV.W   R9, #0
  08004C12  0898              LDR     R0, [SP,#0x48+var_28]
  08004C14  38B1              CBZ     R0, loc_8004C26  ; XREF OUT: 0x08004C26:loc_8004C26
  08004C16  2846              MOV     R0, R5
  08004C18  2BF01AFD          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  08004C1C  8146              MOV     R9, R0
  08004C1E  B9F1000F          CMP.W   R9, #0
  08004C22  0FD1              BNE     loc_8004C44  ; XREF OUT: 0x08004C44:loc_8004C44
  08004C24  0A24              MOVS    R4, #0xA
loc_8004C26:
  ; XREF IN: 0x08004C14(Code_Near_Jump)
  08004C26  2978              LDRB    R1, [R5]
  08004C28  2046              MOV     R0, R4
  08004C2A  29F0B9FF          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  08004C2E  8346              MOV     R11, R0
  08004C30  04AB              ADD     R3, SP, #0x48+var_38
  08004C32  5A46              MOV     R2, R11
  08004C34  2146              MOV     R1, R4
  08004C36  05A8              ADD     R0, SP, #0x48+var_34
  08004C38  00F0B4FC          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004C3C  BBF1FF0F          CMP.W   R11, #0xFF
  08004C40  11D1              BNE     loc_8004C66  ; XREF OUT: 0x08004C66:loc_8004C66
  08004C42  28E0              B       loc_8004C96  ; XREF OUT: 0x08004C96:loc_8004C96
loc_8004C44:
  ; XREF IN: 0x08004C22(Code_Near_Jump)
  08004C44  0B24              MOVS    R4, #0xB
  08004C46  022E              CMP     R6, #2
  08004C48  04D3              BCC     loc_8004C54  ; XREF OUT: 0x08004C54:loc_8004C54
  08004C4A  2846              MOV     R0, R5
  08004C4C  FFF751FE          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
  08004C50  8346              MOV     R11, R0
  08004C52  00E0              B       loc_8004C56  ; XREF OUT: 0x08004C56:loc_8004C56
loc_8004C54:
  ; XREF IN: 0x08004C48(Code_Near_Jump)
  08004C54  D346              MOV     R11, R10
loc_8004C56:
  ; XREF IN: 0x08004C52(Code_Near_Jump)
  08004C56  04AB              ADD     R3, SP, #0x48+var_38
  08004C58  5A46              MOV     R2, R11
  08004C5A  0B21              MOVS    R1, #0xB
  08004C5C  05A8              ADD     R0, SP, #0x48+var_34
  08004C5E  00F0A1FC          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004C62  D345              CMP     R11, R10
  08004C64  17D0              BEQ     loc_8004C96  ; XREF OUT: 0x08004C96:loc_8004C96
loc_8004C66:
  ; XREF IN: 0x08004C40(Code_Near_Jump)
  08004C66  0698              LDR     R0, [SP,#0x48+var_30]
  08004C68  A8B1              CBZ     R0, loc_8004C96  ; XREF OUT: 0x08004C96:loc_8004C96
  08004C6A  0020              MOVS    R0, #0
  08004C6C  9DF94820          LDRSB.W R2, [SP,#0x48+arg_0]
  08004C70  002A              CMP     R2, #0
  08004C72  44BF              ITT MI
  08004C74  5042              NEGMI   R0, R2
  08004C76  0022              MOVMI   R2, #0
  08004C78  9DF84C10          LDRB.W  R1, [SP,#0x48+arg_4]
  08004C7C  0391              STR     R1, [SP,#0x48+var_3C]
  08004C7E  CDF80880          STR.W   R8, [SP,#0x48+var_40]
  08004C82  C0B2              UXTB    R0, R0
  08004C84  0190              STR     R0, [SP,#0x48+var_44]
  08004C86  0020              MOVS    R0, #0
  08004C88  0090              STR     R0, [SP,#0x48+var_48]
  08004C8A  0023              MOVS    R3, #0
  08004C8C  D2B2              UXTB    R2, R2
  08004C8E  3978              LDRB    R1, [R7]
  08004C90  05A8              ADD     R0, SP, #0x48+var_34
  08004C92  FFF79FFC          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
loc_8004C96:
  ; XREF IN: 0x08004C42(Code_Near_Jump), 0x08004C64(Code_Near_Jump), 0x08004C68(Code_Near_Jump)
  08004C96  3878              LDRB    R0, [R7]
  08004C98  9DF81410          LDRB.W  R1, [SP,#0x48+var_34]
  08004C9C  9DF81020          LDRB.W  R2, [SP,#0x48+var_38]
  08004CA0  5118              ADDS    R1, R2, R1
  08004CA2  079A              LDR     R2, [SP,#0x48+var_2C]
  08004CA4  02FB0100          MLA.W   R0, R2, R1, R0
  08004CA8  3870              STRB    R0, [R7]
  08004CAA  C0B2              UXTB    R0, R0
  08004CAC  C828              CMP     R0, #0xC8
  08004CAE  66D2              BCS     loc_8004D7E  ; XREF OUT: 0x08004D7E:loc_8004D7E
  08004CB0  B9F1000F          CMP.W   R9, #0
  08004CB4  01D0              BEQ     loc_8004CBA  ; XREF OUT: 0x08004CBA:loc_8004CBA
  08004CB6  022E              CMP     R6, #2
  08004CB8  A3D2              BCS     loc_8004C02  ; XREF OUT: 0x08004C02:loc_8004C02
loc_8004CBA:
  ; XREF IN: 0x08004CB4(Code_Near_Jump)
  08004CBA  6D1C              ADDS    R5, R5, #1
  08004CBC  761E              SUBS    R6, R6, #1
  08004CBE  A2E7              B       loc_8004C06  ; XREF OUT: 0x08004C06:loc_8004C06
loc_8004CC0:
  ; XREF IN: 0x08004D76(Code_Near_Jump)
  08004CC0  AD1C              ADDS    R5, R5, #2
  08004CC2  B61E              SUBS    R6, R6, #2
loc_8004CC4:
  ; XREF IN: 0x08004BDC(Code_Near_Jump), 0x08004D7C(Code_Near_Jump)
  08004CC4  F6B2              UXTB    R6, R6
  08004CC6  002E              CMP     R6, #0
  08004CC8  59D0              BEQ     loc_8004D7E  ; XREF OUT: 0x08004D7E:loc_8004D7E
  08004CCA  2846              MOV     R0, R5
  08004CCC  2BF0CAFC          BL      sub_8030664  ; XREF OUT: 0x08030664:sub_8030664
  08004CD0  8046              MOV     R8, R0
  08004CD2  B8F1020F          CMP.W   R8, #2
  08004CD6  08BF              IT EQ
  08004CD8  0A24              MOVEQ   R4, #0xA
  08004CDA  0ED0              BEQ     loc_8004CFA  ; XREF OUT: 0x08004CFA:loc_8004CFA
  08004CDC  B8F1010F          CMP.W   R8, #1
  08004CE0  07D1              BNE     loc_8004CF2  ; XREF OUT: 0x08004CF2:loc_8004CF2
  08004CE2  0B24              MOVS    R4, #0xB
loc_8004CE4:
  ; XREF IN: 0x08004CF8(Code_Near_Jump)
  08004CE4  022E              CMP     R6, #2
  08004CE6  17D3              BCC     loc_8004D18  ; XREF OUT: 0x08004D18:loc_8004D18
  08004CE8  2846              MOV     R0, R5
  08004CEA  FFF702FE          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
  08004CEE  8146              MOV     R9, R0
  08004CF0  13E0              B       loc_8004D1A  ; XREF OUT: 0x08004D1A:loc_8004D1A
loc_8004CF2:
  ; XREF IN: 0x08004CE0(Code_Near_Jump)
  08004CF2  0324              MOVS    R4, #3
  08004CF4  B8F1000F          CMP.W   R8, #0
  08004CF8  F4D1              BNE     loc_8004CE4  ; XREF OUT: 0x08004CE4:loc_8004CE4
loc_8004CFA:
  ; XREF IN: 0x08004CDA(Code_Near_Jump)
  08004CFA  2978              LDRB    R1, [R5]
  08004CFC  2046              MOV     R0, R4
  08004CFE  29F04FFF          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  08004D02  8146              MOV     R9, R0
  08004D04  04AB              ADD     R3, SP, #0x48+var_38
  08004D06  4A46              MOV     R2, R9
  08004D08  2146              MOV     R1, R4
  08004D0A  05A8              ADD     R0, SP, #0x48+var_34
  08004D0C  00F04AFC          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004D10  B9F1FF0F          CMP.W   R9, #0xFF
  08004D14  09D1              BNE     loc_8004D2A  ; XREF OUT: 0x08004D2A:loc_8004D2A
  08004D16  1FE0              B       loc_8004D58  ; XREF OUT: 0x08004D58:loc_8004D58
loc_8004D18:
  ; XREF IN: 0x08004CE6(Code_Near_Jump)
  08004D18  D146              MOV     R9, R10
loc_8004D1A:
  ; XREF IN: 0x08004CF0(Code_Near_Jump)
  08004D1A  04AB              ADD     R3, SP, #0x48+var_38
  08004D1C  4A46              MOV     R2, R9
  08004D1E  2146              MOV     R1, R4
  08004D20  05A8              ADD     R0, SP, #0x48+var_34
  08004D22  00F03FFC          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004D26  D145              CMP     R9, R10
  08004D28  16D0              BEQ     loc_8004D58  ; XREF OUT: 0x08004D58:loc_8004D58
loc_8004D2A:
  ; XREF IN: 0x08004D14(Code_Near_Jump)
  08004D2A  0698              LDR     R0, [SP,#0x48+var_30]
  08004D2C  A0B1              CBZ     R0, loc_8004D58  ; XREF OUT: 0x08004D58:loc_8004D58
  08004D2E  0020              MOVS    R0, #0
  08004D30  9DF94820          LDRSB.W R2, [SP,#0x48+arg_0]
  08004D34  002A              CMP     R2, #0
  08004D36  44BF              ITT MI
  08004D38  5042              NEGMI   R0, R2
  08004D3A  0022              MOVMI   R2, #0
  08004D3C  9DF84C10          LDRB.W  R1, [SP,#0x48+arg_4]
  08004D40  0391              STR     R1, [SP,#0x48+var_3C]
  08004D42  0021              MOVS    R1, #0
  08004D44  0291              STR     R1, [SP,#0x48+var_40]
  08004D46  C0B2              UXTB    R0, R0
  08004D48  0190              STR     R0, [SP,#0x48+var_44]
  08004D4A  0091              STR     R1, [SP,#0x48+var_48]
  08004D4C  0023              MOVS    R3, #0
  08004D4E  D2B2              UXTB    R2, R2
  08004D50  3978              LDRB    R1, [R7]
  08004D52  05A8              ADD     R0, SP, #0x48+var_34
  08004D54  FFF73EFC          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
loc_8004D58:
  ; XREF IN: 0x08004D16(Code_Near_Jump), 0x08004D28(Code_Near_Jump), 0x08004D2C(Code_Near_Jump)
  08004D58  3878              LDRB    R0, [R7]
  08004D5A  9DF81410          LDRB.W  R1, [SP,#0x48+var_34]
  08004D5E  9DF81020          LDRB.W  R2, [SP,#0x48+var_38]
  08004D62  5118              ADDS    R1, R2, R1
  08004D64  0818              ADDS    R0, R1, R0
  08004D66  3870              STRB    R0, [R7]
  08004D68  3878              LDRB    R0, [R7]
  08004D6A  C828              CMP     R0, #0xC8
  08004D6C  07D2              BCS     loc_8004D7E  ; XREF OUT: 0x08004D7E:loc_8004D7E
  08004D6E  B8F1010F          CMP.W   R8, #1
  08004D72  01D1              BNE     loc_8004D78  ; XREF OUT: 0x08004D78:loc_8004D78
  08004D74  022E              CMP     R6, #2
  08004D76  A3D2              BCS     loc_8004CC0  ; XREF OUT: 0x08004CC0:loc_8004CC0
loc_8004D78:
  ; XREF IN: 0x08004D72(Code_Near_Jump)
  08004D78  6D1C              ADDS    R5, R5, #1
  08004D7A  761E              SUBS    R6, R6, #1
  08004D7C  A2E7              B       loc_8004CC4  ; XREF OUT: 0x08004CC4:loc_8004CC4
loc_8004D7E:
  ; XREF IN: 0x080043EE(Code_Near_Jump), 0x08004C0A(Code_Near_Jump), 0x08004CAE(Code_Near_Jump), 0x08004CC8(Code_Near_Jump), 0x08004D6C(Code_Near_Jump), 0x08004F68(Code_Near_Jump), 0x0802E9C6(Code_Near_Jump)
  08004D7E  09B0              ADD     SP, SP, #0x24 ; '$'
  08004D80  BDE8F08F          POP.W   {R4-R11,PC}
