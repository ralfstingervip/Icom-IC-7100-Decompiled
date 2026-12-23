; ============================================================================
; Function: sub_80434A4
; Address:  0x080434A4 - 0x08043680 (size=476 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C590 (sub_803C1F4) [Code_Near_Call]
; Callees (6):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08042054 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_80434A4:
  ; XREF IN: 0x0803C590(Code_Near_Call)
  080434A4  2DE9FC4F          PUSH.W  {R2-R11,LR}
  080434A8  83B0              SUB     SP, SP, #0xC
  080434AA  0446              MOV     R4, R0
  080434AC  8A46              MOV     R10, R1
  080434AE  DDF83890          LDR.W   R9, [SP,#0x38+arg_0]
  080434B2  DDF83CB0          LDR.W   R11, [SP,#0x38+arg_4]
  080434B6  109D              LDR     R5, [SP,#0x38+arg_8]
  080434B8  714E              LDR     R6, =byte_20001F04  ; XREF OUT: 0x08043680:off_8043680, 0x20001F04:byte_20001F04
  080434BA  02AA              ADD     R2, SP, #0x38+var_30
  080434BC  0021              MOVS    R1, #0
  080434BE  3046              MOV     R0, R6
  080434C0  FCF7F1FF          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080434C4  6F4F              LDR     R7, =byte_20001F78  ; XREF OUT: 0x08043684:off_8043684, 0x20001F78:byte_20001F78
  080434C6  0398              LDR     R0, [SP,#0x38+var_2C]
  080434C8  0078              LDRB    R0, [R0]
  080434CA  401D              ADDS    R0, R0, #5
  080434CC  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080434CE  0398              LDR     R0, [SP,#0x38+var_2C]
  080434D0  4078              LDRB    R0, [R0,#1]
  080434D2  801C              ADDS    R0, R0, #2
  080434D4  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080434D6  9C20              MOVS    R0, #0x9C
  080434D8  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080434DA  0020              MOVS    R0, #0
  080434DC  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080434DE  9DF81080          LDRB.W  R8, [SP,#0x38+var_28]
  080434E2  1920              MOVS    R0, #0x19
  080434E4  00FB0844          MLA.W   R4, R0, R8, R4
  080434E8  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080434EA  BAF1010F          CMP.W   R10, #1
  080434EE  29D1              BNE     loc_8043544  ; XREF OUT: 0x08043544:loc_8043544
  080434F0  DFF8F0A3          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x080438E4:off_80438E4, 0x0805B75C:unk_805B75C
  080434F4  0728              CMP     R0, #7
  080434F6  0BD1              BNE     loc_8043510  ; XREF OUT: 0x08043510:loc_8043510
  080434F8  E07A              LDRB    R0, [R4,#0xB]
  080434FA  A17A              LDRB    R1, [R4,#0xA]
  080434FC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043500  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08043504  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043508  8078              LDRB    R0, [R0,#2]
  0804350A  08B1              CBZ     R0, loc_8043510  ; XREF OUT: 0x08043510:loc_8043510
  0804350C  0620              MOVS    R0, #6
  0804350E  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043510:
  ; XREF IN: 0x080434F6(Code_Near_Jump), 0x0804350A(Code_Near_Jump)
  08043510  E07A              LDRB    R0, [R4,#0xB]
  08043512  A17A              LDRB    R1, [R4,#0xA]
  08043514  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043518  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804351C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043520  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043524  8068              LDR     R0, [R0,#8]
  08043526  EDF7F9F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804352A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804352C  E07A              LDRB    R0, [R4,#0xB]
  0804352E  A17A              LDRB    R1, [R4,#0xA]
  08043530  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043534  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08043538  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804353C  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043540  8068              LDR     R0, [R0,#8]
  08043542  4FE0              B       loc_80435E4  ; XREF OUT: 0x080435E4:loc_80435E4
loc_8043544:
  ; XREF IN: 0x080434EE(Code_Near_Jump)
  08043544  BAF1020F          CMP.W   R10, #2
  08043548  23D1              BNE     loc_8043592  ; XREF OUT: 0x08043592:loc_8043592
  0804354A  DFF8C0A1          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804370C:off_804370C, 0x080559A4:unk_80559A4
  0804354E  0728              CMP     R0, #7
  08043550  09D1              BNE     loc_8043566  ; XREF OUT: 0x08043566:loc_8043566
  08043552  E07A              LDRB    R0, [R4,#0xB]
  08043554  A17A              LDRB    R1, [R4,#0xA]
  08043556  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804355A  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  0804355E  C079              LDRB    R0, [R0,#7]
  08043560  08B1              CBZ     R0, loc_8043566  ; XREF OUT: 0x08043566:loc_8043566
  08043562  0620              MOVS    R0, #6
  08043564  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043566:
  ; XREF IN: 0x08043550(Code_Near_Jump), 0x08043560(Code_Near_Jump)
  08043566  E07A              LDRB    R0, [R4,#0xB]
  08043568  A17A              LDRB    R1, [R4,#0xA]
  0804356A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804356E  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08043572  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043576  0069              LDR     R0, [R0,#0x10]
  08043578  EDF7D0F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804357C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804357E  E07A              LDRB    R0, [R4,#0xB]
  08043580  A17A              LDRB    R1, [R4,#0xA]
  08043582  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043586  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  0804358A  00EBC900          ADD.W   R0, R0, R9,LSL#3
  0804358E  0069              LDR     R0, [R0,#0x10]
  08043590  28E0              B       loc_80435E4  ; XREF OUT: 0x080435E4:loc_80435E4
loc_8043592:
  ; XREF IN: 0x08043548(Code_Near_Jump)
  08043592  DFF8E4A3          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08043978:off_8043978, 0x08065844:unk_8065844
  08043596  0728              CMP     R0, #7
  08043598  0BD1              BNE     loc_80435B2  ; XREF OUT: 0x080435B2:loc_80435B2
  0804359A  E07A              LDRB    R0, [R4,#0xB]
  0804359C  A17A              LDRB    R1, [R4,#0xA]
  0804359E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080435A2  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080435A6  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080435AA  4078              LDRB    R0, [R0,#1]
  080435AC  08B1              CBZ     R0, loc_80435B2  ; XREF OUT: 0x080435B2:loc_80435B2
  080435AE  0620              MOVS    R0, #6
  080435B0  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80435B2:
  ; XREF IN: 0x08043598(Code_Near_Jump), 0x080435AC(Code_Near_Jump)
  080435B2  E07A              LDRB    R0, [R4,#0xB]
  080435B4  A17A              LDRB    R1, [R4,#0xA]
  080435B6  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080435BA  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080435BE  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080435C2  00EB8900          ADD.W   R0, R0, R9,LSL#2
  080435C6  4068              LDR     R0, [R0,#4]
  080435C8  EDF7A8F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080435CC  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080435CE  E07A              LDRB    R0, [R4,#0xB]
  080435D0  A17A              LDRB    R1, [R4,#0xA]
  080435D2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080435D6  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080435DA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080435DE  00EB8900          ADD.W   R0, R0, R9,LSL#2
  080435E2  4068              LDR     R0, [R0,#4]
loc_80435E4:
  ; XREF IN: 0x08043542(Code_Near_Jump), 0x08043590(Code_Near_Jump)
  080435E4  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080435E6  0195              STR     R5, [SP,#0x38+var_34]
  080435E8  CDF800B0          STR.W   R11, [SP,#0x38+var_38]
  080435EC  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080435EE  3246              MOV     R2, R6
  080435F0  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  080435F4  0020              MOVS    R0, #0
  080435F6  FAF77DFF          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080435FA  2878              LDRB    R0, [R5]
  080435FC  0090              STR     R0, [SP,#0x38+var_38]
  080435FE  9BF80030          LDRB.W  R3, [R11]
  08043602  0022              MOVS    R2, #0
  08043604  3146              MOV     R1, R6
  08043606  3846              MOV     R0, R7
  08043608  F7F729F8          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0804360C  4E20              MOVS    R0, #0x4E ; 'N'
  0804360E  DFF8A816          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  08043612  00FB0810          MLA.W   R0, R0, R8, R1
  08043616  90F81211          LDRB.W  R1, [R0,#0x112]
  0804361A  0129              CMP     R1, #1
  0804361C  02D0              BEQ     loc_8043624  ; XREF OUT: 0x08043624:loc_8043624
  0804361E  0229              CMP     R1, #2
  08043620  02D0              BEQ     loc_8043628  ; XREF OUT: 0x08043628:loc_8043628
  08043622  03E0              B       loc_804362C  ; XREF OUT: 0x0804362C:loc_804362C
loc_8043624:
  ; XREF IN: 0x0804361C(Code_Near_Jump)
  08043624  0321              MOVS    R1, #3
  08043626  02E0              B       loc_804362E  ; XREF OUT: 0x0804362E:loc_804362E
loc_8043628:
  ; XREF IN: 0x08043620(Code_Near_Jump)
  08043628  0621              MOVS    R1, #6
  0804362A  00E0              B       loc_804362E  ; XREF OUT: 0x0804362E:loc_804362E
loc_804362C:
  ; XREF IN: 0x08043622(Code_Near_Jump)
  0804362C  0721              MOVS    R1, #7
loc_804362E:
  ; XREF IN: 0x08043626(Code_Near_Jump), 0x0804362A(Code_Near_Jump)
  0804362E  3170              STRB    R1, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043630  0399              LDR     R1, [SP,#0x38+var_2C]
  08043632  0978              LDRB    R1, [R1]
  08043634  491D              ADDS    R1, R1, #5
  08043636  3970              STRB    R1, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043638  0399              LDR     R1, [SP,#0x38+var_2C]
  0804363A  4978              LDRB    R1, [R1,#1]
  0804363C  0F31              ADDS    R1, #0xF
  0804363E  7970              STRB    R1, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043640  9C21              MOVS    R1, #0x9C
  08043642  B970              STRB    R1, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043644  0221              MOVS    R1, #2
  08043646  7172              STRB    R1, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043648  00F21319          ADDW    R9, R0, #0x113
  0804364C  4621              MOVS    R1, #0x46 ; 'F'
  0804364E  4846              MOV     R0, R9
  08043650  ECF76AFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043654  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043656  C6F80490          STR.W   R9, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804365A  0195              STR     R5, [SP,#0x38+var_34]
  0804365C  CDF800B0          STR.W   R11, [SP,#0x38+var_38]
  08043660  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043662  3246              MOV     R2, R6
  08043664  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08043668  0420              MOVS    R0, #4
  0804366A  FAF743FF          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0804366E  2878              LDRB    R0, [R5]
  08043670  0090              STR     R0, [SP,#0x38+var_38]
  08043672  9BF80030          LDRB.W  R3, [R11]
  08043676  0022              MOVS    R2, #0
  08043678  3146              MOV     R1, R6
  0804367A  3846              MOV     R0, R7
  0804367C  FEF7EABC          B.W     loc_8042054  ; XREF OUT: 0x08042054:loc_8042054
