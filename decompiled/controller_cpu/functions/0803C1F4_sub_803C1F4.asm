; ============================================================================
; Function: sub_803C1F4
; Address:  0x0803C1F4 - 0x0803C6F2 (size=1278 bytes, chunks=1)
; Callers (1):
;   <- 0x0803BD76 (sub_803BD58) [Code_Near_Jump]
; Callees (46):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x08040F7C (sub_8040F7C) [Code_Near_Call]
;   -> 0x080410E0 (sub_80410E0) [Code_Near_Call]
;   -> 0x08041338 (sub_8041338) [Code_Near_Call]
;   -> 0x08041510 (sub_8041510) [Code_Near_Call]
;   -> 0x08041746 (sub_8041746) [Code_Near_Call]
;   -> 0x0804414C (sub_804414C) [Code_Near_Call]
;   -> 0x08041890 (sub_8041890) [Code_Near_Call]
;   -> 0x0804192E (sub_804192E) [Code_Near_Call]
;   -> 0x08041A7A (sub_8041A7A) [Code_Near_Call]
;   -> 0x08041B98 (sub_8041B98) [Code_Near_Call]
;   -> 0x08041C5C (sub_8041C5C) [Code_Near_Call]
;   -> 0x08041DFC (sub_8041DFC) [Code_Near_Call]
;   -> 0x08041E90 (sub_8041E90) [Code_Near_Call]
;   -> 0x0804205E (sub_804205E) [Code_Near_Call]
;   -> 0x080420DE (sub_80420DE) [Code_Near_Call]
;   -> 0x080421E0 (sub_80421E0) [Code_Near_Call]
;   -> 0x0804229C (sub_804229C) [Code_Near_Call]
;   -> 0x08042430 (sub_8042430) [Code_Near_Call]
;   -> 0x080425C8 (sub_80425C8) [Code_Near_Call]
;   -> 0x080427B6 (sub_80427B6) [Code_Near_Call]
;   -> 0x08044354 (sub_8044354) [Code_Near_Call]
;   -> 0x08042950 (sub_8042950) [Code_Near_Call]
;   -> 0x08042B58 (sub_8042B58) [Code_Near_Call]
;   -> 0x08042D42 (sub_8042D42) [Code_Near_Call]
;   -> 0x08042F78 (sub_8042F78) [Code_Near_Call]
;   -> 0x08043126 (sub_8043126) [Code_Near_Call]
;   -> 0x080432BE (sub_80432BE) [Code_Near_Call]
;   -> 0x080434A4 (sub_80434A4) [Code_Near_Call]
;   -> 0x08043688 (sub_8043688) [Code_Near_Call]
;   -> 0x08043710 (sub_8043710) [Code_Near_Call]
;   -> 0x08043764 (sub_8043764) [Code_Near_Call]
;   -> 0x080438FA (sub_80438FA) [Code_Near_Call]
;   -> 0x0804397C (sub_804397C) [Code_Near_Call]
;   -> 0x08043A00 (sub_8043A00) [Code_Near_Call]
;   -> 0x08043B1C (sub_8043B1C) [Code_Near_Call]
;   -> 0x08043CC4 (sub_8043CC4) [Code_Near_Call]
;   -> 0x08044514 (sub_8044514) [Code_Near_Call]
;   -> 0x0804463C (sub_804463C) [Code_Near_Call]
;   -> 0x08044718 (sub_8044718) [Code_Near_Call]
;   -> 0x08043F1C (sub_8043F1C) [Code_Near_Call]
;   -> 0x080448D4 (sub_80448D4) [Code_Near_Call]
;   -> 0x08044C6A (sub_8044C6A) [Code_Near_Call]
;   -> 0x08044CA8 (sub_8044CA8) [Code_Near_Call]
;   -> 0x08044D1A (sub_8044D1A) [Code_Near_Call]
; ============================================================================

