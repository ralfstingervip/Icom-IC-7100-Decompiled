; ============================================================================
; Function: sub_80427B6
; Address:  0x080427B6 - 0x08042942 (size=396 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C4E0 (sub_803C1F4) [Code_Near_Call]
; Callees (5):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0804202A (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_80427B6:
  ; XREF IN: 0x0803C4E0(Code_Near_Call)
  080427B6  2DE9F84F          PUSH.W  {R3-R11,LR}
  080427BA  84B0              SUB     SP, SP, #0x10
  080427BC  0646              MOV     R6, R0
  080427BE  8A46              MOV     R10, R1
  080427C0  9346              MOV     R11, R2
  080427C2  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  080427C6  0F9D              LDR     R5, [SP,#0x38+arg_4]
  080427C8  DDF84090          LDR.W   R9, [SP,#0x38+arg_8]
  080427CC  5D4F              LDR     R7, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  080427CE  02AA              ADD     R2, SP, #0x38+var_30
  080427D0  0021              MOVS    R1, #0
  080427D2  3846              MOV     R0, R7
  080427D4  FDF767FE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080427D8  5B4C              LDR     R4, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  080427DA  9BF80000          LDRB.W  R0, [R11]
  080427DE  401D              ADDS    R0, R0, #5
  080427E0  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080427E2  9BF80100          LDRB.W  R0, [R11,#1]
  080427E6  801C              ADDS    R0, R0, #2
  080427E8  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080427EA  9C20              MOVS    R0, #0x9C
  080427EC  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080427EE  0020              MOVS    R0, #0
  080427F0  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080427F2  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  080427F6  1921              MOVS    R1, #0x19
  080427F8  01FB0066          MLA.W   R6, R1, R0, R6
  080427FC  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  080427FE  BAF1010F          CMP.W   R10, #1
  08042802  29D1              BNE     loc_8042858  ; XREF OUT: 0x08042858:loc_8042858
  08042804  DFF84CA3          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08042B54:off_8042B54, 0x0805B75C:unk_805B75C
  08042808  0728              CMP     R0, #7
  0804280A  0BD1              BNE     loc_8042824  ; XREF OUT: 0x08042824:loc_8042824
  0804280C  F07A              LDRB    R0, [R6,#0xB]
  0804280E  B17A              LDRB    R1, [R6,#0xA]
  08042810  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042814  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042818  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804281C  8078              LDRB    R0, [R0,#2]
  0804281E  08B1              CBZ     R0, loc_8042824  ; XREF OUT: 0x08042824:loc_8042824
  08042820  0620              MOVS    R0, #6
  08042822  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042824:
  ; XREF IN: 0x0804280A(Code_Near_Jump), 0x0804281E(Code_Near_Jump)
  08042824  F07A              LDRB    R0, [R6,#0xB]
  08042826  B17A              LDRB    R1, [R6,#0xA]
  08042828  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804282C  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042830  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042834  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042838  8068              LDR     R0, [R0,#8]
  0804283A  EDF76FFF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0804283E  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042840  F07A              LDRB    R0, [R6,#0xB]
  08042842  B17A              LDRB    R1, [R6,#0xA]
  08042844  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042848  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804284C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042850  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042854  8068              LDR     R0, [R0,#8]
  08042856  4FE0              B       loc_80428F8  ; XREF OUT: 0x080428F8:loc_80428F8
loc_8042858:
  ; XREF IN: 0x08042802(Code_Near_Jump)
  08042858  BAF1020F          CMP.W   R10, #2
  0804285C  23D1              BNE     loc_80428A6  ; XREF OUT: 0x080428A6:loc_80428A6
  0804285E  DFF8ECA0          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804294C:off_804294C, 0x080559A4:unk_80559A4
  08042862  0728              CMP     R0, #7
  08042864  09D1              BNE     loc_804287A  ; XREF OUT: 0x0804287A:loc_804287A
  08042866  F07A              LDRB    R0, [R6,#0xB]
  08042868  B17A              LDRB    R1, [R6,#0xA]
  0804286A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804286E  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042872  C079              LDRB    R0, [R0,#7]
  08042874  08B1              CBZ     R0, loc_804287A  ; XREF OUT: 0x0804287A:loc_804287A
  08042876  0620              MOVS    R0, #6
  08042878  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_804287A:
  ; XREF IN: 0x08042864(Code_Near_Jump), 0x08042874(Code_Near_Jump)
  0804287A  F07A              LDRB    R0, [R6,#0xB]
  0804287C  B17A              LDRB    R1, [R6,#0xA]
  0804287E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042882  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042886  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0804288A  0069              LDR     R0, [R0,#0x10]
  0804288C  EDF746FF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042890  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042892  F07A              LDRB    R0, [R6,#0xB]
  08042894  B17A              LDRB    R1, [R6,#0xA]
  08042896  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804289A  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  0804289E  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080428A2  0069              LDR     R0, [R0,#0x10]
  080428A4  28E0              B       loc_80428F8  ; XREF OUT: 0x080428F8:loc_80428F8
loc_80428A6:
  ; XREF IN: 0x0804285C(Code_Near_Jump)
  080428A6  DFF8A8A2          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08042B50:off_8042B50, 0x08065844:unk_8065844
  080428AA  0728              CMP     R0, #7
  080428AC  0BD1              BNE     loc_80428C6  ; XREF OUT: 0x080428C6:loc_80428C6
  080428AE  F07A              LDRB    R0, [R6,#0xB]
  080428B0  B17A              LDRB    R1, [R6,#0xA]
  080428B2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080428B6  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080428BA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080428BE  4078              LDRB    R0, [R0,#1]
  080428C0  08B1              CBZ     R0, loc_80428C6  ; XREF OUT: 0x080428C6:loc_80428C6
  080428C2  0620              MOVS    R0, #6
  080428C4  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80428C6:
  ; XREF IN: 0x080428AC(Code_Near_Jump), 0x080428C0(Code_Near_Jump)
  080428C6  F07A              LDRB    R0, [R6,#0xB]
  080428C8  B17A              LDRB    R1, [R6,#0xA]
  080428CA  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080428CE  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080428D2  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080428D6  00EB8800          ADD.W   R0, R0, R8,LSL#2
  080428DA  4068              LDR     R0, [R0,#4]
  080428DC  EDF71EFF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080428E0  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080428E2  F07A              LDRB    R0, [R6,#0xB]
  080428E4  B17A              LDRB    R1, [R6,#0xA]
  080428E6  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080428EA  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080428EE  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080428F2  00EB8800          ADD.W   R0, R0, R8,LSL#2
  080428F6  4068              LDR     R0, [R0,#4]
loc_80428F8:
  ; XREF IN: 0x08042856(Code_Near_Jump), 0x080428A4(Code_Near_Jump)
  080428F8  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080428FA  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  080428FE  0095              STR     R5, [SP,#0x38+var_38]
  08042900  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042902  3A46              MOV     R2, R7
  08042904  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08042908  0020              MOVS    R0, #0
  0804290A  FBF7F3FD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0804290E  99F80000          LDRB.W  R0, [R9]
  08042912  0090              STR     R0, [SP,#0x38+var_38]
  08042914  2B78              LDRB    R3, [R5]
  08042916  0022              MOVS    R2, #0
  08042918  3946              MOV     R1, R7
  0804291A  2046              MOV     R0, R4
  0804291C  F7F79FFE          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08042920  9BF80000          LDRB.W  R0, [R11]
  08042924  1130              ADDS    R0, #0x11
  08042926  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042928  9BF80100          LDRB.W  R0, [R11,#1]
  0804292C  0F30              ADDS    R0, #0xF
  0804292E  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042930  5820              MOVS    R0, #0x58 ; 'X'
  08042932  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042934  0320              MOVS    R0, #3
  08042936  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042938  0220              MOVS    R0, #2
  0804293A  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804293C  0C20              MOVS    R0, #0xC
  0804293E  FFF774BB          B.W     loc_804202A  ; XREF OUT: 0x0804202A:loc_804202A
