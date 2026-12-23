; ============================================================================
; Function: sub_8004D84
; Address:  0x08004D84 - 0x08004F6A (size=486 bytes, chunks=1)
; Callers (1):
;   <- 0x0802F594 (sub_802F47E) [Code_Near_Call]
; Callees (8):
;   -> 0x080048B4 (sub_80048B4) [Code_Near_Call]
;   -> 0x08030650 (sub_8030650) [Code_Near_Call]
;   -> 0x0802EBA0 (sub_802EBA0) [Code_Near_Call]
;   -> 0x080055A4 (sub_80055A4) [Code_Near_Call]
;   -> 0x080048F2 (sub_80048F2) [Code_Near_Call]
;   -> 0x080045D4 (sub_80045D4) [Code_Near_Call]
;   -> 0x08030664 (sub_8030664) [Code_Near_Call]
;   -> 0x08004D7E (sub_8004BA0) [Code_Near_Jump]
; ============================================================================

sub_8004D84:
  ; XREF IN: 0x0802F594(Code_Near_Call)
  08004D84  2DE9F04F          PUSH.W  {R4-R11,LR}
  08004D88  89B0              SUB     SP, SP, #0x24
  08004D8A  0446              MOV     R4, R0
  08004D8C  8846              MOV     R8, R1
  08004D8E  1646              MOV     R6, R2
  08004D90  1F46              MOV     R7, R3
  08004D92  0020              MOVS    R0, #0
  08004D94  8DF81000          STRB.W  R0, [SP,#0x48+var_38]
  08004D98  0890              STR     R0, [SP,#0x48+var_28]
  08004D9A  0025              MOVS    R5, #0
  08004D9C  0120              MOVS    R0, #1
  08004D9E  0790              STR     R0, [SP,#0x48+var_2C]
  08004DA0  DFF8F407          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08005598:off_8005598, 0x20001044:unk_20001044
  08004DA4  407A              LDRB    R0, [R0,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  08004DA6  0006              LSLS    R0, R0, #0x18
  08004DA8  07D4              BMI     loc_8004DBA  ; XREF OUT: 0x08004DBA:loc_8004DBA
  08004DAA  DFF8F097          LDR.W   R9, =unk_20001D90  ; XREF OUT: 0x0800559C:off_800559C, 0x20001D90:unk_20001D90
  08004DAE  4946              MOV     R1, R9
  08004DB0  4046              MOV     R0, R8
  08004DB2  FFF77FFD          BL      sub_80048B4  ; XREF OUT: 0x080048B4:sub_80048B4
  08004DB6  0646              MOV     R6, R0
  08004DB8  C846              MOV     R8, R9
loc_8004DBA:
  ; XREF IN: 0x08004DA8(Code_Near_Jump)
  08004DBA  062C              CMP     R4, #6
  08004DBC  4FF6FF7A          MOVW    R10, #0xFFFF
  08004DC0  77D0              BEQ     loc_8004EB2  ; XREF OUT: 0x08004EB2:loc_8004EB2
  08004DC2  072C              CMP     R4, #7
  08004DC4  18BF              IT NE
  08004DC6  082C              CMPNE   R4, #8
  08004DC8  03D0              BEQ     loc_8004DD2  ; XREF OUT: 0x08004DD2:loc_8004DD2
  08004DCA  092C              CMP     R4, #9
  08004DCC  18BF              IT NE
  08004DCE  0225              MOVNE   R5, #2
  08004DD0  0ED1              BNE     loc_8004DF0  ; XREF OUT: 0x08004DF0:loc_8004DF0
loc_8004DD2:
  ; XREF IN: 0x08004DC8(Code_Near_Jump)
  08004DD2  0120              MOVS    R0, #1
  08004DD4  0890              STR     R0, [SP,#0x48+var_28]
  08004DD6  082C              CMP     R4, #8
  08004DD8  08BF              IT EQ
  08004DDA  0125              MOVEQ   R5, #1
  08004DDC  02D0              BEQ     loc_8004DE4  ; XREF OUT: 0x08004DE4:loc_8004DE4
  08004DDE  092C              CMP     R4, #9
  08004DE0  06D1              BNE     loc_8004DF0  ; XREF OUT: 0x08004DF0:loc_8004DF0
  08004DE2  0225              MOVS    R5, #2
loc_8004DE4:
  ; XREF IN: 0x08004DDC(Code_Near_Jump)
  08004DE4  0220              MOVS    R0, #2
  08004DE6  0790              STR     R0, [SP,#0x48+var_2C]
  08004DE8  02E0              B       loc_8004DF0  ; XREF OUT: 0x08004DF0:loc_8004DF0
loc_8004DEA:
  ; XREF IN: 0x08004EA2(Code_Near_Jump)
  08004DEA  08F10208          ADD.W   R8, R8, #2
  08004DEE  B61E              SUBS    R6, R6, #2
loc_8004DF0:
  ; XREF IN: 0x08004DD0(Code_Near_Jump), 0x08004DE0(Code_Near_Jump), 0x08004DE8(Code_Near_Jump), 0x08004EAA(Code_Near_Jump)
  08004DF0  F6B2              UXTB    R6, R6
  08004DF2  002E              CMP     R6, #0
  08004DF4  00F0B880          BEQ.W   loc_8004F68  ; XREF OUT: 0x08004F68:loc_8004F68
  08004DF8  4FF00009          MOV.W   R9, #0
  08004DFC  0898              LDR     R0, [SP,#0x48+var_28]
  08004DFE  38B1              CBZ     R0, loc_8004E10  ; XREF OUT: 0x08004E10:loc_8004E10
  08004E00  4046              MOV     R0, R8
  08004E02  2BF025FC          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  08004E06  8146              MOV     R9, R0
  08004E08  B9F1000F          CMP.W   R9, #0
  08004E0C  10D1              BNE     loc_8004E30  ; XREF OUT: 0x08004E30:loc_8004E30
  08004E0E  0A24              MOVS    R4, #0xA
loc_8004E10:
  ; XREF IN: 0x08004DFE(Code_Near_Jump)
  08004E10  98F80010          LDRB.W  R1, [R8]
  08004E14  2046              MOV     R0, R4
  08004E16  29F0C3FE          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  08004E1A  8346              MOV     R11, R0
  08004E1C  04AB              ADD     R3, SP, #0x48+var_38
  08004E1E  5A46              MOV     R2, R11
  08004E20  2146              MOV     R1, R4
  08004E22  05A8              ADD     R0, SP, #0x48+var_34
  08004E24  00F0BEFB          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004E28  BBF1FF0F          CMP.W   R11, #0xFF
  08004E2C  11D1              BNE     loc_8004E52  ; XREF OUT: 0x08004E52:loc_8004E52
  08004E2E  27E0              B       loc_8004E80  ; XREF OUT: 0x08004E80:loc_8004E80
loc_8004E30:
  ; XREF IN: 0x08004E0C(Code_Near_Jump)
  08004E30  0B24              MOVS    R4, #0xB
  08004E32  022E              CMP     R6, #2
  08004E34  04D3              BCC     loc_8004E40  ; XREF OUT: 0x08004E40:loc_8004E40
  08004E36  4046              MOV     R0, R8
  08004E38  FFF75BFD          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
  08004E3C  8346              MOV     R11, R0
  08004E3E  00E0              B       loc_8004E42  ; XREF OUT: 0x08004E42:loc_8004E42
loc_8004E40:
  ; XREF IN: 0x08004E34(Code_Near_Jump)
  08004E40  D346              MOV     R11, R10
loc_8004E42:
  ; XREF IN: 0x08004E3E(Code_Near_Jump)
  08004E42  04AB              ADD     R3, SP, #0x48+var_38
  08004E44  5A46              MOV     R2, R11
  08004E46  0B21              MOVS    R1, #0xB
  08004E48  05A8              ADD     R0, SP, #0x48+var_34
  08004E4A  00F0ABFB          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004E4E  D345              CMP     R11, R10
  08004E50  16D0              BEQ     loc_8004E80  ; XREF OUT: 0x08004E80:loc_8004E80
loc_8004E52:
  ; XREF IN: 0x08004E2C(Code_Near_Jump)
  08004E52  0698              LDR     R0, [SP,#0x48+var_30]
  08004E54  A0B1              CBZ     R0, loc_8004E80  ; XREF OUT: 0x08004E80:loc_8004E80
  08004E56  0020              MOVS    R0, #0
  08004E58  9DF94820          LDRSB.W R2, [SP,#0x48+arg_0]
  08004E5C  002A              CMP     R2, #0
  08004E5E  44BF              ITT MI
  08004E60  5042              NEGMI   R0, R2
  08004E62  0022              MOVMI   R2, #0
  08004E64  9DF84C10          LDRB.W  R1, [SP,#0x48+arg_4]
  08004E68  0391              STR     R1, [SP,#0x48+var_3C]
  08004E6A  0295              STR     R5, [SP,#0x48+var_40]
  08004E6C  C0B2              UXTB    R0, R0
  08004E6E  0190              STR     R0, [SP,#0x48+var_44]
  08004E70  0020              MOVS    R0, #0
  08004E72  0090              STR     R0, [SP,#0x48+var_48]
  08004E74  0023              MOVS    R3, #0
  08004E76  D2B2              UXTB    R2, R2
  08004E78  3978              LDRB    R1, [R7]
  08004E7A  05A8              ADD     R0, SP, #0x48+var_34
  08004E7C  FFF7AAFB          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
loc_8004E80:
  ; XREF IN: 0x08004E2E(Code_Near_Jump), 0x08004E50(Code_Near_Jump), 0x08004E54(Code_Near_Jump)
  08004E80  3878              LDRB    R0, [R7]
  08004E82  9DF81410          LDRB.W  R1, [SP,#0x48+var_34]
  08004E86  9DF81020          LDRB.W  R2, [SP,#0x48+var_38]
  08004E8A  5118              ADDS    R1, R2, R1
  08004E8C  079A              LDR     R2, [SP,#0x48+var_2C]
  08004E8E  02FB0100          MLA.W   R0, R2, R1, R0
  08004E92  3870              STRB    R0, [R7]
  08004E94  C0B2              UXTB    R0, R0
  08004E96  C828              CMP     R0, #0xC8
  08004E98  66D2              BCS     loc_8004F68  ; XREF OUT: 0x08004F68:loc_8004F68
  08004E9A  B9F1000F          CMP.W   R9, #0
  08004E9E  01D0              BEQ     loc_8004EA4  ; XREF OUT: 0x08004EA4:loc_8004EA4
  08004EA0  022E              CMP     R6, #2
  08004EA2  A2D2              BCS     loc_8004DEA  ; XREF OUT: 0x08004DEA:loc_8004DEA
loc_8004EA4:
  ; XREF IN: 0x08004E9E(Code_Near_Jump)
  08004EA4  08F10108          ADD.W   R8, R8, #1
  08004EA8  761E              SUBS    R6, R6, #1
  08004EAA  A1E7              B       loc_8004DF0  ; XREF OUT: 0x08004DF0:loc_8004DF0
loc_8004EAC:
  ; XREF IN: 0x08004F5E(Code_Near_Jump)
  08004EAC  08F10208          ADD.W   R8, R8, #2
  08004EB0  B61E              SUBS    R6, R6, #2
loc_8004EB2:
  ; XREF IN: 0x08004DC0(Code_Near_Jump), 0x08004F66(Code_Near_Jump)
  08004EB2  F6B2              UXTB    R6, R6
  08004EB4  002E              CMP     R6, #0
  08004EB6  57D0              BEQ     loc_8004F68  ; XREF OUT: 0x08004F68:loc_8004F68
  08004EB8  4046              MOV     R0, R8
  08004EBA  2BF0D3FB          BL      sub_8030664  ; XREF OUT: 0x08030664:sub_8030664
  08004EBE  0546              MOV     R5, R0
  08004EC0  022D              CMP     R5, #2
  08004EC2  08BF              IT EQ
  08004EC4  0A24              MOVEQ   R4, #0xA
  08004EC6  0CD0              BEQ     loc_8004EE2  ; XREF OUT: 0x08004EE2:loc_8004EE2
  08004EC8  012D              CMP     R5, #1
  08004ECA  07D1              BNE     loc_8004EDC  ; XREF OUT: 0x08004EDC:loc_8004EDC
  08004ECC  0B24              MOVS    R4, #0xB
loc_8004ECE:
  ; XREF IN: 0x08004EE0(Code_Near_Jump)
  08004ECE  022E              CMP     R6, #2
  08004ED0  17D3              BCC     loc_8004F02  ; XREF OUT: 0x08004F02:loc_8004F02
  08004ED2  4046              MOV     R0, R8
  08004ED4  FFF70DFD          BL      sub_80048F2  ; XREF OUT: 0x080048F2:sub_80048F2
  08004ED8  8146              MOV     R9, R0
  08004EDA  13E0              B       loc_8004F04  ; XREF OUT: 0x08004F04:loc_8004F04
loc_8004EDC:
  ; XREF IN: 0x08004ECA(Code_Near_Jump)
  08004EDC  0324              MOVS    R4, #3
  08004EDE  002D              CMP     R5, #0
  08004EE0  F5D1              BNE     loc_8004ECE  ; XREF OUT: 0x08004ECE:loc_8004ECE
loc_8004EE2:
  ; XREF IN: 0x08004EC6(Code_Near_Jump)
  08004EE2  98F80010          LDRB.W  R1, [R8]
  08004EE6  2046              MOV     R0, R4
  08004EE8  29F05AFE          BL      sub_802EBA0  ; XREF OUT: 0x0802EBA0:sub_802EBA0
  08004EEC  8146              MOV     R9, R0
  08004EEE  04AB              ADD     R3, SP, #0x48+var_38
  08004EF0  4A46              MOV     R2, R9
  08004EF2  2146              MOV     R1, R4
  08004EF4  05A8              ADD     R0, SP, #0x48+var_34
  08004EF6  00F055FB          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004EFA  B9F1FF0F          CMP.W   R9, #0xFF
  08004EFE  09D1              BNE     loc_8004F14  ; XREF OUT: 0x08004F14:loc_8004F14
  08004F00  1FE0              B       loc_8004F42  ; XREF OUT: 0x08004F42:loc_8004F42
loc_8004F02:
  ; XREF IN: 0x08004ED0(Code_Near_Jump)
  08004F02  D146              MOV     R9, R10
loc_8004F04:
  ; XREF IN: 0x08004EDA(Code_Near_Jump)
  08004F04  04AB              ADD     R3, SP, #0x48+var_38
  08004F06  4A46              MOV     R2, R9
  08004F08  2146              MOV     R1, R4
  08004F0A  05A8              ADD     R0, SP, #0x48+var_34
  08004F0C  00F04AFB          BL      sub_80055A4  ; XREF OUT: 0x080055A4:sub_80055A4
  08004F10  D145              CMP     R9, R10
  08004F12  16D0              BEQ     loc_8004F42  ; XREF OUT: 0x08004F42:loc_8004F42
loc_8004F14:
  ; XREF IN: 0x08004EFE(Code_Near_Jump)
  08004F14  0698              LDR     R0, [SP,#0x48+var_30]
  08004F16  A0B1              CBZ     R0, loc_8004F42  ; XREF OUT: 0x08004F42:loc_8004F42
  08004F18  0020              MOVS    R0, #0
  08004F1A  9DF94820          LDRSB.W R2, [SP,#0x48+arg_0]
  08004F1E  002A              CMP     R2, #0
  08004F20  44BF              ITT MI
  08004F22  5042              NEGMI   R0, R2
  08004F24  0022              MOVMI   R2, #0
  08004F26  9DF84C10          LDRB.W  R1, [SP,#0x48+arg_4]
  08004F2A  0391              STR     R1, [SP,#0x48+var_3C]
  08004F2C  0021              MOVS    R1, #0
  08004F2E  0291              STR     R1, [SP,#0x48+var_40]
  08004F30  C0B2              UXTB    R0, R0
  08004F32  0190              STR     R0, [SP,#0x48+var_44]
  08004F34  0091              STR     R1, [SP,#0x48+var_48]
  08004F36  0023              MOVS    R3, #0
  08004F38  D2B2              UXTB    R2, R2
  08004F3A  3978              LDRB    R1, [R7]
  08004F3C  05A8              ADD     R0, SP, #0x48+var_34
  08004F3E  FFF749FB          BL      sub_80045D4  ; XREF OUT: 0x080045D4:sub_80045D4
loc_8004F42:
  ; XREF IN: 0x08004F00(Code_Near_Jump), 0x08004F12(Code_Near_Jump), 0x08004F16(Code_Near_Jump)
  08004F42  3878              LDRB    R0, [R7]
  08004F44  9DF81410          LDRB.W  R1, [SP,#0x48+var_34]
  08004F48  9DF81020          LDRB.W  R2, [SP,#0x48+var_38]
  08004F4C  5118              ADDS    R1, R2, R1
  08004F4E  0818              ADDS    R0, R1, R0
  08004F50  3870              STRB    R0, [R7]
  08004F52  3878              LDRB    R0, [R7]
  08004F54  C828              CMP     R0, #0xC8
  08004F56  07D2              BCS     loc_8004F68  ; XREF OUT: 0x08004F68:loc_8004F68
  08004F58  012D              CMP     R5, #1
  08004F5A  01D1              BNE     loc_8004F60  ; XREF OUT: 0x08004F60:loc_8004F60
  08004F5C  022E              CMP     R6, #2
  08004F5E  A5D2              BCS     loc_8004EAC  ; XREF OUT: 0x08004EAC:loc_8004EAC
loc_8004F60:
  ; XREF IN: 0x08004F5A(Code_Near_Jump)
  08004F60  08F10108          ADD.W   R8, R8, #1
  08004F64  761E              SUBS    R6, R6, #1
  08004F66  A4E7              B       loc_8004EB2  ; XREF OUT: 0x08004EB2:loc_8004EB2
loc_8004F68:
  ; XREF IN: 0x08004DF4(Code_Near_Jump), 0x08004E98(Code_Near_Jump), 0x08004EB6(Code_Near_Jump), 0x08004F56(Code_Near_Jump)
  08004F68  09E7              B       loc_8004D7E  ; XREF OUT: 0x08004D7E:loc_8004D7E
