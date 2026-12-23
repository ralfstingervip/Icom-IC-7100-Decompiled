; ============================================================================
; Function: sub_80587A8
; Address:  0x080587A8 - 0x08058B56 (size=942 bytes, chunks=1)
; Callees (12):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x0803060C (sub_803060C) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803ADA8 (sub_803ADA8) [Code_Near_Call]
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0802EE58 (sub_802EE58) [Code_Near_Call]
;   -> 0x0803C10E (sub_803C10E) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
; Strings referenced (2):
;   0x08058B58: 'SSBD'
;   0x08058B60: 'RTTY'
; ============================================================================

sub_80587A8:
  ; XREF IN: 0x08040884(Data_Offset)
  080587A8  70B5              PUSH    {R4-R6,LR}
  080587AA  90B0              SUB     SP, SP, #0x40
  080587AC  0521              MOVS    R1, #5
  080587AE  07A8              ADD     R0, SP, #0x50+var_34
  080587B0  D7F74AFF          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  080587B4  2022              MOVS    R2, #0x20 ; ' '
  080587B6  0321              MOVS    R1, #3
  080587B8  06A8              ADD     R0, SP, #0x50+var_38
  080587BA  D7F727FF          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  080587BE  C822              MOVS    R2, #0xC8
  080587C0  5821              MOVS    R1, #0x58 ; 'X'
  080587C2  0020              MOVS    R0, #0
  080587C4  D6F772FB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080587C8  DFF8FC4A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080592C8:off_80592C8, 0x20001044:unk_20001044
  080587CC  04F2B205          ADDW    R5, R4, #0xB2
  080587D0  A879              LDRB    R0, [R5,#(byte_200010FC - 0x200010F6)]  ; XREF OUT: 0x200010FC:byte_200010FC
  080587D2  8DF82800          STRB.W  R0, [SP,#0x50+var_28]
  080587D6  0AA8              ADD     R0, SP, #0x50+var_28
  080587D8  E979              LDRB    R1, [R5,#(byte_200010FD - 0x200010F6)]  ; XREF OUT: 0x200010FD:byte_200010FD
  080587DA  4170              STRB    R1, [R0,#1]
  080587DC  297A              LDRB    R1, [R5,#(byte_200010FE - 0x200010F6)]  ; XREF OUT: 0x200010FE:byte_200010FE
  080587DE  8170              STRB    R1, [R0,#2]
  080587E0  687A              LDRB    R0, [R5,#(byte_200010FF - 0x200010F6)]  ; XREF OUT: 0x200010FF:byte_200010FF
  080587E2  8DF81500          STRB.W  R0, [SP,#0x50+var_3B]
  080587E6  DFF8E46A          LDR.W   R6, =0x802EE8C  ; XREF OUT: 0x080592CC:dword_80592CC
  080587EA  0023              MOVS    R3, #0
  080587EC  3246              MOV     R2, R6
  080587EE  5B21              MOVS    R1, #0x5B ; '['
  080587F0  0720              MOVS    R0, #7
  080587F2  E3F741FC          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  080587F6  2420              MOVS    R0, #0x24 ; '$'
  080587F8  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  080587FC  5B20              MOVS    R0, #0x5B ; '['
  080587FE  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  08058802  1220              MOVS    R0, #0x12
  08058804  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  08058808  0220              MOVS    R0, #2
  0805880A  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0805880E  0320              MOVS    R0, #3
  08058810  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  08058814  0AA8              ADD     R0, SP, #0x50+var_28
  08058816  0390              STR     R0, [SP,#0x50+var_44]
  08058818  0321              MOVS    R1, #3
  0805881A  D7F714FC          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0805881E  0220              MOVS    R0, #2
  08058820  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  08058824  0020              MOVS    R0, #0
  08058826  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  0805882A  0022              MOVS    R2, #0
  0805882C  02A9              ADD     R1, SP, #0x50+var_48
  0805882E  01A8              ADD     R0, SP, #0x50+var_4C
  08058830  E1F7D0FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058834  3620              MOVS    R0, #0x36 ; '6'
  08058836  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  0805883A  5B20              MOVS    R0, #0x5B ; '['
  0805883C  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  08058840  0520              MOVS    R0, #5
  08058842  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  08058846  0220              MOVS    R0, #2
  08058848  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0805884C  0120              MOVS    R0, #1
  0805884E  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  08058852  0DF11500          ADD.W   R0, SP, #0x50+var_3B
  08058856  0390              STR     R0, [SP,#0x50+var_44]
  08058858  0121              MOVS    R1, #1
  0805885A  D7F7F4FB          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0805885E  0020              MOVS    R0, #0
  08058860  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  08058864  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  08058868  0246              MOV     R2, R0
  0805886A  02A9              ADD     R1, SP, #0x50+var_48
  0805886C  01A8              ADD     R0, SP, #0x50+var_4C
  0805886E  E1F7B1FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058872  A87A              LDRB    R0, [R5,#(byte_20001100 - 0x200010F6)]  ; XREF OUT: 0x20001100:byte_20001100
  08058874  8DF81700          STRB.W  R0, [SP,#0x50+var_39]
  08058878  E87A              LDRB    R0, [R5,#(byte_20001101 - 0x200010F6)]  ; XREF OUT: 0x20001101:byte_20001101
  0805887A  8DF82C00          STRB.W  R0, [SP,#0x50+var_24]
  0805887E  0BA8              ADD     R0, SP, #0x50+var_24
  08058880  297B              LDRB    R1, [R5,#(byte_20001102 - 0x200010F6)]  ; XREF OUT: 0x20001102:byte_20001102
  08058882  4170              STRB    R1, [R0,#1]
  08058884  697B              LDRB    R1, [R5,#(byte_20001103 - 0x200010F6)]  ; XREF OUT: 0x20001103:byte_20001103
  08058886  8170              STRB    R1, [R0,#2]
  08058888  A87B              LDRB    R0, [R5,#(byte_20001104 - 0x200010F6)]  ; XREF OUT: 0x20001104:byte_20001104
  0805888A  8DF81600          STRB.W  R0, [SP,#0x50+var_3A]
  0805888E  0023              MOVS    R3, #0
  08058890  06F10802          ADD.W   R2, R6, #8
  08058894  6621              MOVS    R1, #0x66 ; 'f'
  08058896  0720              MOVS    R0, #7
  08058898  E3F7EEFB          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  0805889C  1E20              MOVS    R0, #0x1E
  0805889E  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  080588A2  6620              MOVS    R0, #0x66 ; 'f'
  080588A4  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  080588A8  0520              MOVS    R0, #5
  080588AA  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  080588AE  0220              MOVS    R0, #2
  080588B0  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  080588B4  0120              MOVS    R0, #1
  080588B6  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  080588BA  0DF11700          ADD.W   R0, SP, #0x50+var_39
  080588BE  0390              STR     R0, [SP,#0x50+var_44]
  080588C0  0121              MOVS    R1, #1
  080588C2  D7F7C0FB          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  080588C6  0020              MOVS    R0, #0
  080588C8  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  080588CC  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  080588D0  0246              MOV     R2, R0
  080588D2  02A9              ADD     R1, SP, #0x50+var_48
  080588D4  01A8              ADD     R0, SP, #0x50+var_4C
  080588D6  E1F77DFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080588DA  2420              MOVS    R0, #0x24 ; '$'
  080588DC  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  080588E0  6620              MOVS    R0, #0x66 ; 'f'
  080588E2  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  080588E6  1220              MOVS    R0, #0x12
  080588E8  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  080588EC  0220              MOVS    R0, #2
  080588EE  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  080588F2  0320              MOVS    R0, #3
  080588F4  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  080588F8  0BA8              ADD     R0, SP, #0x50+var_24
  080588FA  0390              STR     R0, [SP,#0x50+var_44]
  080588FC  0321              MOVS    R1, #3
  080588FE  D7F7A2FB          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08058902  0220              MOVS    R0, #2
  08058904  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  08058908  0020              MOVS    R0, #0
  0805890A  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  0805890E  0246              MOV     R2, R0
  08058910  02A9              ADD     R1, SP, #0x50+var_48
  08058912  01A8              ADD     R0, SP, #0x50+var_4C
  08058914  E1F75EFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058918  3620              MOVS    R0, #0x36 ; '6'
  0805891A  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  0805891E  6620              MOVS    R0, #0x66 ; 'f'
  08058920  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  08058924  0520              MOVS    R0, #5
  08058926  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  0805892A  0220              MOVS    R0, #2
  0805892C  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  08058930  0120              MOVS    R0, #1
  08058932  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  08058936  0DF11600          ADD.W   R0, SP, #0x50+var_3A
  0805893A  0390              STR     R0, [SP,#0x50+var_44]
  0805893C  0121              MOVS    R1, #1
  0805893E  D7F782FB          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08058942  0020              MOVS    R0, #0
  08058944  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  08058948  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  0805894C  0246              MOV     R2, R0
  0805894E  02A9              ADD     R1, SP, #0x50+var_48
  08058950  01A8              ADD     R0, SP, #0x50+var_4C
  08058952  E1F73FFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058956  6878              LDRB    R0, [R5,#(byte_200010F7 - 0x200010F6)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08058958  8109              LSRS    R1, R0, #6
  0805895A  9DF83020          LDRB.W  R2, [SP,#0x50+var_20]
  0805895E  61F38612          BFI.W   R2, R1, #6, #1
  08058962  8DF83020          STRB.W  R2, [SP,#0x50+var_20]
  08058966  4109              LSRS    R1, R0, #5
  08058968  61F34512          BFI.W   R2, R1, #5, #1
  0805896C  8DF83020          STRB.W  R2, [SP,#0x50+var_20]
  08058970  0109              LSRS    R1, R0, #4
  08058972  61F30412          BFI.W   R2, R1, #4, #1
  08058976  8DF83020          STRB.W  R2, [SP,#0x50+var_20]
  0805897A  A978              LDRB    R1, [R5,#(byte_200010F8 - 0x200010F6)]  ; XREF OUT: 0x200010F8:byte_200010F8
  0805897C  8DF83110          STRB.W  R1, [SP,#0x50+var_1F]
  08058980  E978              LDRB    R1, [R5,#(byte_200010F9 - 0x200010F6)]  ; XREF OUT: 0x200010F9:byte_200010F9
  08058982  8DF83210          STRB.W  R1, [SP,#0x50+var_1E]
  08058986  2979              LDRB    R1, [R5,#(byte_200010FA - 0x200010F6)]  ; XREF OUT: 0x200010FA:byte_200010FA
  08058988  8DF83310          STRB.W  R1, [SP,#0x50+var_1D]
  0805898C  6979              LDRB    R1, [R5,#(byte_200010FB - 0x200010F6)]  ; XREF OUT: 0x200010FB:byte_200010FB
  0805898E  8DF83410          STRB.W  R1, [SP,#0x50+var_1C]
  08058992  C009              LSRS    R0, R0, #7
  08058994  9DF83010          LDRB.W  R1, [SP,#0x50+var_20]
  08058998  60F3C711          BFI.W   R1, R0, #7, #1
  0805899C  8DF83010          STRB.W  R1, [SP,#0x50+var_20]
  080589A0  6320              MOVS    R0, #0x63 ; 'c'
  080589A2  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  080589A6  6E20              MOVS    R0, #0x6E ; 'n'
  080589A8  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  080589AC  0CA9              ADD     R1, SP, #0x50+var_20
  080589AE  01A8              ADD     R0, SP, #0x50+var_4C
  080589B0  E2F7FAF9          BL      sub_803ADA8  ; XREF OUT: 0x0803ADA8:sub_803ADA8
  080589B4  94F8B200          LDRB.W  R0, [R4,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080589B8  4009              LSRS    R0, R0, #5
  080589BA  0628              CMP     R0, #6; switch 7 cases
  080589BC  1DD8              BHI     def_80589BE; jumptable 080589BE default case  ; XREF OUT: 0x080589FA:def_80589BE
  080589BE  DFE800F0          TBB.W   [PC,R0]; switch jump  ; XREF OUT: 0x080589CA:loc_80589CA, 0x080589CE:loc_80589CE, 0x080589D6:loc_80589D6, 0x080589DC:loc_80589DC
jpt_80589BE:
  080589C2  04                DCB 4; jump table for switch statement
  080589C3  06                DCB 6
  080589C4  0A                DCB 0xA
  080589C5  0D                DCB 0xD
  080589C6  11                DCB 0x11
  080589C7  14                DCB 0x14
  080589C8  17                DCB 0x17
  080589C9  00                ALIGN 2
loc_80589CA:
  ; XREF IN: 0x080589BE(Code_Near_Jump)
  080589CA  AEA0              ADR     R0, loc_8058C84; jumptable 080589BE case 0  ; XREF OUT: 0x08058C84:loc_8058C84
  080589CC  11E0              B       loc_80589F2  ; XREF OUT: 0x080589F2:loc_80589F2
loc_80589CE:
  ; XREF IN: 0x080589BE(Code_Near_Jump)
  080589CE  0522              MOVS    R2, #5; jumptable 080589BE case 1
  080589D0  0FF28411          ADR.W   R1, aSsbd; "SSBD"  ; XREF OUT: 0x08058B58:aSsbd
  080589D4  13E0              B       loc_80589FE  ; XREF OUT: 0x080589FE:loc_80589FE
loc_80589D6:
  ; XREF IN: 0x080589BE(Code_Near_Jump)
  080589D6  0322              MOVS    R2, #3; jumptable 080589BE case 2
  080589D8  ABA1              ADR     R1, loc_8058C88  ; XREF OUT: 0x08058C88:loc_8058C88
  080589DA  10E0              B       loc_80589FE  ; XREF OUT: 0x080589FE:loc_80589FE
loc_80589DC:
  ; XREF IN: 0x080589BE(Code_Near_Jump)
  080589DC  0522              MOVS    R2, #5; jumptable 080589BE case 3
  080589DE  0FF28011          ADR.W   R1, aRtty_0; "RTTY"  ; XREF OUT: 0x08058B60:aRtty_0
  080589E2  0CE0              B       loc_80589FE  ; XREF OUT: 0x080589FE:loc_80589FE
loc_80589E4:
  ; XREF IN: 0x080589BE(Code_Near_Jump)
  080589E4  0322              MOVS    R2, #3; jumptable 080589BE case 4
  080589E6  A9A1              ADR     R1, loc_8058C8C  ; XREF OUT: 0x08058C8C:loc_8058C8C
  080589E8  09E0              B       loc_80589FE  ; XREF OUT: 0x080589FE:loc_80589FE
loc_80589EA:
  ; XREF IN: 0x080589BE(Code_Near_Jump)
  080589EA  0322              MOVS    R2, #3; jumptable 080589BE case 5
  080589EC  A8A1              ADR     R1, loc_8058C90  ; XREF OUT: 0x08058C90:loc_8058C90
  080589EE  06E0              B       loc_80589FE  ; XREF OUT: 0x080589FE:loc_80589FE
loc_80589F0:
  ; XREF IN: 0x080589BE(Code_Near_Jump)
  080589F0  A8A0              ADR     R0, loc_8058C94; jumptable 080589BE case 6  ; XREF OUT: 0x08058C94:loc_8058C94
loc_80589F2:
  ; XREF IN: 0x080589CC(Code_Near_Jump)
  080589F2  07A9              ADD     R1, SP, #0x50+var_34
  080589F4  0268              LDR     R2, [R0]
  080589F6  0A60              STR     R2, [R1]
  080589F8  04E0              B       loc_8058A04  ; XREF OUT: 0x08058A04:loc_8058A04
def_80589BE:
  ; XREF IN: 0x080589BC(Code_Near_Jump)
  080589FA  0322              MOVS    R2, #3; jumptable 080589BE default case
  080589FC  A6A1              ADR     R1, loc_8058C98  ; XREF OUT: 0x08058C98:loc_8058C98
loc_80589FE:
  ; XREF IN: 0x080589D4(Code_Near_Jump), 0x080589DA(Code_Near_Jump), 0x080589E2(Code_Near_Jump), 0x080589E8(Code_Near_Jump), 0x080589EE(Code_Near_Jump)
  080589FE  07A8              ADD     R0, SP, #0x50+var_34
  08058A00  D7F752FE          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
loc_8058A04:
  ; XREF IN: 0x080589F8(Code_Near_Jump)
  08058A04  8820              MOVS    R0, #0x88
  08058A06  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  08058A0A  5B20              MOVS    R0, #0x5B ; '['
  08058A0C  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  08058A10  1820              MOVS    R0, #0x18
  08058A12  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  08058A16  0220              MOVS    R0, #2
  08058A18  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  08058A1C  07A8              ADD     R0, SP, #0x50+var_34
  08058A1E  D7F77DFE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08058A22  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  08058A26  07A8              ADD     R0, SP, #0x50+var_34
  08058A28  0390              STR     R0, [SP,#0x50+var_44]
  08058A2A  0220              MOVS    R0, #2
  08058A2C  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  08058A30  0022              MOVS    R2, #0
  08058A32  02A9              ADD     R1, SP, #0x50+var_48
  08058A34  01A8              ADD     R0, SP, #0x50+var_4C
  08058A36  E1F7CDFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058A3A  A020              MOVS    R0, #0xA0
  08058A3C  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  08058A40  5B20              MOVS    R0, #0x5B ; '['
  08058A42  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  08058A46  0C20              MOVS    R0, #0xC
  08058A48  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  08058A4C  0020              MOVS    R0, #0
  08058A4E  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  08058A52  0220              MOVS    R0, #2
  08058A54  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  08058A58  94F8B200          LDRB.W  R0, [R4,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08058A5C  C008              LSRS    R0, R0, #3
  08058A5E  00F00300          AND.W   R0, R0, #3
  08058A62  0128              CMP     R0, #1
  08058A64  04D0              BEQ     loc_8058A70  ; XREF OUT: 0x08058A70:loc_8058A70
  08058A66  15D3              BCC     loc_8058A94  ; XREF OUT: 0x08058A94:loc_8058A94
  08058A68  0328              CMP     R0, #3
  08058A6A  07D0              BEQ     loc_8058A7C  ; XREF OUT: 0x08058A7C:loc_8058A7C
  08058A6C  03D3              BCC     loc_8058A76  ; XREF OUT: 0x08058A76:loc_8058A76
  08058A6E  11E0              B       loc_8058A94  ; XREF OUT: 0x08058A94:loc_8058A94
loc_8058A70:
  ; XREF IN: 0x08058A64(Code_Near_Jump)
  08058A70  0322              MOVS    R2, #3
  08058A72  8AA1              ADR     R1, loc_8058C9C  ; XREF OUT: 0x08058C9C:loc_8058C9C
  08058A74  04E0              B       loc_8058A80  ; XREF OUT: 0x08058A80:loc_8058A80
loc_8058A76:
  ; XREF IN: 0x08058A6C(Code_Near_Jump)
  08058A76  0322              MOVS    R2, #3
  08058A78  89A1              ADR     R1, loc_8058CA0  ; XREF OUT: 0x08058CA0:loc_8058CA0
  08058A7A  01E0              B       loc_8058A80  ; XREF OUT: 0x08058A80:loc_8058A80
loc_8058A7C:
  ; XREF IN: 0x08058A6A(Code_Near_Jump)
  08058A7C  0322              MOVS    R2, #3
  08058A7E  89A1              ADR     R1, loc_8058CA4  ; XREF OUT: 0x08058CA4:loc_8058CA4
loc_8058A80:
  ; XREF IN: 0x08058A74(Code_Near_Jump), 0x08058A7A(Code_Near_Jump)
  08058A80  06A8              ADD     R0, SP, #0x50+var_38
  08058A82  D7F711FE          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  08058A86  06A8              ADD     R0, SP, #0x50+var_38
  08058A88  0390              STR     R0, [SP,#0x50+var_44]
  08058A8A  0022              MOVS    R2, #0
  08058A8C  02A9              ADD     R1, SP, #0x50+var_48
  08058A8E  01A8              ADD     R0, SP, #0x50+var_4C
  08058A90  E1F7A0FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8058A94:
  ; XREF IN: 0x08058A66(Code_Near_Jump), 0x08058A6E(Code_Near_Jump)
  08058A94  E87B              LDRB    R0, [R5,#(byte_20001105 - 0x200010F6)]  ; XREF OUT: 0x20001105:byte_20001105
  08058A96  8DF82400          STRB.W  R0, [SP,#0x50+var_2C]
  08058A9A  09A8              ADD     R0, SP, #0x50+var_2C
  08058A9C  297C              LDRB    R1, [R5,#(byte_20001106 - 0x200010F6)]  ; XREF OUT: 0x20001106:byte_20001106
  08058A9E  4170              STRB    R1, [R0,#1]
  08058AA0  697C              LDRB    R1, [R5,#(byte_20001107 - 0x200010F6)]  ; XREF OUT: 0x20001107:byte_20001107
  08058AA2  8170              STRB    R1, [R0,#2]
  08058AA4  A87C              LDRB    R0, [R5,#(byte_20001108 - 0x200010F6)]  ; XREF OUT: 0x20001108:byte_20001108
  08058AA6  8DF81400          STRB.W  R0, [SP,#0x50+var_3C]
  08058AAA  0023              MOVS    R3, #0
  08058AAC  3246              MOV     R2, R6
  08058AAE  5B21              MOVS    R1, #0x5B ; '['
  08058AB0  0720              MOVS    R0, #7
  08058AB2  E3F7E1FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08058AB6  8B20              MOVS    R0, #0x8B
  08058AB8  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  08058ABC  6620              MOVS    R0, #0x66 ; 'f'
  08058ABE  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  08058AC2  1220              MOVS    R0, #0x12
  08058AC4  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  08058AC8  0220              MOVS    R0, #2
  08058ACA  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  08058ACE  0320              MOVS    R0, #3
  08058AD0  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  08058AD4  09A8              ADD     R0, SP, #0x50+var_2C
  08058AD6  0390              STR     R0, [SP,#0x50+var_44]
  08058AD8  0321              MOVS    R1, #3
  08058ADA  D7F7B4FA          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08058ADE  0220              MOVS    R0, #2
  08058AE0  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  08058AE4  0020              MOVS    R0, #0
  08058AE6  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  08058AEA  0022              MOVS    R2, #0
  08058AEC  02A9              ADD     R1, SP, #0x50+var_48
  08058AEE  01A8              ADD     R0, SP, #0x50+var_4C
  08058AF0  E1F770FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058AF4  9D20              MOVS    R0, #0x9D
  08058AF6  8DF80400          STRB.W  R0, [SP,#0x50+var_4C]
  08058AFA  6620              MOVS    R0, #0x66 ; 'f'
  08058AFC  8DF80500          STRB.W  R0, [SP,#0x50+var_4B]
  08058B00  0020              MOVS    R0, #0
  08058B02  8DF80600          STRB.W  R0, [SP,#0x50+var_4A]
  08058B06  0220              MOVS    R0, #2
  08058B08  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  08058B0C  0120              MOVS    R0, #1
  08058B0E  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  08058B12  05A8              ADD     R0, SP, #0x50+var_3C
  08058B14  0390              STR     R0, [SP,#0x50+var_44]
  08058B16  0121              MOVS    R1, #1
  08058B18  D7F795FA          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08058B1C  0020              MOVS    R0, #0
  08058B1E  8DF81100          STRB.W  R0, [SP,#0x50+var_3F]
  08058B22  8DF81200          STRB.W  R0, [SP,#0x50+var_3E]
  08058B26  0246              MOV     R2, R0
  08058B28  02A9              ADD     R1, SP, #0x50+var_48
  08058B2A  01A8              ADD     R0, SP, #0x50+var_4C
  08058B2C  E1F752FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058B30  6521              MOVS    R1, #0x65 ; 'e'
  08058B32  AD20              MOVS    R0, #0xAD
  08058B34  D6F790F9          BL      sub_802EE58  ; XREF OUT: 0x0802EE58:sub_802EE58
  08058B38  E3F7E9FA          BL      sub_803C10E  ; XREF OUT: 0x0803C10E:sub_803C10E
  08058B3C  6878              LDRB    R0, [R5,#(byte_200010F7 - 0x200010F6)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08058B3E  4006              LSLS    R0, R0, #0x19
  08058B40  07D5              BPL     loc_8058B52  ; XREF OUT: 0x08058B52:loc_8058B52
  08058B42  0120              MOVS    R0, #1
  08058B44  0090              STR     R0, [SP,#0x50+var_50]
  08058B46  0923              MOVS    R3, #9
  08058B48  1922              MOVS    R2, #0x19
  08058B4A  6621              MOVS    R1, #0x66 ; 'f'
  08058B4C  8B20              MOVS    R0, #0x8B
  08058B4E  D7F74BF8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8058B52:
  ; XREF IN: 0x08058B40(Code_Near_Jump)
  08058B52  10B0              ADD     SP, SP, #0x40 ; '@'
  08058B54  70BD              POP     {R4-R6,PC}