sub_803C1F4:
  ; XREF IN: 0x0803BD76(Code_Near_Jump)
  0803C1F4  2DE9F04B          PUSH.W  {R4-R9,R11,LR}
  0803C1F8  84B0              SUB     SP, SP, #0x10
  0803C1FA  0446              MOV     R4, R0
  0803C1FC  0D46              MOV     R5, R1
  0803C1FE  9046              MOV     R8, R2
  0803C200  0020              MOVS    R0, #0
  0803C202  ADF80C00          STRH.W  R0, [SP,#0x30+var_24]
  0803C206  002C              CMP     R4, #0
  0803C208  18BF              IT NE
  0803C20A  B8F1000F          CMPNE.W R8, #0
  0803C20E  00F06D82          BEQ.W   loc_803C6EC  ; XREF OUT: 0x0803C6EC:loc_803C6EC
  0803C212  2621              MOVS    R1, #0x26 ; '&'
  0803C214  2046              MOV     R0, R4
  0803C216  FEF739F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803C21A  DFF83006          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0803C84C:off_803C84C, 0x20001044:unk_20001044
  0803C21E  90F82E00          LDRB.W  R0, [R0,#(byte_20001072 - 0x20001044)]  ; XREF OUT: 0x20001072:byte_20001072
  0803C222  70B1              CBZ     R0, loc_803C242  ; XREF OUT: 0x0803C242:loc_803C242
  0803C224  A278              LDRB    R2, [R4,#2]
  0803C226  2B21              MOVS    R1, #0x2B ; '+'
  0803C228  2078              LDRB    R0, [R4]
  0803C22A  F2F73FFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803C22E  A278              LDRB    R2, [R4,#2]
  0803C230  4721              MOVS    R1, #0x47 ; 'G'
  0803C232  2078              LDRB    R0, [R4]
  0803C234  F2F73AFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803C238  A278              LDRB    R2, [R4,#2]
  0803C23A  6321              MOVS    R1, #0x63 ; 'c'
  0803C23C  2078              LDRB    R0, [R4]
  0803C23E  F2F735FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
loc_803C242:
  ; XREF IN: 0x0803C222(Code_Near_Jump)
  0803C242  0027              MOVS    R7, #0
  0803C244  4646              MOV     R6, R8
  0803C246  4FF00F09          MOV.W   R9, #0xF
  0803C24A  DFF850BC          LDR.W   R11, =byte_20001F04  ; XREF OUT: 0x0803CE9C:off_803CE9C, 0x20001F04:byte_20001F04
loc_803C24E:
  ; XREF IN: 0x0803C6E8(Code_Near_Jump)
  0803C24E  84F80190          STRB.W  R9, [R4,#1]
  0803C252  0020              MOVS    R0, #0
  0803C254  8BF80900          STRB.W  R0, [R11,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0803C258  8BF80A00          STRB.W  R0, [R11,#(byte_20001F0E - 0x20001F04)]  ; XREF OUT: 0x20001F0E:byte_20001F0E
  0803C25C  002D              CMP     R5, #0
  0803C25E  0CBF              ITE EQ
  0803C260  0320              MOVEQ   R0, #3
  0803C262  0720              MOVNE   R0, #7
  0803C264  8BF80000          STRB.W  R0, [R11]  ; XREF OUT: 0x20001F04:byte_20001F04
  0803C268  FF20              MOVS    R0, #0xFF
  0803C26A  717A              LDRB    R1, [R6,#9]
  0803C26C  0129              CMP     R1, #1
  0803C26E  04D0              BEQ     loc_803C27A  ; XREF OUT: 0x0803C27A:loc_803C27A
  0803C270  35D3              BCC     loc_803C2DE  ; XREF OUT: 0x0803C2DE:loc_803C2DE
  0803C272  0329              CMP     R1, #3
  0803C274  23D0              BEQ     loc_803C2BE  ; XREF OUT: 0x0803C2BE:loc_803C2BE
  0803C276  10D3              BCC     loc_803C29A  ; XREF OUT: 0x0803C29A:loc_803C29A
  0803C278  31E0              B       loc_803C2DE  ; XREF OUT: 0x0803C2DE:loc_803C2DE
loc_803C27A:
  ; XREF IN: 0x0803C26E(Code_Near_Jump)
  0803C27A  B07A              LDRB    R0, [R6,#0xA]
  0803C27C  F27A              LDRB    R2, [R6,#0xB]
  0803C27E  00EB0223          ADD.W   R3, R0, R2,LSL#8
  0803C282  9BB2              UXTH    R3, R3
  0803C284  AD2B              CMP     R3, #0xAD
  0803C286  80F02982          BCS.W   def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
  0803C28A  00EB0220          ADD.W   R0, R0, R2,LSL#8
  0803C28E  00EB8002          ADD.W   R2, R0, R0,LSL#2
  0803C292  9000              LSLS    R0, R2, #2
  0803C294  DFF8082C          LDR.W   R2, =unk_805B75C  ; XREF OUT: 0x0803CEA0:off_803CEA0, 0x0805B75C:unk_805B75C
  0803C298  20E0              B       loc_803C2DC  ; XREF OUT: 0x0803C2DC:loc_803C2DC
loc_803C29A:
  ; XREF IN: 0x0803C276(Code_Near_Jump)
  0803C29A  B07A              LDRB    R0, [R6,#0xA]
  0803C29C  F27A              LDRB    R2, [R6,#0xB]
  0803C29E  00EB0223          ADD.W   R3, R0, R2,LSL#8
  0803C2A2  4FF4827C          MOV.W   R12, #0x104
  0803C2A6  9BB2              UXTH    R3, R3
  0803C2A8  6345              CMP     R3, R12
  0803C2AA  80F01782          BCS.W   def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
  0803C2AE  00EB0220          ADD.W   R0, R0, R2,LSL#8
  0803C2B2  DFF8F02B          LDR.W   R2, =unk_80559A4  ; XREF OUT: 0x0803CEA4:off_803CEA4, 0x080559A4:unk_80559A4
  0803C2B6  02EB4010          ADD.W   R0, R2, R0,LSL#5
  0803C2BA  4079              LDRB    R0, [R0,#5]
  0803C2BC  0FE0              B       loc_803C2DE  ; XREF OUT: 0x0803C2DE:loc_803C2DE
loc_803C2BE:
  ; XREF IN: 0x0803C274(Code_Near_Jump)
  0803C2BE  B07A              LDRB    R0, [R6,#0xA]
  0803C2C0  F27A              LDRB    R2, [R6,#0xB]
  0803C2C2  00EB0223          ADD.W   R3, R0, R2,LSL#8
  0803C2C6  9BB2              UXTH    R3, R3
  0803C2C8  422B              CMP     R3, #0x42 ; 'B'
  0803C2CA  80F00782          BCS.W   def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
  0803C2CE  00EB0220          ADD.W   R0, R0, R2,LSL#8
  0803C2D2  00EB4002          ADD.W   R2, R0, R0,LSL#1
  0803C2D6  9000              LSLS    R0, R2, #2
  0803C2D8  DFF8CC2B          LDR.W   R2, =unk_8065844  ; XREF OUT: 0x0803CEA8:off_803CEA8, 0x08065844:unk_8065844
loc_803C2DC:
  ; XREF IN: 0x0803C298(Code_Near_Jump)
  0803C2DC  805C              LDRB    R0, [R0,R2]
loc_803C2DE:
  ; XREF IN: 0x0803C270(Code_Near_Jump), 0x0803C278(Code_Near_Jump), 0x0803C2BC(Code_Near_Jump)
  0803C2DE  2B28              CMP     R0, #0x2B ; '+'; switch 44 cases
  0803C2E0  00F2FC81          BHI.W   def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
  0803C2E4  DFE810F0          TBH.W   [PC,R0,LSL#1]; switch jump  ; XREF OUT: 0x0803C340:loc_803C340, 0x0803C358:loc_803C358, 0x0803C370:loc_803C370, 0x0803C388:loc_803C388
jpt_803C2E4:
  0803C2E8  2C00              DCW 0x2C; jump table for switch statement
  0803C2EA  3800              DCW 0x38
  0803C2EC  6300              DCW 0x63
  0803C2EE  4400              DCW 0x44
  0803C2F0  5000              DCW 0x50
  0803C2F2  5C00              DCW 0x5C
  0803C2F4  6F00              DCW 0x6F
  0803C2F6  7900              DCW 0x79
  0803C2F8  8300              DCW 0x83
  0803C2FA  8D00              DCW 0x8D
  0803C2FC  9700              DCW 0x97
  0803C2FE  A300              DCW 0xA3
  0803C300  AD00              DCW 0xAD
  0803C302  B900              DCW 0xB9
  0803C304  BF00              DCW 0xBF
  0803C306  C900              DCW 0xC9
  0803C308  CF00              DCW 0xCF
  0803C30A  DB00              DCW 0xDB
  0803C30C  E700              DCW 0xE7
  0803C30E  F300              DCW 0xF3
  0803C310  FF00              DCW 0xFF
  0803C312  0B01              DCW 0x10B
  0803C314  1701              DCW 0x117
  0803C316  2F01              DCW 0x12F
  0803C318  2301              DCW 0x123
  0803C31A  B501              DCW 0x1B5
  0803C31C  3B01              DCW 0x13B
  0803C31E  4501              DCW 0x145
  0803C320  4B01              DCW 0x14B
  0803C322  8B01              DCW 0x18B
  0803C324  5701              DCW 0x157
  0803C326  6101              DCW 0x161
  0803C328  6B01              DCW 0x16B
  0803C32A  7501              DCW 0x175
  0803C32C  7B01              DCW 0x17B
  0803C32E  8101              DCW 0x181
  0803C330  9701              DCW 0x197
  0803C332  A301              DCW 0x1A3
  0803C334  A901              DCW 0x1A9
  0803C336  C101              DCW 0x1C1
  0803C338  CD01              DCW 0x1CD
  0803C33A  F001              DCW 0x1F0
  0803C33C  D901              DCW 0x1D9
  0803C33E  E501              DCW 0x1E5
loc_803C340:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C340  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 0
  0803C342  0290              STR     R0, [SP,#0x30+var_28]
  0803C344  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C348  0190              STR     R0, [SP,#0x30+var_2C]
  0803C34A  0095              STR     R5, [SP,#0x30+var_30]
  0803C34C  3B46              MOV     R3, R7
  0803C34E  2246              MOV     R2, R4
  0803C350  4046              MOV     R0, R8
  0803C352  04F013FE          BL      sub_8040F7C  ; XREF OUT: 0x08040F7C:sub_8040F7C
  0803C356  C1E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C358:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C358  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 1
  0803C35A  0290              STR     R0, [SP,#0x30+var_28]
  0803C35C  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C360  0190              STR     R0, [SP,#0x30+var_2C]
  0803C362  0095              STR     R5, [SP,#0x30+var_30]
  0803C364  3B46              MOV     R3, R7
  0803C366  2246              MOV     R2, R4
  0803C368  4046              MOV     R0, R8
  0803C36A  04F0B9FE          BL      sub_80410E0  ; XREF OUT: 0x080410E0:sub_80410E0
  0803C36E  B5E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C370:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C370  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 3
  0803C372  0290              STR     R0, [SP,#0x30+var_28]
  0803C374  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C378  0190              STR     R0, [SP,#0x30+var_2C]
  0803C37A  0095              STR     R5, [SP,#0x30+var_30]
  0803C37C  3B46              MOV     R3, R7
  0803C37E  2246              MOV     R2, R4
  0803C380  4046              MOV     R0, R8
  0803C382  04F0D9FF          BL      sub_8041338  ; XREF OUT: 0x08041338:sub_8041338
  0803C386  A9E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C388:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C388  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 4
  0803C38A  0290              STR     R0, [SP,#0x30+var_28]
  0803C38C  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C390  0190              STR     R0, [SP,#0x30+var_2C]
  0803C392  0095              STR     R5, [SP,#0x30+var_30]
  0803C394  3B46              MOV     R3, R7
  0803C396  2246              MOV     R2, R4
  0803C398  4046              MOV     R0, R8
  0803C39A  05F0B9F8          BL      sub_8041510  ; XREF OUT: 0x08041510:sub_8041510
  0803C39E  9DE1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C3A0:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C3A0  0095              STR     R5, [SP,#0x30+var_30]; jumptable 0803C2E4 case 5
  0803C3A2  3B46              MOV     R3, R7
  0803C3A4  2246              MOV     R2, R4
  0803C3A6  4046              MOV     R0, R8
  0803C3A8  05F0CDF9          BL      sub_8041746  ; XREF OUT: 0x08041746:sub_8041746
  0803C3AC  96E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C3AE:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C3AE  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 2
  0803C3B0  0190              STR     R0, [SP,#0x30+var_2C]
  0803C3B2  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C3B6  0090              STR     R0, [SP,#0x30+var_30]
  0803C3B8  2B46              MOV     R3, R5
  0803C3BA  3A46              MOV     R2, R7
  0803C3BC  2146              MOV     R1, R4
  0803C3BE  4046              MOV     R0, R8
  0803C3C0  07F0C4FE          BL      sub_804414C  ; XREF OUT: 0x0804414C:sub_804414C
  0803C3C4  8AE1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C3C6:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C3C6  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 6
  0803C3C8  0090              STR     R0, [SP,#0x30+var_30]
  0803C3CA  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C3CE  3A46              MOV     R2, R7
  0803C3D0  2146              MOV     R1, R4
  0803C3D2  4046              MOV     R0, R8
  0803C3D4  05F05CFA          BL      sub_8041890  ; XREF OUT: 0x08041890:sub_8041890
  0803C3D8  80E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C3DA:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C3DA  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 7
  0803C3DC  0090              STR     R0, [SP,#0x30+var_30]
  0803C3DE  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C3E2  3A46              MOV     R2, R7
  0803C3E4  2146              MOV     R1, R4
  0803C3E6  4046              MOV     R0, R8
  0803C3E8  05F0A1FA          BL      sub_804192E  ; XREF OUT: 0x0804192E:sub_804192E
  0803C3EC  76E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C3EE:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C3EE  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 8
  0803C3F0  0090              STR     R0, [SP,#0x30+var_30]
  0803C3F2  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C3F6  3A46              MOV     R2, R7
  0803C3F8  2146              MOV     R1, R4
  0803C3FA  4046              MOV     R0, R8
  0803C3FC  05F03DFB          BL      sub_8041A7A  ; XREF OUT: 0x08041A7A:sub_8041A7A
  0803C400  6CE1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C402:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C402  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 9
  0803C404  0090              STR     R0, [SP,#0x30+var_30]
  0803C406  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C40A  3A46              MOV     R2, R7
  0803C40C  2146              MOV     R1, R4
  0803C40E  4046              MOV     R0, R8
  0803C410  05F0C2FB          BL      sub_8041B98  ; XREF OUT: 0x08041B98:sub_8041B98
  0803C414  62E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C416:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C416  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 10
  0803C418  0290              STR     R0, [SP,#0x30+var_28]
  0803C41A  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C41E  0190              STR     R0, [SP,#0x30+var_2C]
  0803C420  0095              STR     R5, [SP,#0x30+var_30]
  0803C422  3B46              MOV     R3, R7
  0803C424  2246              MOV     R2, R4
  0803C426  4046              MOV     R0, R8
  0803C428  05F018FC          BL      sub_8041C5C  ; XREF OUT: 0x08041C5C:sub_8041C5C
  0803C42C  56E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C42E:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C42E  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 11
  0803C430  0090              STR     R0, [SP,#0x30+var_30]
  0803C432  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C436  3A46              MOV     R2, R7
  0803C438  2146              MOV     R1, R4
  0803C43A  4046              MOV     R0, R8
  0803C43C  05F0DEFC          BL      sub_8041DFC  ; XREF OUT: 0x08041DFC:sub_8041DFC
  0803C440  4CE1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C442:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C442  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 12
  0803C444  0290              STR     R0, [SP,#0x30+var_28]
  0803C446  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C44A  0190              STR     R0, [SP,#0x30+var_2C]
  0803C44C  0095              STR     R5, [SP,#0x30+var_30]
  0803C44E  3B46              MOV     R3, R7
  0803C450  2246              MOV     R2, R4
  0803C452  4046              MOV     R0, R8
  0803C454  05F01CFD          BL      sub_8041E90  ; XREF OUT: 0x08041E90:sub_8041E90
  0803C458  40E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C45A:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C45A  3A46              MOV     R2, R7; jumptable 0803C2E4 case 13
  0803C45C  2146              MOV     R1, R4
  0803C45E  4046              MOV     R0, R8
  0803C460  05F0FDFD          BL      sub_804205E  ; XREF OUT: 0x0804205E:sub_804205E
  0803C464  3AE1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C466:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C466  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 14
  0803C468  0090              STR     R0, [SP,#0x30+var_30]
  0803C46A  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C46E  3A46              MOV     R2, R7
  0803C470  2146              MOV     R1, R4
  0803C472  4046              MOV     R0, R8
  0803C474  05F033FE          BL      sub_80420DE  ; XREF OUT: 0x080420DE:sub_80420DE
  0803C478  30E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C47A:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C47A  3A46              MOV     R2, R7; jumptable 0803C2E4 case 15
  0803C47C  2146              MOV     R1, R4
  0803C47E  4046              MOV     R0, R8
  0803C480  05F0AEFE          BL      sub_80421E0  ; XREF OUT: 0x080421E0:sub_80421E0
  0803C484  2AE1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C486:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C486  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 16
  0803C488  0290              STR     R0, [SP,#0x30+var_28]
  0803C48A  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C48E  0190              STR     R0, [SP,#0x30+var_2C]
  0803C490  0095              STR     R5, [SP,#0x30+var_30]
  0803C492  3B46              MOV     R3, R7
  0803C494  2246              MOV     R2, R4
  0803C496  4046              MOV     R0, R8
  0803C498  05F000FF          BL      sub_804229C  ; XREF OUT: 0x0804229C:sub_804229C
  0803C49C  1EE1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C49E:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C49E  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 17
  0803C4A0  0290              STR     R0, [SP,#0x30+var_28]
  0803C4A2  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C4A6  0190              STR     R0, [SP,#0x30+var_2C]
  0803C4A8  0095              STR     R5, [SP,#0x30+var_30]
  0803C4AA  3B46              MOV     R3, R7
  0803C4AC  2246              MOV     R2, R4
  0803C4AE  4046              MOV     R0, R8
  0803C4B0  05F0BEFF          BL      sub_8042430  ; XREF OUT: 0x08042430:sub_8042430
  0803C4B4  12E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C4B6:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C4B6  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 18
  0803C4B8  0290              STR     R0, [SP,#0x30+var_28]
  0803C4BA  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C4BE  0190              STR     R0, [SP,#0x30+var_2C]
  0803C4C0  0095              STR     R5, [SP,#0x30+var_30]
  0803C4C2  3B46              MOV     R3, R7
  0803C4C4  2246              MOV     R2, R4
  0803C4C6  4046              MOV     R0, R8
  0803C4C8  06F07EF8          BL      sub_80425C8  ; XREF OUT: 0x080425C8:sub_80425C8
  0803C4CC  06E1              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C4CE:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C4CE  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 19
  0803C4D0  0290              STR     R0, [SP,#0x30+var_28]
  0803C4D2  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C4D6  0190              STR     R0, [SP,#0x30+var_2C]
  0803C4D8  0095              STR     R5, [SP,#0x30+var_30]
  0803C4DA  3B46              MOV     R3, R7
  0803C4DC  2246              MOV     R2, R4
  0803C4DE  4046              MOV     R0, R8
  0803C4E0  06F069F9          BL      sub_80427B6  ; XREF OUT: 0x080427B6:sub_80427B6
  0803C4E4  FAE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C4E6:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C4E6  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 20
  0803C4E8  0190              STR     R0, [SP,#0x30+var_2C]
  0803C4EA  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C4EE  0090              STR     R0, [SP,#0x30+var_30]
  0803C4F0  2B46              MOV     R3, R5
  0803C4F2  3A46              MOV     R2, R7
  0803C4F4  2146              MOV     R1, R4
  0803C4F6  4046              MOV     R0, R8
  0803C4F8  07F02CFF          BL      sub_8044354  ; XREF OUT: 0x08044354:sub_8044354
  0803C4FC  EEE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C4FE:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C4FE  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 21
  0803C500  0290              STR     R0, [SP,#0x30+var_28]
  0803C502  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C506  0190              STR     R0, [SP,#0x30+var_2C]
  0803C508  0095              STR     R5, [SP,#0x30+var_30]
  0803C50A  3B46              MOV     R3, R7
  0803C50C  2246              MOV     R2, R4
  0803C50E  4046              MOV     R0, R8
  0803C510  06F01EFA          BL      sub_8042950  ; XREF OUT: 0x08042950:sub_8042950
  0803C514  E2E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C516:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C516  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 22
  0803C518  0290              STR     R0, [SP,#0x30+var_28]
  0803C51A  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C51E  0190              STR     R0, [SP,#0x30+var_2C]
  0803C520  0095              STR     R5, [SP,#0x30+var_30]
  0803C522  3B46              MOV     R3, R7
  0803C524  2246              MOV     R2, R4
  0803C526  4046              MOV     R0, R8
  0803C528  06F016FB          BL      sub_8042B58  ; XREF OUT: 0x08042B58:sub_8042B58
  0803C52C  D6E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C52E:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C52E  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 24
  0803C530  0290              STR     R0, [SP,#0x30+var_28]
  0803C532  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C536  0190              STR     R0, [SP,#0x30+var_2C]
  0803C538  0095              STR     R5, [SP,#0x30+var_30]
  0803C53A  3B46              MOV     R3, R7
  0803C53C  2246              MOV     R2, R4
  0803C53E  4046              MOV     R0, R8
  0803C540  06F0FFFB          BL      sub_8042D42  ; XREF OUT: 0x08042D42:sub_8042D42
  0803C544  CAE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C546:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C546  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 23
  0803C548  0290              STR     R0, [SP,#0x30+var_28]
  0803C54A  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C54E  0190              STR     R0, [SP,#0x30+var_2C]
  0803C550  0095              STR     R5, [SP,#0x30+var_30]
  0803C552  3B46              MOV     R3, R7
  0803C554  2246              MOV     R2, R4
  0803C556  4046              MOV     R0, R8
  0803C558  06F00EFD          BL      sub_8042F78  ; XREF OUT: 0x08042F78:sub_8042F78
  0803C55C  BEE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C55E:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C55E  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 26
  0803C560  0090              STR     R0, [SP,#0x30+var_30]
  0803C562  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C566  3A46              MOV     R2, R7
  0803C568  2146              MOV     R1, R4
  0803C56A  4046              MOV     R0, R8
  0803C56C  06F0DBFD          BL      sub_8043126  ; XREF OUT: 0x08043126:sub_8043126
  0803C570  B4E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C572:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C572  3A46              MOV     R2, R7; jumptable 0803C2E4 case 27
  0803C574  2146              MOV     R1, R4
  0803C576  4046              MOV     R0, R8
  0803C578  06F0A1FE          BL      sub_80432BE  ; XREF OUT: 0x080432BE:sub_80432BE
  0803C57C  AEE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C57E:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C57E  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 28
  0803C580  0290              STR     R0, [SP,#0x30+var_28]
  0803C582  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C586  0190              STR     R0, [SP,#0x30+var_2C]
  0803C588  0095              STR     R5, [SP,#0x30+var_30]
  0803C58A  3B46              MOV     R3, R7
  0803C58C  2246              MOV     R2, R4
  0803C58E  4046              MOV     R0, R8
  0803C590  06F088FF          BL      sub_80434A4  ; XREF OUT: 0x080434A4:sub_80434A4
  0803C594  A2E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C596:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C596  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 30
  0803C598  0090              STR     R0, [SP,#0x30+var_30]
  0803C59A  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C59E  3A46              MOV     R2, R7
  0803C5A0  2146              MOV     R1, R4
  0803C5A2  4046              MOV     R0, R8
  0803C5A4  07F070F8          BL      sub_8043688  ; XREF OUT: 0x08043688:sub_8043688
  0803C5A8  98E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C5AA:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C5AA  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 31
  0803C5AC  0090              STR     R0, [SP,#0x30+var_30]
  0803C5AE  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C5B2  3A46              MOV     R2, R7
  0803C5B4  2146              MOV     R1, R4
  0803C5B6  4046              MOV     R0, R8
  0803C5B8  07F0AAF8          BL      sub_8043710  ; XREF OUT: 0x08043710:sub_8043710
  0803C5BC  8EE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C5BE:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C5BE  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 32
  0803C5C0  0090              STR     R0, [SP,#0x30+var_30]
  0803C5C2  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C5C6  3A46              MOV     R2, R7
  0803C5C8  2146              MOV     R1, R4
  0803C5CA  4046              MOV     R0, R8
  0803C5CC  07F0CAF8          BL      sub_8043764  ; XREF OUT: 0x08043764:sub_8043764
  0803C5D0  84E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C5D2:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C5D2  3A46              MOV     R2, R7; jumptable 0803C2E4 case 33
  0803C5D4  2146              MOV     R1, R4
  0803C5D6  4046              MOV     R0, R8
  0803C5D8  07F08FF9          BL      sub_80438FA  ; XREF OUT: 0x080438FA:sub_80438FA
  0803C5DC  7EE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C5DE:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C5DE  3A46              MOV     R2, R7; jumptable 0803C2E4 case 34
  0803C5E0  2146              MOV     R1, R4
  0803C5E2  4046              MOV     R0, R8
  0803C5E4  07F0CAF9          BL      sub_804397C  ; XREF OUT: 0x0804397C:sub_804397C
  0803C5E8  78E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C5EA:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C5EA  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 35
  0803C5EC  0090              STR     R0, [SP,#0x30+var_30]
  0803C5EE  0DF10D03          ADD.W   R3, SP, #0x30+var_24+1
  0803C5F2  3A46              MOV     R2, R7
  0803C5F4  2146              MOV     R1, R4
  0803C5F6  4046              MOV     R0, R8
  0803C5F8  07F002FA          BL      sub_8043A00  ; XREF OUT: 0x08043A00:sub_8043A00
  0803C5FC  6EE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C5FE:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C5FE  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 29
  0803C600  0190              STR     R0, [SP,#0x30+var_2C]
  0803C602  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C606  0090              STR     R0, [SP,#0x30+var_30]
  0803C608  2B46              MOV     R3, R5
  0803C60A  3A46              MOV     R2, R7
  0803C60C  2146              MOV     R1, R4
  0803C60E  4046              MOV     R0, R8
  0803C610  07F084FA          BL      sub_8043B1C  ; XREF OUT: 0x08043B1C:sub_8043B1C
  0803C614  62E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C616:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C616  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 36
  0803C618  0290              STR     R0, [SP,#0x30+var_28]
  0803C61A  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C61E  0190              STR     R0, [SP,#0x30+var_2C]
  0803C620  0095              STR     R5, [SP,#0x30+var_30]
  0803C622  3B46              MOV     R3, R7
  0803C624  2246              MOV     R2, R4
  0803C626  4046              MOV     R0, R8
  0803C628  07F04CFB          BL      sub_8043CC4  ; XREF OUT: 0x08043CC4:sub_8043CC4
  0803C62C  56E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C62E:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C62E  3A46              MOV     R2, R7; jumptable 0803C2E4 case 37
  0803C630  2146              MOV     R1, R4
  0803C632  4046              MOV     R0, R8
  0803C634  07F06EFF          BL      sub_8044514  ; XREF OUT: 0x08044514:sub_8044514
  0803C638  50E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C63A:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C63A  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 38
  0803C63C  0190              STR     R0, [SP,#0x30+var_2C]
  0803C63E  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C642  0090              STR     R0, [SP,#0x30+var_30]
  0803C644  2B46              MOV     R3, R5
  0803C646  3A46              MOV     R2, R7
  0803C648  2146              MOV     R1, R4
  0803C64A  4046              MOV     R0, R8
  0803C64C  07F0F6FF          BL      sub_804463C  ; XREF OUT: 0x0804463C:sub_804463C
  0803C650  44E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C652:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C652  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 25
  0803C654  0290              STR     R0, [SP,#0x30+var_28]
  0803C656  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C65A  0190              STR     R0, [SP,#0x30+var_2C]
  0803C65C  0095              STR     R5, [SP,#0x30+var_30]
  0803C65E  3B46              MOV     R3, R7
  0803C660  2246              MOV     R2, R4
  0803C662  4046              MOV     R0, R8
  0803C664  08F058F8          BL      sub_8044718  ; XREF OUT: 0x08044718:sub_8044718
  0803C668  38E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C66A:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C66A  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 39
  0803C66C  0290              STR     R0, [SP,#0x30+var_28]
  0803C66E  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C672  0190              STR     R0, [SP,#0x30+var_2C]
  0803C674  0095              STR     R5, [SP,#0x30+var_30]
  0803C676  3B46              MOV     R3, R7
  0803C678  2246              MOV     R2, R4
  0803C67A  4046              MOV     R0, R8
  0803C67C  07F04EFC          BL      sub_8043F1C  ; XREF OUT: 0x08043F1C:sub_8043F1C
  0803C680  2CE0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C682:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C682  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 40
  0803C684  0290              STR     R0, [SP,#0x30+var_28]
  0803C686  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C68A  0190              STR     R0, [SP,#0x30+var_2C]
  0803C68C  0095              STR     R5, [SP,#0x30+var_30]
  0803C68E  3B46              MOV     R3, R7
  0803C690  2246              MOV     R2, R4
  0803C692  4046              MOV     R0, R8
  0803C694  08F01EF9          BL      sub_80448D4  ; XREF OUT: 0x080448D4:sub_80448D4
  0803C698  20E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C69A:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C69A  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 42
  0803C69C  0290              STR     R0, [SP,#0x30+var_28]
  0803C69E  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C6A2  0190              STR     R0, [SP,#0x30+var_2C]
  0803C6A4  0095              STR     R5, [SP,#0x30+var_30]
  0803C6A6  3B46              MOV     R3, R7
  0803C6A8  2246              MOV     R2, R4
  0803C6AA  4046              MOV     R0, R8
  0803C6AC  08F0DDFA          BL      sub_8044C6A  ; XREF OUT: 0x08044C6A:sub_8044C6A
  0803C6B0  14E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C6B2:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C6B2  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 43
  0803C6B4  0190              STR     R0, [SP,#0x30+var_2C]
  0803C6B6  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C6BA  0090              STR     R0, [SP,#0x30+var_30]
  0803C6BC  3B46              MOV     R3, R7
  0803C6BE  2246              MOV     R2, R4
  0803C6C0  4046              MOV     R0, R8
  0803C6C2  08F0F1FA          BL      sub_8044CA8  ; XREF OUT: 0x08044CA8:sub_8044CA8
  0803C6C6  09E0              B       def_803C2E4; jumptable 0803C2E4 default case  ; XREF OUT: 0x0803C6DC:def_803C2E4
loc_803C6C8:
  ; XREF IN: 0x0803C2E4(Code_Near_Jump)
  0803C6C8  03A8              ADD     R0, SP, #0x30+var_24; jumptable 0803C2E4 case 41
  0803C6CA  0190              STR     R0, [SP,#0x30+var_2C]
  0803C6CC  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803C6D0  0090              STR     R0, [SP,#0x30+var_30]
  0803C6D2  3B46              MOV     R3, R7
  0803C6D4  2246              MOV     R2, R4
  0803C6D6  4046              MOV     R0, R8
  0803C6D8  08F01FFB          BL      sub_8044D1A  ; XREF OUT: 0x08044D1A:sub_8044D1A
def_803C2E4:
  ; XREF IN: 0x0803C286(Code_Near_Jump), 0x0803C2AA(Code_Near_Jump), 0x0803C2CA(Code_Near_Jump), 0x0803C2E0(Code_Near_Jump), 0x0803C356(Code_Near_Jump), 0x0803C36E(Code_Near_Jump), 0x0803C386(Code_Near_Jump), 0x0803C39E(Code_Near_Jump), ... (+39)
  0803C6DC  7F1C              ADDS    R7, R7, #1; jumptable 0803C2E4 default case
  0803C6DE  09F11C09          ADD.W   R9, R9, #0x1C
  0803C6E2  06F21906          ADDW    R6, R6, #0x19
  0803C6E6  042F              CMP     R7, #4
  0803C6E8  FFF4B1AD          BCC.W   loc_803C24E  ; XREF OUT: 0x0803C24E:loc_803C24E
loc_803C6EC:
  ; XREF IN: 0x0803C20E(Code_Near_Jump)
  0803C6EC  04B0              ADD     SP, SP, #0x10
  0803C6EE  BDE8F08B          POP.W   {R4-R9,R11,PC}
