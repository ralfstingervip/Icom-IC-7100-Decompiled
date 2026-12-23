; ============================================================================
; Function: sub_80425C8
; Address:  0x080425C8 - 0x080427B6 (size=494 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C4C8 (sub_803C1F4) [Code_Near_Call]
; Callees (6):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08042054 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_80425C8:
  ; XREF IN: 0x0803C4C8(Code_Near_Call)
  080425C8  2DE9F84F          PUSH.W  {R3-R11,LR}
  080425CC  84B0              SUB     SP, SP, #0x10
  080425CE  0446              MOV     R4, R0
  080425D0  8A46              MOV     R10, R1
  080425D2  1546              MOV     R5, R2
  080425D4  DDF83890          LDR.W   R9, [SP,#0x38+arg_0]
  080425D8  DDF840B0          LDR.W   R11, [SP,#0x38+arg_8]
  080425DC  D94E              LDR     R6, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  080425DE  02AA              ADD     R2, SP, #0x38+var_30
  080425E0  0021              MOVS    R1, #0
  080425E2  3046              MOV     R0, R6
  080425E4  FDF75FFF          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080425E8  D74F              LDR     R7, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  080425EA  2878              LDRB    R0, [R5]
  080425EC  401D              ADDS    R0, R0, #5
  080425EE  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080425F0  6878              LDRB    R0, [R5,#1]
  080425F2  801C              ADDS    R0, R0, #2
  080425F4  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080425F6  9C20              MOVS    R0, #0x9C
  080425F8  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080425FA  0020              MOVS    R0, #0
  080425FC  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080425FE  9DF81080          LDRB.W  R8, [SP,#0x38+var_28]
  08042602  1920              MOVS    R0, #0x19
  08042604  00FB0844          MLA.W   R4, R0, R8, R4
  08042608  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804260A  BAF1010F          CMP.W   R10, #1
  0804260E  29D1              BNE     loc_8042664  ; XREF OUT: 0x08042664:loc_8042664
  08042610  DFF840A5          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08042B54:off_8042B54, 0x0805B75C:unk_805B75C
  08042614  0728              CMP     R0, #7
  08042616  0BD1              BNE     loc_8042630  ; XREF OUT: 0x08042630:loc_8042630
  08042618  E07A              LDRB    R0, [R4,#0xB]
  0804261A  A17A              LDRB    R1, [R4,#0xA]
  0804261C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042620  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042624  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042628  8078              LDRB    R0, [R0,#2]
  0804262A  08B1              CBZ     R0, loc_8042630  ; XREF OUT: 0x08042630:loc_8042630
  0804262C  0620              MOVS    R0, #6
  0804262E  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042630:
  ; XREF IN: 0x08042616(Code_Near_Jump), 0x0804262A(Code_Near_Jump)
  08042630  E07A              LDRB    R0, [R4,#0xB]
  08042632  A17A              LDRB    R1, [R4,#0xA]
  08042634  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042638  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804263C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042640  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08042644  8068              LDR     R0, [R0,#8]
  08042646  EEF769F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804264A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804264C  E07A              LDRB    R0, [R4,#0xB]
  0804264E  A17A              LDRB    R1, [R4,#0xA]
  08042650  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042654  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042658  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804265C  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08042660  8068              LDR     R0, [R0,#8]
  08042662  4FE0              B       loc_8042704  ; XREF OUT: 0x08042704:loc_8042704
loc_8042664:
  ; XREF IN: 0x0804260E(Code_Near_Jump)
  08042664  BAF1020F          CMP.W   R10, #2
  08042668  23D1              BNE     loc_80426B2  ; XREF OUT: 0x080426B2:loc_80426B2
  0804266A  DFF8E0A2          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804294C:off_804294C, 0x080559A4:unk_80559A4
  0804266E  0728              CMP     R0, #7
  08042670  09D1              BNE     loc_8042686  ; XREF OUT: 0x08042686:loc_8042686
  08042672  E07A              LDRB    R0, [R4,#0xB]
  08042674  A17A              LDRB    R1, [R4,#0xA]
  08042676  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804267A  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  0804267E  C079              LDRB    R0, [R0,#7]
  08042680  08B1              CBZ     R0, loc_8042686  ; XREF OUT: 0x08042686:loc_8042686
  08042682  0620              MOVS    R0, #6
  08042684  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042686:
  ; XREF IN: 0x08042670(Code_Near_Jump), 0x08042680(Code_Near_Jump)
  08042686  E07A              LDRB    R0, [R4,#0xB]
  08042688  A17A              LDRB    R1, [R4,#0xA]
  0804268A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804268E  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042692  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08042696  0069              LDR     R0, [R0,#0x10]
  08042698  EEF740F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804269C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804269E  E07A              LDRB    R0, [R4,#0xB]
  080426A0  A17A              LDRB    R1, [R4,#0xA]
  080426A2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080426A6  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080426AA  00EBC900          ADD.W   R0, R0, R9,LSL#3
  080426AE  0069              LDR     R0, [R0,#0x10]
  080426B0  28E0              B       loc_8042704  ; XREF OUT: 0x08042704:loc_8042704
loc_80426B2:
  ; XREF IN: 0x08042668(Code_Near_Jump)
  080426B2  DFF89CA4          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08042B50:off_8042B50, 0x08065844:unk_8065844
  080426B6  0728              CMP     R0, #7
  080426B8  0BD1              BNE     loc_80426D2  ; XREF OUT: 0x080426D2:loc_80426D2
  080426BA  E07A              LDRB    R0, [R4,#0xB]
  080426BC  A17A              LDRB    R1, [R4,#0xA]
  080426BE  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080426C2  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080426C6  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080426CA  4078              LDRB    R0, [R0,#1]
  080426CC  08B1              CBZ     R0, loc_80426D2  ; XREF OUT: 0x080426D2:loc_80426D2
  080426CE  0620              MOVS    R0, #6
  080426D0  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80426D2:
  ; XREF IN: 0x080426B8(Code_Near_Jump), 0x080426CC(Code_Near_Jump)
  080426D2  E07A              LDRB    R0, [R4,#0xB]
  080426D4  A17A              LDRB    R1, [R4,#0xA]
  080426D6  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080426DA  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080426DE  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080426E2  00EB8900          ADD.W   R0, R0, R9,LSL#2
  080426E6  4068              LDR     R0, [R0,#4]
  080426E8  EEF718F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080426EC  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080426EE  E07A              LDRB    R0, [R4,#0xB]
  080426F0  A17A              LDRB    R1, [R4,#0xA]
  080426F2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080426F6  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080426FA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080426FE  00EB8900          ADD.W   R0, R0, R9,LSL#2
  08042702  4068              LDR     R0, [R0,#4]
loc_8042704:
  ; XREF IN: 0x08042662(Code_Near_Jump), 0x080426B0(Code_Near_Jump)
  08042704  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042706  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  0804270A  0F98              LDR     R0, [SP,#0x38+arg_4]
  0804270C  0090              STR     R0, [SP,#0x38+var_38]
  0804270E  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042710  3246              MOV     R2, R6
  08042712  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08042716  0020              MOVS    R0, #0
  08042718  FBF7ECFE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0804271C  9BF80000          LDRB.W  R0, [R11]
  08042720  0090              STR     R0, [SP,#0x38+var_38]
  08042722  0F98              LDR     R0, [SP,#0x38+arg_4]
  08042724  0378              LDRB    R3, [R0]
  08042726  0022              MOVS    R2, #0
  08042728  3146              MOV     R1, R6
  0804272A  3846              MOV     R0, R7
  0804272C  F7F797FF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08042730  2878              LDRB    R0, [R5]
  08042732  1130              ADDS    R0, #0x11
  08042734  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042736  6878              LDRB    R0, [R5,#1]
  08042738  0F30              ADDS    R0, #0xF
  0804273A  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804273C  1220              MOVS    R0, #0x12
  0804273E  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042740  0720              MOVS    R0, #7
  08042742  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042744  0020              MOVS    R0, #0
  08042746  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042748  0320              MOVS    R0, #3
  0804274A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804274C  4E20              MOVS    R0, #0x4E ; 'N'
  0804274E  DFF8501D          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x080434A0:off_80434A0, 0x20001044:unk_20001044
  08042752  00FB0819          MLA.W   R9, R0, R8, R1
  08042756  09F21210          ADDW    R0, R9, #0x112
  0804275A  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804275C  0022              MOVS    R2, #0
  0804275E  3146              MOV     R1, R6
  08042760  3846              MOV     R0, R7
  08042762  F7F737FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042766  0022              MOVS    R2, #0
  08042768  3146              MOV     R1, R6
  0804276A  0020              MOVS    R0, #0
  0804276C  FDF79BFE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042770  2878              LDRB    R0, [R5]
  08042772  2330              ADDS    R0, #0x23 ; '#'
  08042774  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042776  6878              LDRB    R0, [R5,#1]
  08042778  0F30              ADDS    R0, #0xF
  0804277A  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804277C  7E20              MOVS    R0, #0x7E ; '~'
  0804277E  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042780  0020              MOVS    R0, #0
  08042782  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042784  1020              MOVS    R0, #0x10
  08042786  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042788  09F21510          ADDW    R0, R9, #0x115
  0804278C  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804278E  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  08042792  0F98              LDR     R0, [SP,#0x38+arg_4]
  08042794  0090              STR     R0, [SP,#0x38+var_38]
  08042796  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042798  3246              MOV     R2, R6
  0804279A  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  0804279E  0420              MOVS    R0, #4
  080427A0  FBF7A8FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080427A4  9BF80000          LDRB.W  R0, [R11]
  080427A8  0090              STR     R0, [SP,#0x38+var_38]
  080427AA  0F98              LDR     R0, [SP,#0x38+arg_4]
  080427AC  0378              LDRB    R3, [R0]
  080427AE  0022              MOVS    R2, #0
  080427B0  3146              MOV     R1, R6
  080427B2  3846              MOV     R0, R7
  080427B4  4EE4              B       loc_8042054  ; XREF OUT: 0x08042054:loc_8042054
