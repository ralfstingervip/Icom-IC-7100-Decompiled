; ============================================================================
; Function: sub_803CA42
; Address:  0x0803CA42 - 0x0803CE92 (size=1104 bytes, chunks=1)
; Callers (1):
;   <- 0x0803BD8C (sub_803BD58) [Code_Near_Jump]
; Callees (12):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x08040ECC (sub_8040ECC) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x08004F70 (sub_8004F70) [Code_Near_Call]
;   -> 0x0803A76A (sub_803A76A) [Code_Near_Call]
; Strings referenced (4):
;   0x0803CEAC: '(UP)'
;   0x0803CEB4: '     '
;   0x0803CEBC: 'RPT:'
;   0x0803CEC4: 'FRQ:'
; ============================================================================

sub_803CA42:
  ; XREF IN: 0x0803BD8C(Code_Near_Jump)
  0803CA42  70B5              PUSH    {R4-R6,LR}
  0803CA44  90B0              SUB     SP, SP, #0x40
  0803CA46  0020              MOVS    R0, #0
  0803CA48  ADF80C00          STRH.W  R0, [SP,#0x50+var_44]
  0803CA4C  0022              MOVS    R2, #0
  0803CA4E  0DF10E01          ADD.W   R1, SP, #0x50+var_42
  0803CA52  03F028FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803CA56  0520              MOVS    R0, #5
  0803CA58  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CA5C  1120              MOVS    R0, #0x11
  0803CA5E  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CA62  2020              MOVS    R0, #0x20 ; ' '
  0803CA64  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CA68  0C20              MOVS    R0, #0xC
  0803CA6A  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CA6E  0720              MOVS    R0, #7
  0803CA70  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CA74  0020              MOVS    R0, #0
  0803CA76  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CA7A  8DF81A00          STRB.W  R0, [SP,#0x50+var_36]
  0803CA7E  0520              MOVS    R0, #5
  0803CA80  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CA84  DFF8244C          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803D6AC:off_803D6AC, 0x20001044:unk_20001044
  0803CA88  04F23100          ADDW    R0, R4, #0x31 ; '1'
  0803CA8C  0590              STR     R0, [SP,#0x50+var_3C]
  0803CA8E  0022              MOVS    R2, #0
  0803CA90  04A9              ADD     R1, SP, #0x50+var_40
  0803CA92  02A8              ADD     R0, SP, #0x50+var_48
  0803CA94  FDF79EFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803CA98  94F83000          LDRB.W  R0, [R4,#(byte_20001074 - 0x20001044)]  ; XREF OUT: 0x20001074:byte_20001074
  0803CA9C  0006              LSLS    R0, R0, #0x18
  0803CA9E  10D5              BPL     loc_803CAC2  ; XREF OUT: 0x0803CAC2:loc_803CAC2
  0803CAA0  5320              MOVS    R0, #0x53 ; 'S'
  0803CAA2  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CAA6  1120              MOVS    R0, #0x11
  0803CAA8  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CAAC  0020              MOVS    R0, #0
  0803CAAE  ADF80A00          STRH.W  R0, [SP,#0x50+var_46]
  0803CAB2  DFF8FC0B          LDR.W   R0, =unk_804CD7C  ; XREF OUT: 0x0803D6B0:off_803D6B0, 0x0804CD7C:unk_804CD7C
  0803CAB6  0790              STR     R0, [SP,#0x50+var_34]
  0803CAB8  0022              MOVS    R2, #0
  0803CABA  07A9              ADD     R1, SP, #0x50+var_34
  0803CABC  02A8              ADD     R0, SP, #0x50+var_48
  0803CABE  FDF744FE          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803CAC2:
  ; XREF IN: 0x0803CA9E(Code_Near_Jump)
  0803CAC2  94F83000          LDRB.W  R0, [R4,#(byte_20001074 - 0x20001044)]  ; XREF OUT: 0x20001074:byte_20001074
  0803CAC6  4006              LSLS    R0, R0, #0x19
  0803CAC8  10D5              BPL     loc_803CAEC  ; XREF OUT: 0x0803CAEC:loc_803CAEC
  0803CACA  6B20              MOVS    R0, #0x6B ; 'k'
  0803CACC  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CAD0  1120              MOVS    R0, #0x11
  0803CAD2  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CAD6  0020              MOVS    R0, #0
  0803CAD8  ADF80A00          STRH.W  R0, [SP,#0x50+var_46]
  0803CADC  DFF8D40B          LDR.W   R0, =unk_804CD84  ; XREF OUT: 0x0803D6B4:off_803D6B4, 0x0804CD84:unk_804CD84
  0803CAE0  0790              STR     R0, [SP,#0x50+var_34]
  0803CAE2  0022              MOVS    R2, #0
  0803CAE4  07A9              ADD     R1, SP, #0x50+var_34
  0803CAE6  02A8              ADD     R0, SP, #0x50+var_48
  0803CAE8  FDF72FFE          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803CAEC:
  ; XREF IN: 0x0803CAC8(Code_Near_Jump)
  0803CAEC  94F83000          LDRB.W  R0, [R4,#(byte_20001074 - 0x20001044)]  ; XREF OUT: 0x20001074:byte_20001074
  0803CAF0  8006              LSLS    R0, R0, #0x1A
  0803CAF2  1CD5              BPL     loc_803CB2E  ; XREF OUT: 0x0803CB2E:loc_803CB2E
  0803CAF4  8220              MOVS    R0, #0x82
  0803CAF6  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CAFA  1220              MOVS    R0, #0x12
  0803CAFC  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CB00  1320              MOVS    R0, #0x13
  0803CB02  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CB06  0A20              MOVS    R0, #0xA
  0803CB08  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CB0C  0220              MOVS    R0, #2
  0803CB0E  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CB12  0020              MOVS    R0, #0
  0803CB14  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CB18  0520              MOVS    R0, #5
  0803CB1A  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CB1E  0FF28C30          ADR.W   R0, aUp; "(UP)"  ; XREF OUT: 0x0803CEAC:aUp
  0803CB22  0590              STR     R0, [SP,#0x50+var_3C]
  0803CB24  0022              MOVS    R2, #0
  0803CB26  04A9              ADD     R1, SP, #0x50+var_40
  0803CB28  02A8              ADD     R0, SP, #0x50+var_48
  0803CB2A  FDF753FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803CB2E:
  ; XREF IN: 0x0803CAF2(Code_Near_Jump)
  0803CB2E  0F20              MOVS    R0, #0xF
  0803CB30  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CB34  2020              MOVS    R0, #0x20 ; ' '
  0803CB36  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CB3A  9020              MOVS    R0, #0x90
  0803CB3C  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CB40  0C20              MOVS    R0, #0xC
  0803CB42  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CB46  0020              MOVS    R0, #0
  0803CB48  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CB4C  1821              MOVS    R1, #0x18
  0803CB4E  0AA8              ADD     R0, SP, #0x50+var_28
  0803CB50  F3F77AFD          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  0803CB54  0621              MOVS    R1, #6
  0803CB56  08A8              ADD     R0, SP, #0x50+var_30
  0803CB58  F3F776FD          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  0803CB5C  94F83600          LDRB.W  R0, [R4,#(byte_2000107A - 0x20001044)]  ; XREF OUT: 0x2000107A:byte_2000107A
  0803CB60  0128              CMP     R0, #1
  0803CB62  0CD1              BNE     loc_803CB7E  ; XREF OUT: 0x0803CB7E:loc_803CB7E
  0803CB64  0320              MOVS    R0, #3
  0803CB66  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CB6A  0D21              MOVS    R1, #0xD
  0803CB6C  04F14900          ADD.W   R0, R4, #0x49 ; 'I'
  0803CB70  F3F7DAF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803CB74  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CB78  04F24900          ADDW    R0, R4, #0x49 ; 'I'
  0803CB7C  2EE0              B       loc_803CBDC  ; XREF OUT: 0x0803CBDC:loc_803CBDC
loc_803CB7E:
  ; XREF IN: 0x0803CB62(Code_Near_Jump)
  0803CB7E  9DF80E00          LDRB.W  R0, [SP,#0x50+var_42]
  0803CB82  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CB86  1221              MOVS    R1, #0x12
  0803CB88  04F13700          ADD.W   R0, R4, #0x37 ; '7'
  0803CB8C  F3F7CCF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803CB90  0546              MOV     R5, R0
  0803CB92  2A46              MOV     R2, R5
  0803CB94  04F13701          ADD.W   R1, R4, #0x37 ; '7'
  0803CB98  0AA8              ADD     R0, SP, #0x50+var_28
  0803CB9A  F3F775FD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803CB9E  0521              MOVS    R1, #5
  0803CBA0  04F15100          ADD.W   R0, R4, #0x51 ; 'Q'
  0803CBA4  F3F7C0F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803CBA8  0646              MOV     R6, R0
  0803CBAA  3246              MOV     R2, R6
  0803CBAC  04F15101          ADD.W   R1, R4, #0x51 ; 'Q'
  0803CBB0  08A8              ADD     R0, SP, #0x50+var_30
  0803CBB2  F3F769FD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803CBB6  0522              MOVS    R2, #5
  0803CBB8  08A9              ADD     R1, SP, #0x50+var_30
  0803CBBA  0FF2F820          ADR.W   R0, asc_803CEB4; "     "  ; XREF OUT: 0x0803CEB4:asc_803CEB4
  0803CBBE  04F085F9          BL      sub_8040ECC  ; XREF OUT: 0x08040ECC:sub_8040ECC
  0803CBC2  28B1              CBZ     R0, loc_803CBD0  ; XREF OUT: 0x0803CBD0:loc_803CBD0
  0803CBC4  3246              MOV     R2, R6
  0803CBC6  08A9              ADD     R1, SP, #0x50+var_30
  0803CBC8  0AA8              ADD     R0, SP, #0x50+var_28
  0803CBCA  2818              ADDS    R0, R5, R0
  0803CBCC  F3F75CFD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
loc_803CBD0:
  ; XREF IN: 0x0803CBC2(Code_Near_Jump)
  0803CBD0  0AA8              ADD     R0, SP, #0x50+var_28
  0803CBD2  F3F7A3FD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803CBD6  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CBDA  0AA8              ADD     R0, SP, #0x50+var_28
loc_803CBDC:
  ; XREF IN: 0x0803CB7C(Code_Near_Jump)
  0803CBDC  0590              STR     R0, [SP,#0x50+var_3C]
  0803CBDE  03A8              ADD     R0, SP, #0x50+var_44
  0803CBE0  0190              STR     R0, [SP,#0x50+var_4C]
  0803CBE2  0DF10D00          ADD.W   R0, SP, #0x50+var_44+1
  0803CBE6  0090              STR     R0, [SP,#0x50+var_50]
  0803CBE8  9DF80A30          LDRB.W  R3, [SP,#0x50+var_46]
  0803CBEC  04AA              ADD     R2, SP, #0x50+var_40
  0803CBEE  0021              MOVS    R1, #0
  0803CBF0  0020              MOVS    R0, #0
  0803CBF2  01F07FFC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803CBF6  9DF80C00          LDRB.W  R0, [SP,#0x50+var_44]
  0803CBFA  0090              STR     R0, [SP,#0x50+var_50]
  0803CBFC  9DF80D30          LDRB.W  R3, [SP,#0x50+var_44+1]
  0803CC00  0022              MOVS    R2, #0
  0803CC02  04A9              ADD     R1, SP, #0x50+var_40
  0803CC04  02A8              ADD     R0, SP, #0x50+var_48
  0803CC06  FDF72AFD          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803CC0A  1520              MOVS    R0, #0x15
  0803CC0C  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CC10  2D20              MOVS    R0, #0x2D ; '-'
  0803CC12  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CC16  0C20              MOVS    R0, #0xC
  0803CC18  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CC1C  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CC20  0720              MOVS    R0, #7
  0803CC22  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CC26  0020              MOVS    R0, #0
  0803CC28  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CC2C  0320              MOVS    R0, #3
  0803CC2E  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CC32  99A0              ADR     R0, unk_803CE98  ; XREF OUT: 0x0803CE98:unk_803CE98
  0803CC34  0590              STR     R0, [SP,#0x50+var_3C]
  0803CC36  0020              MOVS    R0, #0
  0803CC38  0090              STR     R0, [SP,#0x50+var_50]
  0803CC3A  0723              MOVS    R3, #7
  0803CC3C  9DF90920          LDRSB.W R2, [SP,#0x50+var_47]
  0803CC40  02A9              ADD     R1, SP, #0x50+var_48
  0803CC42  0598              LDR     R0, [SP,#0x50+var_3C]
  0803CC44  C8F794F9          BL      sub_8004F70  ; XREF OUT: 0x08004F70:sub_8004F70
  0803CC48  2120              MOVS    R0, #0x21 ; '!'
  0803CC4A  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CC4E  2D20              MOVS    R0, #0x2D ; '-'
  0803CC50  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CC54  7E20              MOVS    R0, #0x7E ; '~'
  0803CC56  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CC5A  0C20              MOVS    R0, #0xC
  0803CC5C  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CC60  0020              MOVS    R0, #0
  0803CC62  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CC66  94F85600          LDRB.W  R0, [R4,#(byte_2000109A - 0x20001044)]  ; XREF OUT: 0x2000109A:byte_2000109A
  0803CC6A  0128              CMP     R0, #1
  0803CC6C  0CD1              BNE     loc_803CC88  ; XREF OUT: 0x0803CC88:loc_803CC88
  0803CC6E  0320              MOVS    R0, #3
  0803CC70  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CC74  0D21              MOVS    R1, #0xD
  0803CC76  04F16900          ADD.W   R0, R4, #0x69 ; 'i'
  0803CC7A  F3F755F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803CC7E  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CC82  04F26900          ADDW    R0, R4, #0x69 ; 'i'
  0803CC86  0CE0              B       loc_803CCA2  ; XREF OUT: 0x0803CCA2:loc_803CCA2
loc_803CC88:
  ; XREF IN: 0x0803CC6C(Code_Near_Jump)
  0803CC88  9DF80E00          LDRB.W  R0, [SP,#0x50+var_42]
  0803CC8C  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CC90  1221              MOVS    R1, #0x12
  0803CC92  04F15700          ADD.W   R0, R4, #0x57 ; 'W'
  0803CC96  F3F747F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803CC9A  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CC9E  04F25700          ADDW    R0, R4, #0x57 ; 'W'
loc_803CCA2:
  ; XREF IN: 0x0803CC86(Code_Near_Jump)
  0803CCA2  0590              STR     R0, [SP,#0x50+var_3C]
  0803CCA4  03A8              ADD     R0, SP, #0x50+var_44
  0803CCA6  0190              STR     R0, [SP,#0x50+var_4C]
  0803CCA8  0DF10D00          ADD.W   R0, SP, #0x50+var_44+1
  0803CCAC  0090              STR     R0, [SP,#0x50+var_50]
  0803CCAE  9DF80A30          LDRB.W  R3, [SP,#0x50+var_46]
  0803CCB2  04AA              ADD     R2, SP, #0x50+var_40
  0803CCB4  0121              MOVS    R1, #1
  0803CCB6  0020              MOVS    R0, #0
  0803CCB8  01F01CFC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803CCBC  9DF80C00          LDRB.W  R0, [SP,#0x50+var_44]
  0803CCC0  0090              STR     R0, [SP,#0x50+var_50]
  0803CCC2  9DF80D30          LDRB.W  R3, [SP,#0x50+var_44+1]
  0803CCC6  0022              MOVS    R2, #0
  0803CCC8  04A9              ADD     R1, SP, #0x50+var_40
  0803CCCA  02A8              ADD     R0, SP, #0x50+var_48
  0803CCCC  FDF7C7FC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803CCD0  94F83000          LDRB.W  R0, [R4,#(byte_20001074 - 0x20001044)]  ; XREF OUT: 0x20001074:byte_20001074
  0803CCD4  C008              LSRS    R0, R0, #3
  0803CCD6  00F00300          AND.W   R0, R0, #3
  0803CCDA  0128              CMP     R0, #1
  0803CCDC  02D0              BEQ     loc_803CCE4  ; XREF OUT: 0x0803CCE4:loc_803CCE4
  0803CCDE  0228              CMP     R0, #2
  0803CCE0  59D0              BEQ     loc_803CD96  ; XREF OUT: 0x0803CD96:loc_803CD96
  0803CCE2  92E0              B       loc_803CE0A  ; XREF OUT: 0x0803CE0A:loc_803CE0A
loc_803CCE4:
  ; XREF IN: 0x0803CCDC(Code_Near_Jump)
  0803CCE4  0F20              MOVS    R0, #0xF
  0803CCE6  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CCEA  5E20              MOVS    R0, #0x5E ; '^'
  0803CCEC  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CCF0  1820              MOVS    R0, #0x18
  0803CCF2  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CCF6  0C20              MOVS    R0, #0xC
  0803CCF8  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CCFC  0720              MOVS    R0, #7
  0803CCFE  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CD02  0020              MOVS    R0, #0
  0803CD04  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CD08  0520              MOVS    R0, #5
  0803CD0A  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CD0E  0FF2AC10          ADR.W   R0, aRpt_0; "RPT:"  ; XREF OUT: 0x0803CEBC:aRpt_0
  0803CD12  0590              STR     R0, [SP,#0x50+var_3C]
  0803CD14  0022              MOVS    R2, #0
  0803CD16  04A9              ADD     R1, SP, #0x50+var_40
  0803CD18  02A8              ADD     R0, SP, #0x50+var_48
  0803CD1A  FDF75BFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803CD1E  2920              MOVS    R0, #0x29 ; ')'
  0803CD20  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CD24  5E20              MOVS    R0, #0x5E ; '^'
  0803CD26  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CD2A  7820              MOVS    R0, #0x78 ; 'x'
  0803CD2C  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CD30  0C20              MOVS    R0, #0xC
  0803CD32  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CD36  0020              MOVS    R0, #0
  0803CD38  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CD3C  94F87600          LDRB.W  R0, [R4,#(byte_200010BA - 0x20001044)]  ; XREF OUT: 0x200010BA:byte_200010BA
  0803CD40  40B1              CBZ     R0, loc_803CD54  ; XREF OUT: 0x0803CD54:loc_803CD54
  0803CD42  0320              MOVS    R0, #3
  0803CD44  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CD48  0D20              MOVS    R0, #0xD
  0803CD4A  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CD4E  04F28900          ADDW    R0, R4, #0x89
  0803CD52  08E0              B       loc_803CD66  ; XREF OUT: 0x0803CD66:loc_803CD66
loc_803CD54:
  ; XREF IN: 0x0803CD40(Code_Near_Jump)
  0803CD54  9DF80E00          LDRB.W  R0, [SP,#0x50+var_42]
  0803CD58  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CD5C  1220              MOVS    R0, #0x12
  0803CD5E  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CD62  04F27700          ADDW    R0, R4, #0x77 ; 'w'
loc_803CD66:
  ; XREF IN: 0x0803CD52(Code_Near_Jump)
  0803CD66  0590              STR     R0, [SP,#0x50+var_3C]
  0803CD68  03A8              ADD     R0, SP, #0x50+var_44
  0803CD6A  0190              STR     R0, [SP,#0x50+var_4C]
  0803CD6C  0DF10D00          ADD.W   R0, SP, #0x50+var_44+1
  0803CD70  0090              STR     R0, [SP,#0x50+var_50]
  0803CD72  9DF80A30          LDRB.W  R3, [SP,#0x50+var_46]
  0803CD76  04AA              ADD     R2, SP, #0x50+var_40
  0803CD78  0221              MOVS    R1, #2
  0803CD7A  0020              MOVS    R0, #0
  0803CD7C  01F0BAFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803CD80  9DF80C00          LDRB.W  R0, [SP,#0x50+var_44]
  0803CD84  0090              STR     R0, [SP,#0x50+var_50]
  0803CD86  9DF80D30          LDRB.W  R3, [SP,#0x50+var_44+1]
  0803CD8A  0022              MOVS    R2, #0
  0803CD8C  04A9              ADD     R1, SP, #0x50+var_40
  0803CD8E  02A8              ADD     R0, SP, #0x50+var_48
  0803CD90  FDF765FC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803CD94  39E0              B       loc_803CE0A  ; XREF OUT: 0x0803CE0A:loc_803CE0A
loc_803CD96:
  ; XREF IN: 0x0803CCE0(Code_Near_Jump)
  0803CD96  0F20              MOVS    R0, #0xF
  0803CD98  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CD9C  5E20              MOVS    R0, #0x5E ; '^'
  0803CD9E  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CDA2  1820              MOVS    R0, #0x18
  0803CDA4  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CDA8  0C20              MOVS    R0, #0xC
  0803CDAA  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CDAE  0720              MOVS    R0, #7
  0803CDB0  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CDB4  0020              MOVS    R0, #0
  0803CDB6  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CDBA  0520              MOVS    R0, #5
  0803CDBC  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CDC0  0FF20010          ADR.W   R0, aFrq; "FRQ:"  ; XREF OUT: 0x0803CEC4:aFrq
  0803CDC4  0590              STR     R0, [SP,#0x50+var_3C]
  0803CDC6  0022              MOVS    R2, #0
  0803CDC8  04A9              ADD     R1, SP, #0x50+var_40
  0803CDCA  02A8              ADD     R0, SP, #0x50+var_48
  0803CDCC  FDF702FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803CDD0  2920              MOVS    R0, #0x29 ; ')'
  0803CDD2  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CDD6  5E20              MOVS    R0, #0x5E ; '^'
  0803CDD8  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CDDC  4820              MOVS    R0, #0x48 ; 'H'
  0803CDDE  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CDE2  0C20              MOVS    R0, #0xC
  0803CDE4  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CDE8  0320              MOVS    R0, #3
  0803CDEA  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CDEE  0220              MOVS    R0, #2
  0803CDF0  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CDF4  0A20              MOVS    R0, #0xA
  0803CDF6  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CDFA  04F29600          ADDW    R0, R4, #0x96
  0803CDFE  0590              STR     R0, [SP,#0x50+var_3C]
  0803CE00  0022              MOVS    R2, #0
  0803CE02  04A9              ADD     R1, SP, #0x50+var_40
  0803CE04  02A8              ADD     R0, SP, #0x50+var_48
  0803CE06  FDF7E5FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803CE0A:
  ; XREF IN: 0x0803CCE2(Code_Near_Jump), 0x0803CD94(Code_Near_Jump)
  0803CE0A  0F20              MOVS    R0, #0xF
  0803CE0C  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CE10  3F20              MOVS    R0, #0x3F ; '?'
  0803CE12  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CE16  9020              MOVS    R0, #0x90
  0803CE18  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CE1C  0C20              MOVS    R0, #0xC
  0803CE1E  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CE22  0020              MOVS    R0, #0
  0803CE24  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CE28  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803CE2A  0006              LSLS    R0, R0, #0x18
  0803CE2C  54BF              ITE PL
  0803CE2E  0320              MOVPL   R0, #3
  0803CE30  0620              MOVMI   R0, #6
  0803CE32  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CE36  04F2A005          ADDW    R5, R4, #0xA0
  0803CE3A  1421              MOVS    R1, #0x14
  0803CE3C  2846              MOV     R0, R5
  0803CE3E  F2F773FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803CE42  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CE46  0595              STR     R5, [SP,#0x50+var_3C]
  0803CE48  0123              MOVS    R3, #1
  0803CE4A  0222              MOVS    R2, #2
  0803CE4C  04A9              ADD     R1, SP, #0x50+var_40
  0803CE4E  02A8              ADD     R0, SP, #0x50+var_48
  0803CE50  FDF78BFC          BL      sub_803A76A  ; XREF OUT: 0x0803A76A:sub_803A76A
  0803CE54  0F20              MOVS    R0, #0xF
  0803CE56  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803CE5A  7120              MOVS    R0, #0x71 ; 'q'
  0803CE5C  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803CE60  8220              MOVS    R0, #0x82
  0803CE62  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803CE66  0C20              MOVS    R0, #0xC
  0803CE68  8DF80B00          STRB.W  R0, [SP,#0x50+var_46+1]
  0803CE6C  0320              MOVS    R0, #3
  0803CE6E  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803CE72  0020              MOVS    R0, #0
  0803CE74  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803CE78  1220              MOVS    R0, #0x12
  0803CE7A  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803CE7E  04F2B400          ADDW    R0, R4, #0xB4
  0803CE82  0590              STR     R0, [SP,#0x50+var_3C]
  0803CE84  0022              MOVS    R2, #0
  0803CE86  04A9              ADD     R1, SP, #0x50+var_40
  0803CE88  02A8              ADD     R0, SP, #0x50+var_48
  0803CE8A  FDF7A3FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803CE8E  10B0              ADD     SP, SP, #0x40 ; '@'
  0803CE90  70BD              POP     {R4-R6,PC}
