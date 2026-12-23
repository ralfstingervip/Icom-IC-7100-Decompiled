; ============================================================================
; Function: sub_8041746
; Address:  0x08041746 - 0x08041890 (size=330 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C3A8 (sub_803C1F4) [Code_Near_Call]
; Callees (3):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
; ============================================================================

sub_8041746:
  ; XREF IN: 0x0803C3A8(Code_Near_Call)
  08041746  2DE9F047          PUSH.W  {R4-R10,LR}
  0804174A  82B0              SUB     SP, SP, #8
  0804174C  0746              MOV     R7, R0
  0804174E  0C46              MOV     R4, R1
  08041750  9146              MOV     R9, R2
  08041752  9A46              MOV     R10, R3
  08041754  DDF82880          LDR.W   R8, [SP,#0x28+arg_0]
  08041758  DFF8F454          LDR.W   R5, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  0804175C  00AA              ADD     R2, SP, #0x28+var_28
  0804175E  0021              MOVS    R1, #0
  08041760  2846              MOV     R0, R5
  08041762  FEF7A0FE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08041766  DFF8E464          LDR.W   R6, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  0804176A  99F80000          LDRB.W  R0, [R9]
  0804176E  401C              ADDS    R0, R0, #1
  08041770  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041772  99F80100          LDRB.W  R0, [R9,#1]
  08041776  0930              ADDS    R0, #9
  08041778  7070              STRB    R0, [R6,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804177A  A320              MOVS    R0, #0xA3
  0804177C  B070              STRB    R0, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804177E  0120              MOVS    R0, #1
  08041780  6872              STRB    R0, [R5,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041782  1920              MOVS    R0, #0x19
  08041784  00FB0A77          MLA.W   R7, R0, R10, R7
  08041788  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804178A  012C              CMP     R4, #1
  0804178C  29D1              BNE     loc_80417E2  ; XREF OUT: 0x080417E2:loc_80417E2
  0804178E  DFF85C46          LDR.W   R4, =unk_805B75C  ; XREF OUT: 0x08041DEC:off_8041DEC, 0x0805B75C:unk_805B75C
  08041792  0728              CMP     R0, #7
  08041794  0BD1              BNE     loc_80417AE  ; XREF OUT: 0x080417AE:loc_80417AE
  08041796  F87A              LDRB    R0, [R7,#0xB]
  08041798  B97A              LDRB    R1, [R7,#0xA]
  0804179A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804179E  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080417A2  04EB8100          ADD.W   R0, R4, R1,LSL#2
  080417A6  8078              LDRB    R0, [R0,#2]
  080417A8  08B1              CBZ     R0, loc_80417AE  ; XREF OUT: 0x080417AE:loc_80417AE
  080417AA  0620              MOVS    R0, #6
  080417AC  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80417AE:
  ; XREF IN: 0x08041794(Code_Near_Jump), 0x080417A8(Code_Near_Jump)
  080417AE  F87A              LDRB    R0, [R7,#0xB]
  080417B0  B97A              LDRB    R1, [R7,#0xA]
  080417B2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080417B6  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080417BA  04EB8100          ADD.W   R0, R4, R1,LSL#2
  080417BE  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080417C2  8068              LDR     R0, [R0,#8]
  080417C4  EEF7AAFF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080417C8  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080417CA  F87A              LDRB    R0, [R7,#0xB]
  080417CC  B97A              LDRB    R1, [R7,#0xA]
  080417CE  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080417D2  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080417D6  04EB8100          ADD.W   R0, R4, R1,LSL#2
  080417DA  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080417DE  8068              LDR     R0, [R0,#8]
  080417E0  4EE0              B       loc_8041880  ; XREF OUT: 0x08041880:loc_8041880
loc_80417E2:
  ; XREF IN: 0x0804178C(Code_Near_Jump)
  080417E2  022C              CMP     R4, #2
  080417E4  23D1              BNE     loc_804182E  ; XREF OUT: 0x0804182E:loc_804182E
  080417E6  DFF87044          LDR.W   R4, =unk_80559A4  ; XREF OUT: 0x08041C58:off_8041C58, 0x080559A4:unk_80559A4
  080417EA  0728              CMP     R0, #7
  080417EC  09D1              BNE     loc_8041802  ; XREF OUT: 0x08041802:loc_8041802
  080417EE  F87A              LDRB    R0, [R7,#0xB]
  080417F0  B97A              LDRB    R1, [R7,#0xA]
  080417F2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080417F6  04EB4010          ADD.W   R0, R4, R0,LSL#5
  080417FA  C079              LDRB    R0, [R0,#7]
  080417FC  08B1              CBZ     R0, loc_8041802  ; XREF OUT: 0x08041802:loc_8041802
  080417FE  0620              MOVS    R0, #6
  08041800  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041802:
  ; XREF IN: 0x080417EC(Code_Near_Jump), 0x080417FC(Code_Near_Jump)
  08041802  F87A              LDRB    R0, [R7,#0xB]
  08041804  B97A              LDRB    R1, [R7,#0xA]
  08041806  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804180A  04EB4010          ADD.W   R0, R4, R0,LSL#5
  0804180E  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041812  0069              LDR     R0, [R0,#0x10]
  08041814  EEF782FF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041818  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804181A  F87A              LDRB    R0, [R7,#0xB]
  0804181C  B97A              LDRB    R1, [R7,#0xA]
  0804181E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041822  04EB4010          ADD.W   R0, R4, R0,LSL#5
  08041826  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0804182A  0069              LDR     R0, [R0,#0x10]
  0804182C  28E0              B       loc_8041880  ; XREF OUT: 0x08041880:loc_8041880
loc_804182E:
  ; XREF IN: 0x080417E4(Code_Near_Jump)
  0804182E  DFF82444          LDR.W   R4, =unk_8065844  ; XREF OUT: 0x08041C54:off_8041C54, 0x08065844:unk_8065844
  08041832  0728              CMP     R0, #7
  08041834  0BD1              BNE     loc_804184E  ; XREF OUT: 0x0804184E:loc_804184E
  08041836  F87A              LDRB    R0, [R7,#0xB]
  08041838  B97A              LDRB    R1, [R7,#0xA]
  0804183A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804183E  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041842  04EB8100          ADD.W   R0, R4, R1,LSL#2
  08041846  4078              LDRB    R0, [R0,#1]
  08041848  08B1              CBZ     R0, loc_804184E  ; XREF OUT: 0x0804184E:loc_804184E
  0804184A  0620              MOVS    R0, #6
  0804184C  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_804184E:
  ; XREF IN: 0x08041834(Code_Near_Jump), 0x08041848(Code_Near_Jump)
  0804184E  F87A              LDRB    R0, [R7,#0xB]
  08041850  B97A              LDRB    R1, [R7,#0xA]
  08041852  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041856  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804185A  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0804185E  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08041862  4068              LDR     R0, [R0,#4]
  08041864  EEF75AFF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041868  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804186A  F87A              LDRB    R0, [R7,#0xB]
  0804186C  B97A              LDRB    R1, [R7,#0xA]
  0804186E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041872  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041876  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0804187A  00EB8800          ADD.W   R0, R0, R8,LSL#2
  0804187E  4068              LDR     R0, [R0,#4]
loc_8041880:
  ; XREF IN: 0x080417E0(Code_Near_Jump), 0x0804182C(Code_Near_Jump)
  08041880  6860              STR     R0, [R5,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041882  0022              MOVS    R2, #0
  08041884  2946              MOV     R1, R5
  08041886  3046              MOV     R0, R6
  08041888  F8F7A4FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0804188C  BDE8F387          POP.W   {R0,R1,R4-R10,PC}
