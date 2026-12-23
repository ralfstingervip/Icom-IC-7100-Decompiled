; ============================================================================
; Function: sub_804054E
; Address:  0x0804054E - 0x08040724 (size=470 bytes, chunks=1)
; Callers (1):
;   <- 0x08031CE2 (sub_8031BA6) [Code_Near_Call]
; Callees (9):
;   -> 0x0803E438 (sub_803E438) [Code_Near_Call]
;   -> 0x0805C4E0 (sub_805C4E0) [Code_Near_Call]
;   -> 0x0805CB94 (sub_805CB94) [Code_Near_Call]
;   -> 0x0805E284 (sub_805E284) [Code_Near_Call]
;   -> 0x0805E3B8 (sub_805E33A) [Code_Near_Call]
;   -> 0x0805F8B0 (sub_805F8B0) [Code_Near_Call]
;   -> 0x08065B5C (sub_8065B5C) [Code_Near_Call]
;   -> 0x08065E5C (sub_8065E5C) [Code_Near_Call]
;   -> 0x08066D40 (sub_8066D40) [Code_Near_Jump]
; ============================================================================

sub_804054E:
  ; XREF IN: 0x08031CE2(Code_Near_Call)
  0804054E  70B5              PUSH    {R4-R6,LR}
  08040550  FDF772FF          BL      sub_803E438  ; XREF OUT: 0x0803E438:sub_803E438
  08040554  7448              LDR     R0, =byte_20001F74  ; XREF OUT: 0x08040728:off_8040728, 0x20001F74:byte_20001F74
  08040556  754C              LDR     R4, =unk_20001044  ; XREF OUT: 0x0804072C:off_804072C, 0x20001044:unk_20001044
  08040558  04F10A01          ADD.W   R1, R4, #0xA
  0804055C  0A78              LDRB    R2, [R1]  ; XREF OUT: 0x2000104E:byte_2000104E
  0804055E  0270              STRB    R2, [R0]  ; XREF OUT: 0x20001F74:byte_20001F74
  08040560  04F19801          ADD.W   R1, R4, #0x98
  08040564  421C              ADDS    R2, R0, #1
  08040566  0B78              LDRB    R3, [R1]  ; XREF OUT: 0x200010DC:byte_200010DC
  08040568  1370              STRB    R3, [R2]  ; XREF OUT: 0x20001F75:byte_20001F75
  0804056A  04F19D01          ADD.W   R1, R4, #0x9D
  0804056E  0A78              LDRB    R2, [R1]  ; XREF OUT: 0x200010E1:byte_200010E1
  08040570  00F8022F          STRB.W  R2, [R0,#(byte_20001F76 - 0x20001F74)]!  ; XREF OUT: 0x20001F76:byte_20001F76
  08040574  0025              MOVS    R5, #0
  08040576  0FF2C016          ADR.W   R6, unk_8040738  ; XREF OUT: 0x08040738:unk_8040738
  0804057A  3046              MOV     R0, R6
  0804057C  A17A              LDRB    R1, [R4,#(byte_2000104E - 0x20001044)]  ; XREF OUT: 0x2000104E:byte_2000104E
loc_804057E:
  ; XREF IN: 0x080405B0(Code_Near_Jump)
  0804057E  10F8082B          LDRB.W  R2, [R0],#8
  08040582  8A42              CMP     R2, R1
  08040584  0DD1              BNE     loc_80405A2  ; XREF OUT: 0x080405A2:loc_80405A2
loc_8040586:
  ; XREF IN: 0x080405AA(Code_Near_Jump)
  08040586  06EBC500          ADD.W   R0, R6, R5,LSL#3
  0804058A  4068              LDR     R0, [R0,#4]
  0804058C  0200              MOVS    R2, R0
  0804058E  10D0              BEQ     loc_80405B2  ; XREF OUT: 0x080405B2:loc_80405B2
  08040590  1229              CMP     R1, #0x12
  08040592  04D0              BEQ     loc_804059E  ; XREF OUT: 0x0804059E:loc_804059E
  08040594  6649              LDR     R1, =byte_20001F72  ; XREF OUT: 0x08040730:off_8040730, 0x20001F72:byte_20001F72
  08040596  0022              MOVS    R2, #0
  08040598  0A70              STRB    R2, [R1]  ; XREF OUT: 0x20001F72:byte_20001F72
  0804059A  6649              LDR     R1, =byte_20001F73  ; XREF OUT: 0x08040734:off_8040734, 0x20001F73:byte_20001F73
  0804059C  0A70              STRB    R2, [R1]  ; XREF OUT: 0x20001F73:byte_20001F73
loc_804059E:
  ; XREF IN: 0x08040592(Code_Near_Jump)
  0804059E  8047              BLX     R0
  080405A0  07E0              B       loc_80405B2  ; XREF OUT: 0x080405B2:loc_80405B2
loc_80405A2:
  ; XREF IN: 0x08040584(Code_Near_Jump)
  080405A2  6D1C              ADDS    R5, R5, #1
  080405A4  10F8082B          LDRB.W  R2, [R0],#8
  080405A8  8A42              CMP     R2, R1
  080405AA  ECD0              BEQ     loc_8040586  ; XREF OUT: 0x08040586:loc_8040586
  080405AC  6D1C              ADDS    R5, R5, #1
  080405AE  222D              CMP     R5, #0x22 ; '"'
  080405B0  E5DB              BLT     loc_804057E  ; XREF OUT: 0x0804057E:loc_804057E
loc_80405B2:
  ; XREF IN: 0x0804058E(Code_Near_Jump), 0x080405A0(Code_Near_Jump)
  080405B2  16F83500          LDRB.W  R0, [R6,R5,LSL#3]
  080405B6  0128              CMP     R0, #1
  080405B8  18BF              IT NE
  080405BA  0228              CMPNE   R0, #2
  080405BC  31D1              BNE     loc_8040622  ; XREF OUT: 0x08040622:loc_8040622
  080405BE  0025              MOVS    R5, #0
  080405C0  0FF28420          ADR.W   R0, unk_8040848  ; XREF OUT: 0x08040848:unk_8040848
  080405C4  411C              ADDS    R1, R0, #(unk_8040849 - 0x8040848)  ; XREF OUT: 0x08040849:unk_8040849
  080405C6  94F89820          LDRB.W  R2, [R4,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
loc_80405CA:
  ; XREF IN: 0x08040620(Code_Near_Jump)
  080405CA  11F8083B          LDRB.W  R3, [R1],#8
  080405CE  9342              CMP     R3, R2
  080405D0  06D1              BNE     loc_80405E0  ; XREF OUT: 0x080405E0:loc_80405E0
loc_80405D2:
  ; XREF IN: 0x080405FC(Code_Near_Jump), 0x0804061A(Code_Near_Jump)
  080405D2  00EBC500          ADD.W   R0, R0, R5,LSL#3
  080405D6  4068              LDR     R0, [R0,#4]
  080405D8  0100              MOVS    R1, R0
  080405DA  22D0              BEQ     loc_8040622  ; XREF OUT: 0x08040622:loc_8040622
  080405DC  8047              BLX     R0
  080405DE  20E0              B       loc_8040622  ; XREF OUT: 0x08040622:loc_8040622
loc_80405E0:
  ; XREF IN: 0x080405D0(Code_Near_Jump)
  080405E0  6D1C              ADDS    R5, R5, #1
  080405E2  11F8083B          LDRB.W  R3, [R1],#8
  080405E6  9342              CMP     R3, R2
  080405E8  1EBF              ITTT NE
  080405EA  6D1C              ADDNE   R5, R5, #1
  080405EC  11F8083B          LDRBNE.W R3, [R1],#8
  080405F0  9342              CMPNE   R3, R2
  080405F2  1EBF              ITTT NE
  080405F4  6D1C              ADDNE   R5, R5, #1
  080405F6  11F8083B          LDRBNE.W R3, [R1],#8
  080405FA  9342              CMPNE   R3, R2
  080405FC  E9D0              BEQ     loc_80405D2  ; XREF OUT: 0x080405D2:loc_80405D2
  080405FE  6D1C              ADDS    R5, R5, #1
  08040600  11F8083B          LDRB.W  R3, [R1],#8
  08040604  9342              CMP     R3, R2
  08040606  1EBF              ITTT NE
  08040608  6D1C              ADDNE   R5, R5, #1
  0804060A  11F8083B          LDRBNE.W R3, [R1],#8
  0804060E  9342              CMPNE   R3, R2
  08040610  1EBF              ITTT NE
  08040612  6D1C              ADDNE   R5, R5, #1
  08040614  11F8083B          LDRBNE.W R3, [R1],#8
  08040618  9342              CMPNE   R3, R2
  0804061A  DAD0              BEQ     loc_80405D2  ; XREF OUT: 0x080405D2:loc_80405D2
  0804061C  6D1C              ADDS    R5, R5, #1
  0804061E  152D              CMP     R5, #0x15
  08040620  D3DB              BLT     loc_80405CA  ; XREF OUT: 0x080405CA:loc_80405CA
loc_8040622:
  ; XREF IN: 0x080405BC(Code_Near_Jump), 0x080405DA(Code_Near_Jump), 0x080405DE(Code_Near_Jump)
  08040622  0020              MOVS    R0, #0
  08040624  94F84A12          LDRB.W  R1, [R4,#(byte_2000128E - 0x20001044)]  ; XREF OUT: 0x2000128E:byte_2000128E
  08040628  0129              CMP     R1, #1
  0804062A  08D1              BNE     loc_804063E  ; XREF OUT: 0x0804063E:loc_804063E
loc_804062C:
  ; XREF IN: 0x08040648(Code_Near_Jump), 0x08040658(Code_Near_Jump)
  0804062C  0FF2C021          ADR.W   R1, unk_80408F0  ; XREF OUT: 0x080408F0:unk_80408F0
  08040630  01EBC000          ADD.W   R0, R1, R0,LSL#3
  08040634  4068              LDR     R0, [R0,#4]  ; XREF OUT: 0x080408F4:off_80408F4, 0x08040904:off_8040904, 0x0804091C:dword_804091C, 0x0805C4E1
  08040636  0100              MOVS    R1, R0
  08040638  0FD0              BEQ     loc_804065A  ; XREF OUT: 0x0804065A:loc_804065A
  0804063A  8047              BLX     R0 ; sub_805C4E0 sub_805CB94  ; XREF OUT: 0x0805C4E0:sub_805C4E0, 0x0805CB94:sub_805CB94
  0804063C  0DE0              B       loc_804065A  ; XREF OUT: 0x0804065A:loc_804065A
loc_804063E:
  ; XREF IN: 0x0804062A(Code_Near_Jump)
  0804063E  0120              MOVS    R0, #1
  08040640  0329              CMP     R1, #3
  08040642  1CBF              ITT NE
  08040644  0220              MOVNE   R0, #2
  08040646  0229              CMPNE   R1, #2
  08040648  F0D0              BEQ     loc_804062C  ; XREF OUT: 0x0804062C:loc_804062C
  0804064A  0320              MOVS    R0, #3
  0804064C  0429              CMP     R1, #4
  0804064E  1FBF              ITTTT NE
  08040650  0420              MOVNE   R0, #4
  08040652  0529              CMPNE   R1, #5
  08040654  0520              MOVNE   R0, #5
  08040656  0029              CMPNE   R1, #0
  08040658  E8D0              BEQ     loc_804062C  ; XREF OUT: 0x0804062C:loc_804062C
loc_804065A:
  ; XREF IN: 0x08040638(Code_Near_Jump), 0x0804063C(Code_Near_Jump)
  0804065A  0020              MOVS    R0, #0
  0804065C  94F81C13          LDRB.W  R1, [R4,#(byte_20001360 - 0x20001044)]  ; XREF OUT: 0x20001360:byte_20001360
  08040660  0129              CMP     R1, #1
  08040662  08D1              BNE     loc_8040676  ; XREF OUT: 0x08040676:loc_8040676
loc_8040664:
  ; XREF IN: 0x08040680(Code_Near_Jump), 0x0804068C(Code_Near_Jump), 0x0804069C(Code_Near_Jump)
  08040664  0FF2C021          ADR.W   R1, unk_8040928  ; XREF OUT: 0x08040928:unk_8040928
  08040668  01EBC000          ADD.W   R0, R1, R0,LSL#3
  0804066C  4068              LDR     R0, [R0,#4]  ; XREF OUT: 0x0804092C:off_804092C, 0x0804093C:off_804093C, 0x0804094C:off_804094C, 0x08040964:dword_8040964
  0804066E  0100              MOVS    R1, R0
  08040670  15D0              BEQ     loc_804069E  ; XREF OUT: 0x0804069E:loc_804069E
  08040672  8047              BLX     R0 ; sub_805E284 loc_805E3B8 sub_805F8B0  ; XREF OUT: 0x0805E284:sub_805E284, 0x0805E3B8:loc_805E3B8, 0x0805F8B0:sub_805F8B0
  08040674  13E0              B       loc_804069E  ; XREF OUT: 0x0804069E:loc_804069E
loc_8040676:
  ; XREF IN: 0x08040662(Code_Near_Jump)
  08040676  0120              MOVS    R0, #1
  08040678  0229              CMP     R1, #2
  0804067A  1CBF              ITT NE
  0804067C  0220              MOVNE   R0, #2
  0804067E  0329              CMPNE   R1, #3
  08040680  F0D0              BEQ     loc_8040664  ; XREF OUT: 0x08040664:loc_8040664
  08040682  0320              MOVS    R0, #3
  08040684  0429              CMP     R1, #4
  08040686  1CBF              ITT NE
  08040688  0420              MOVNE   R0, #4
  0804068A  0529              CMPNE   R1, #5
  0804068C  EAD0              BEQ     loc_8040664  ; XREF OUT: 0x08040664:loc_8040664
  0804068E  0520              MOVS    R0, #5
  08040690  0629              CMP     R1, #6
  08040692  1FBF              ITTTT NE
  08040694  0620              MOVNE   R0, #6
  08040696  0729              CMPNE   R1, #7
  08040698  0720              MOVNE   R0, #7
  0804069A  0029              CMPNE   R1, #0
  0804069C  E2D0              BEQ     loc_8040664  ; XREF OUT: 0x08040664:loc_8040664
loc_804069E:
  ; XREF IN: 0x08040670(Code_Near_Jump), 0x08040674(Code_Near_Jump)
  0804069E  0020              MOVS    R0, #0
  080406A0  94F87413          LDRB.W  R1, [R4,#(byte_200013B8 - 0x20001044)]  ; XREF OUT: 0x200013B8:byte_200013B8
  080406A4  0129              CMP     R1, #1
  080406A6  08D1              BNE     loc_80406BA  ; XREF OUT: 0x080406BA:loc_80406BA
loc_80406A8:
  ; XREF IN: 0x080406C4(Code_Near_Jump), 0x080406D4(Code_Near_Jump)
  080406A8  0FF2BC21          ADR.W   R1, unk_8040968  ; XREF OUT: 0x08040968:unk_8040968
  080406AC  01EBC000          ADD.W   R0, R1, R0,LSL#3
  080406B0  4068              LDR     R0, [R0,#4]  ; XREF OUT: 0x0804096C:off_804096C, 0x0804097C:off_804097C, 0x08040994:dword_8040994, 0x08065B5D
  080406B2  0100              MOVS    R1, R0
  080406B4  0FD0              BEQ     loc_80406D6  ; XREF OUT: 0x080406D6:loc_80406D6
  080406B6  8047              BLX     R0 ; sub_8065B5C sub_8065E5C  ; XREF OUT: 0x08065B5C:sub_8065B5C, 0x08065E5C:sub_8065E5C
  080406B8  0DE0              B       loc_80406D6  ; XREF OUT: 0x080406D6:loc_80406D6
loc_80406BA:
  ; XREF IN: 0x080406A6(Code_Near_Jump)
  080406BA  0120              MOVS    R0, #1
  080406BC  0329              CMP     R1, #3
  080406BE  1CBF              ITT NE
  080406C0  0220              MOVNE   R0, #2
  080406C2  0229              CMPNE   R1, #2
  080406C4  F0D0              BEQ     loc_80406A8  ; XREF OUT: 0x080406A8:loc_80406A8
  080406C6  0320              MOVS    R0, #3
  080406C8  0429              CMP     R1, #4
  080406CA  1FBF              ITTTT NE
  080406CC  0420              MOVNE   R0, #4
  080406CE  0529              CMPNE   R1, #5
  080406D0  0520              MOVNE   R0, #5
  080406D2  0029              CMPNE   R1, #0
  080406D4  E8D0              BEQ     loc_80406A8  ; XREF OUT: 0x080406A8:loc_80406A8
loc_80406D6:
  ; XREF IN: 0x080406B4(Code_Near_Jump), 0x080406B8(Code_Near_Jump)
  080406D6  0020              MOVS    R0, #0
  080406D8  04F27431          ADDW    R1, R4, #0x374
  080406DC  C97B              LDRB    R1, [R1,#(byte_200013C7 - 0x200013B8)]  ; XREF OUT: 0x200013C7:byte_200013C7
  080406DE  0FF2B822          ADR.W   R2, unk_8040998  ; XREF OUT: 0x08040998:unk_8040998
  080406E2  0129              CMP     R1, #1
  080406E4  09D1              BNE     loc_80406FA  ; XREF OUT: 0x080406FA:loc_80406FA
loc_80406E6:
  ; XREF IN: 0x08040706(Code_Near_Jump), 0x08040720(Code_Near_Jump)
  080406E6  0FF2B022          ADR.W   R2, unk_8040998  ; XREF OUT: 0x08040998:unk_8040998
  080406EA  02EBC000          ADD.W   R0, R2, R0,LSL#3
  080406EE  4068              LDR     R0, [R0,#4]  ; XREF OUT: 0x0804099C:off_804099C, 0x08066D41
  080406F0  0100              MOVS    R1, R0
  080406F2  16D0              BEQ     locret_8040722  ; XREF OUT: 0x08040722:locret_8040722
  080406F4  BDE87040          POP.W   {R4-R6,LR}
  080406F8  0047              BX      R0 ; sub_8066D40  ; XREF OUT: 0x08066D40:sub_8066D40
loc_80406FA:
  ; XREF IN: 0x080406E4(Code_Near_Jump)
  080406FA  0120              MOVS    R0, #1
  080406FC  0029              CMP     R1, #0
  080406FE  1EBF              ITTT NE
  08040700  0220              MOVNE   R0, #2
  08040702  137C              LDRBNE  R3, [R2,#(sub_80409A8 - 0x8040998)]  ; XREF OUT: 0x080409A8:sub_80409A8
  08040704  8B42              CMPNE   R3, R1
  08040706  EED0              BEQ     loc_80406E6  ; XREF OUT: 0x080406E6:loc_80406E6
  08040708  0320              MOVS    R0, #3
  0804070A  1032              ADDS    R2, #(sub_80409A8 - 0x8040998)  ; XREF OUT: 0x080409A8:sub_80409A8
  0804070C  137A              LDRB    R3, [R2,#(loc_80409B0 - 0x80409A8)]  ; XREF OUT: 0x080409B0:loc_80409B0
  0804070E  8B42              CMP     R3, R1
  08040710  1EBF              ITTT NE
  08040712  0420              MOVNE   R0, #4
  08040714  137C              LDRBNE  R3, [R2,#(loc_80409B8 - 0x80409A8)]  ; XREF OUT: 0x080409B8:loc_80409B8
  08040716  8B42              CMPNE   R3, R1
  08040718  1EBF              ITTT NE
  0804071A  0520              MOVNE   R0, #5
  0804071C  127E              LDRBNE  R2, [R2,#(loc_80409C0 - 0x80409A8)]  ; XREF OUT: 0x080409C0:loc_80409C0
  0804071E  8A42              CMPNE   R2, R1
  08040720  E1D0              BEQ     loc_80406E6  ; XREF OUT: 0x080406E6:loc_80406E6
locret_8040722:
  ; XREF IN: 0x080406F2(Code_Near_Jump)
  08040722  70BD              POP     {R4-R6,PC}
