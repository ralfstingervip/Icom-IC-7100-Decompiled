; ============================================================================
; Function: sub_803AF92
; Address:  0x0803AF92 - 0x0803B1E6 (size=596 bytes, chunks=1)
; Callers (3):
;   <- 0x08033D26 (sub_8033990) [Code_Near_Call]
;   <- 0x08034660 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034CFC (sub_80348F4) [Code_Near_Call]
; Callees (3):
;   -> 0x0802E240 (sub_802E240) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Jump]
; ============================================================================

sub_803AF92:
  ; XREF IN: 0x08033D26(Code_Near_Call), 0x08034660(Code_Near_Call), 0x08034CFC(Code_Near_Call)
  0803AF92  2DE9F14F          PUSH.W  {R0,R4-R11,LR}
  0803AF96  84B0              SUB     SP, SP, #0x10
  0803AF98  0C46              MOV     R4, R1
  0803AF9A  9246              MOV     R10, R2
  0803AF9C  1E46              MOV     R6, R3
  0803AF9E  0028              CMP     R0, #0
  0803AFA0  1CBF              ITT NE
  0803AFA2  002C              CMPNE   R4, #0
  0803AFA4  002E              CMPNE   R6, #0
  0803AFA6  00F01B81          BEQ.W   loc_803B1E0  ; XREF OUT: 0x0803B1E0:loc_803B1E0
  0803AFAA  2078              LDRB    R0, [R4]
  0803AFAC  0128              CMP     R0, #1
  0803AFAE  02D0              BEQ     loc_803AFB6  ; XREF OUT: 0x0803AFB6:loc_803AFB6
  0803AFB0  0228              CMP     R0, #2
  0803AFB2  1BD0              BEQ     loc_803AFEC  ; XREF OUT: 0x0803AFEC:loc_803AFEC
  0803AFB4  32E0              B       loc_803B01C  ; XREF OUT: 0x0803B01C:loc_803B01C
loc_803AFB6:
  ; XREF IN: 0x0803AFAE(Code_Near_Jump)
  0803AFB6  DFF808BA          LDR.W   R11, =byte_8049FD0  ; XREF OUT: 0x0803B9C0:off_803B9C0, 0x08049FD0:byte_8049FD0
  0803AFBA  4FF00208          MOV.W   R8, #2
  0803AFBE  3020              MOVS    R0, #0x30 ; '0'
  0803AFC0  8DF80700          STRB.W  R0, [SP,#0x38+var_31]
  0803AFC4  6520              MOVS    R0, #0x65 ; 'e'
  0803AFC6  8DF80600          STRB.W  R0, [SP,#0x38+var_32]
  0803AFCA  6220              MOVS    R0, #0x62 ; 'b'
  0803AFCC  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  0803AFD0  9720              MOVS    R0, #0x97
  0803AFD2  8DF80500          STRB.W  R0, [SP,#0x38+var_33]
  0803AFD6  5220              MOVS    R0, #0x52 ; 'R'
  0803AFD8  8DF80400          STRB.W  R0, [SP,#0x38+var_34]
  0803AFDC  0020              MOVS    R0, #0
  0803AFDE  8DF80300          STRB.W  R0, [SP,#0x38+var_35]
  0803AFE2  8720              MOVS    R0, #0x87
  0803AFE4  8DF80200          STRB.W  R0, [SP,#0x38+var_36]
  0803AFE8  0020              MOVS    R0, #0
  0803AFEA  31E0              B       loc_803B050  ; XREF OUT: 0x0803B050:loc_803B050
loc_803AFEC:
  ; XREF IN: 0x0803AFB2(Code_Near_Jump)
  0803AFEC  DFF8D4B9          LDR.W   R11, =byte_8049DB4  ; XREF OUT: 0x0803B9C4:off_803B9C4, 0x08049DB4:byte_8049DB4
  0803AFF0  4FF00208          MOV.W   R8, #2
  0803AFF4  2F20              MOVS    R0, #0x2F ; '/'
  0803AFF6  8DF80700          STRB.W  R0, [SP,#0x38+var_31]
  0803AFFA  6120              MOVS    R0, #0x61 ; 'a'
  0803AFFC  8DF80600          STRB.W  R0, [SP,#0x38+var_32]
  0803B000  4D20              MOVS    R0, #0x4D ; 'M'
  0803B002  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  0803B006  7F20              MOVS    R0, #0x7F
  0803B008  8DF80500          STRB.W  R0, [SP,#0x38+var_33]
  0803B00C  3E20              MOVS    R0, #0x3E ; '>'
  0803B00E  8DF80400          STRB.W  R0, [SP,#0x38+var_34]
  0803B012  1120              MOVS    R0, #0x11
  0803B014  8DF80300          STRB.W  R0, [SP,#0x38+var_35]
  0803B018  7020              MOVS    R0, #0x70 ; 'p'
  0803B01A  16E0              B       loc_803B04A  ; XREF OUT: 0x0803B04A:loc_803B04A
loc_803B01C:
  ; XREF IN: 0x0803AFB4(Code_Near_Jump)
  0803B01C  DFF8A8B9          LDR.W   R11, =byte_804A330  ; XREF OUT: 0x0803B9C8:off_803B9C8, 0x0804A330:byte_804A330
  0803B020  4FF00308          MOV.W   R8, #3
  0803B024  4120              MOVS    R0, #0x41 ; 'A'
  0803B026  8DF80700          STRB.W  R0, [SP,#0x38+var_31]
  0803B02A  8820              MOVS    R0, #0x88
  0803B02C  8DF80600          STRB.W  R0, [SP,#0x38+var_32]
  0803B030  4720              MOVS    R0, #0x47 ; 'G'
  0803B032  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  0803B036  8E20              MOVS    R0, #0x8E
  0803B038  8DF80500          STRB.W  R0, [SP,#0x38+var_33]
  0803B03C  3120              MOVS    R0, #0x31 ; '1'
  0803B03E  8DF80400          STRB.W  R0, [SP,#0x38+var_34]
  0803B042  1120              MOVS    R0, #0x11
  0803B044  8DF80300          STRB.W  R0, [SP,#0x38+var_35]
  0803B048  7820              MOVS    R0, #0x78 ; 'x'
loc_803B04A:
  ; XREF IN: 0x0803B01A(Code_Near_Jump)
  0803B04A  8DF80200          STRB.W  R0, [SP,#0x38+var_36]
  0803B04E  1120              MOVS    R0, #0x11
loc_803B050:
  ; XREF IN: 0x0803AFEA(Code_Near_Jump)
  0803B050  8DF80100          STRB.W  R0, [SP,#0x38+var_37]
  0803B054  0498              LDR     R0, [SP,#0x38+var_28]
  0803B056  0578              LDRB    R5, [R0]
  0803B058  4078              LDRB    R0, [R0,#1]
  0803B05A  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803B05E  0327              MOVS    R7, #3
loc_803B060:
  ; XREF IN: 0x0803B098(Code_Near_Jump)
  0803B060  6068              LDR     R0, [R4,#4]
  0803B062  0078              LDRB    R0, [R0]
  0803B064  F3F7ECF8          BL      sub_802E240  ; XREF OUT: 0x0802E240:sub_802E240
  0803B068  8146              MOV     R9, R0
  0803B06A  B9F1FF0F          CMP.W   R9, #0xFF
  0803B06E  0AD0              BEQ     loc_803B086  ; XREF OUT: 0x0803B086:loc_803B086
  0803B070  5346              MOV     R3, R10
  0803B072  9DF80820          LDRB.W  R2, [SP,#0x38+var_30]
  0803B076  2946              MOV     R1, R5
  0803B078  0BEBC900          ADD.W   R0, R11, R9,LSL#3
  0803B07C  C9F78BFA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803B080  1BF83900          LDRB.W  R0, [R11,R9,LSL#3]
  0803B084  01E0              B       loc_803B08A  ; XREF OUT: 0x0803B08A:loc_803B08A
loc_803B086:
  ; XREF IN: 0x0803B06E(Code_Near_Jump)
  0803B086  9BF80000          LDRB.W  R0, [R11]  ; XREF OUT: 0x08049DB4:byte_8049DB4, 0x08049FD0:byte_8049FD0, 0x0804A330:byte_804A330
loc_803B08A:
  ; XREF IN: 0x0803B084(Code_Near_Jump)
  0803B08A  4044              ADD     R0, R8
  0803B08C  2818              ADDS    R0, R5, R0
  0803B08E  C5B2              UXTB    R5, R0
  0803B090  6068              LDR     R0, [R4,#4]
  0803B092  401C              ADDS    R0, R0, #1
  0803B094  6060              STR     R0, [R4,#4]
  0803B096  7F1E              SUBS    R7, R7, #1
  0803B098  E2D1              BNE     loc_803B060  ; XREF OUT: 0x0803B060:loc_803B060
  0803B09A  012E              CMP     R6, #1
  0803B09C  0ED0              BEQ     loc_803B0BC  ; XREF OUT: 0x0803B0BC:loc_803B0BC
  0803B09E  3006              LSLS    R0, R6, #0x18
  0803B0A0  0CD5              BPL     loc_803B0BC  ; XREF OUT: 0x0803B0BC:loc_803B0BC
  0803B0A2  5346              MOV     R3, R10
  0803B0A4  9DF80820          LDRB.W  R2, [SP,#0x38+var_30]
  0803B0A8  0498              LDR     R0, [SP,#0x38+var_28]
  0803B0AA  0078              LDRB    R0, [R0]
  0803B0AC  9DF80710          LDRB.W  R1, [SP,#0x38+var_31]
  0803B0B0  0918              ADDS    R1, R1, R0
  0803B0B2  C9B2              UXTB    R1, R1
  0803B0B4  0BF15000          ADD.W   R0, R11, #0x50 ; 'P'
  0803B0B8  C9F76DFA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_803B0BC:
  ; XREF IN: 0x0803B09C(Code_Near_Jump), 0x0803B0A0(Code_Near_Jump)
  0803B0BC  9DF80050          LDRB.W  R5, [SP,#0x38+var_38]
  0803B0C0  0498              LDR     R0, [SP,#0x38+var_28]
  0803B0C2  4078              LDRB    R0, [R0,#1]
  0803B0C4  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  0803B0C8  0327              MOVS    R7, #3
loc_803B0CA:
  ; XREF IN: 0x0803B102(Code_Near_Jump)
  0803B0CA  6068              LDR     R0, [R4,#4]
  0803B0CC  0078              LDRB    R0, [R0]
  0803B0CE  F3F7B7F8          BL      sub_802E240  ; XREF OUT: 0x0802E240:sub_802E240
  0803B0D2  8146              MOV     R9, R0
  0803B0D4  B9F1FF0F          CMP.W   R9, #0xFF
  0803B0D8  0AD0              BEQ     loc_803B0F0  ; XREF OUT: 0x0803B0F0:loc_803B0F0
  0803B0DA  5346              MOV     R3, R10
  0803B0DC  9DF80020          LDRB.W  R2, [SP,#0x38+var_38]
  0803B0E0  2946              MOV     R1, R5
  0803B0E2  0BEBC900          ADD.W   R0, R11, R9,LSL#3
  0803B0E6  C9F756FA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803B0EA  1BF83900          LDRB.W  R0, [R11,R9,LSL#3]
  0803B0EE  01E0              B       loc_803B0F4  ; XREF OUT: 0x0803B0F4:loc_803B0F4
loc_803B0F0:
  ; XREF IN: 0x0803B0D8(Code_Near_Jump)
  0803B0F0  9BF80000          LDRB.W  R0, [R11]  ; XREF OUT: 0x08049DB4:byte_8049DB4, 0x08049FD0:byte_8049FD0, 0x0804A330:byte_804A330
loc_803B0F4:
  ; XREF IN: 0x0803B0EE(Code_Near_Jump)
  0803B0F4  4044              ADD     R0, R8
  0803B0F6  2818              ADDS    R0, R5, R0
  0803B0F8  C5B2              UXTB    R5, R0
  0803B0FA  6068              LDR     R0, [R4,#4]
  0803B0FC  401C              ADDS    R0, R0, #1
  0803B0FE  6060              STR     R0, [R4,#4]
  0803B100  7F1E              SUBS    R7, R7, #1
  0803B102  E2D1              BNE     loc_803B0CA  ; XREF OUT: 0x0803B0CA:loc_803B0CA
  0803B104  012E              CMP     R6, #1
  0803B106  10D0              BEQ     loc_803B12A  ; XREF OUT: 0x0803B12A:loc_803B12A
  0803B108  F005              LSLS    R0, R6, #0x17
  0803B10A  0CD5              BPL     loc_803B126  ; XREF OUT: 0x0803B126:loc_803B126
  0803B10C  5346              MOV     R3, R10
  0803B10E  9DF80020          LDRB.W  R2, [SP,#0x38+var_38]
  0803B112  0498              LDR     R0, [SP,#0x38+var_28]
  0803B114  0078              LDRB    R0, [R0]
  0803B116  9DF80610          LDRB.W  R1, [SP,#0x38+var_32]
  0803B11A  0918              ADDS    R1, R1, R0
  0803B11C  C9B2              UXTB    R1, R1
  0803B11E  0BF15000          ADD.W   R0, R11, #0x50 ; 'P'
  0803B122  C9F738FA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_803B126:
  ; XREF IN: 0x0803B10A(Code_Near_Jump)
  0803B126  102E              CMP     R6, #0x10
  0803B128  1FD0              BEQ     loc_803B16A  ; XREF OUT: 0x0803B16A:loc_803B16A
loc_803B12A:
  ; XREF IN: 0x0803B106(Code_Near_Jump)
  0803B12A  B006              LSLS    R0, R6, #0x1A
  0803B12C  0DD5              BPL     loc_803B14A  ; XREF OUT: 0x0803B14A:loc_803B14A
  0803B12E  DFF89C08          LDR.W   R0, =unk_804BCB4  ; XREF OUT: 0x0803B9CC:off_803B9CC, 0x0804BCB4:unk_804BCB4
  0803B132  DFF88C18          LDR.W   R1, =byte_8049FD0  ; XREF OUT: 0x0803B9C0:off_803B9C0, 0x08049FD0:byte_8049FD0
  0803B136  8B45              CMP     R11, R1
  0803B138  5346              MOV     R3, R10
  0803B13A  9DF80320          LDRB.W  R2, [SP,#0x38+var_35]
  0803B13E  9DF80410          LDRB.W  R1, [SP,#0x38+var_34]
  0803B142  08BF              IT EQ
  0803B144  0830              ADDEQ   R0, #8
  0803B146  C9F726FA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_803B14A:
  ; XREF IN: 0x0803B12C(Code_Near_Jump)
  0803B14A  7006              LSLS    R0, R6, #0x19
  0803B14C  0DD5              BPL     loc_803B16A  ; XREF OUT: 0x0803B16A:loc_803B16A
  0803B14E  DFF87C08          LDR.W   R0, =unk_804BCB4  ; XREF OUT: 0x0803B9CC:off_803B9CC, 0x0804BCB4:unk_804BCB4
  0803B152  DFF86C18          LDR.W   R1, =byte_8049FD0  ; XREF OUT: 0x0803B9C0:off_803B9C0, 0x08049FD0:byte_8049FD0
  0803B156  8B45              CMP     R11, R1
  0803B158  5346              MOV     R3, R10
  0803B15A  9DF80120          LDRB.W  R2, [SP,#0x38+var_37]
  0803B15E  9DF80210          LDRB.W  R1, [SP,#0x38+var_36]
  0803B162  08BF              IT EQ
  0803B164  0830              ADDEQ   R0, #8
  0803B166  C9F716FA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_803B16A:
  ; XREF IN: 0x0803B128(Code_Near_Jump), 0x0803B14C(Code_Near_Jump)
  0803B16A  9DF80560          LDRB.W  R6, [SP,#0x38+var_33]
  0803B16E  0498              LDR     R0, [SP,#0x38+var_28]
  0803B170  4578              LDRB    R5, [R0,#1]
  0803B172  0227              MOVS    R7, #2
loc_803B174:
  ; XREF IN: 0x0803B1AA(Code_Near_Jump)
  0803B174  6068              LDR     R0, [R4,#4]
  0803B176  0078              LDRB    R0, [R0]
  0803B178  F3F762F8          BL      sub_802E240  ; XREF OUT: 0x0802E240:sub_802E240
  0803B17C  8146              MOV     R9, R0
  0803B17E  B9F1FF0F          CMP.W   R9, #0xFF
  0803B182  09D0              BEQ     loc_803B198  ; XREF OUT: 0x0803B198:loc_803B198
  0803B184  5346              MOV     R3, R10
  0803B186  2A46              MOV     R2, R5
  0803B188  3146              MOV     R1, R6
  0803B18A  0BEBC900          ADD.W   R0, R11, R9,LSL#3
  0803B18E  C9F702FA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803B192  1BF83900          LDRB.W  R0, [R11,R9,LSL#3]
  0803B196  01E0              B       loc_803B19C  ; XREF OUT: 0x0803B19C:loc_803B19C
loc_803B198:
  ; XREF IN: 0x0803B182(Code_Near_Jump)
  0803B198  9BF80000          LDRB.W  R0, [R11]  ; XREF OUT: 0x08049DB4:byte_8049DB4, 0x08049FD0:byte_8049FD0, 0x0804A330:byte_804A330
loc_803B19C:
  ; XREF IN: 0x0803B196(Code_Near_Jump)
  0803B19C  4044              ADD     R0, R8
  0803B19E  3618              ADDS    R6, R6, R0
  0803B1A0  F6B2              UXTB    R6, R6
  0803B1A2  6068              LDR     R0, [R4,#4]
  0803B1A4  401C              ADDS    R0, R0, #1
  0803B1A6  6060              STR     R0, [R4,#4]
  0803B1A8  7F1E              SUBS    R7, R7, #1
  0803B1AA  E3D1              BNE     loc_803B174  ; XREF OUT: 0x0803B174:loc_803B174
  0803B1AC  2078              LDRB    R0, [R4]
  0803B1AE  38B9              CBNZ    R0, loc_803B1C0  ; XREF OUT: 0x0803B1C0:loc_803B1C0
  0803B1B0  DFF80CB8          LDR.W   R11, =byte_8049FD0  ; XREF OUT: 0x0803B9C0:off_803B9C0, 0x08049FD0:byte_8049FD0
  0803B1B4  761E              SUBS    R6, R6, #1
  0803B1B6  F6B2              UXTB    R6, R6
  0803B1B8  0498              LDR     R0, [SP,#0x38+var_28]
  0803B1BA  4078              LDRB    R0, [R0,#1]
  0803B1BC  00F10905          ADD.W   R5, R0, #9
loc_803B1C0:
  ; XREF IN: 0x0803B1AE(Code_Near_Jump)
  0803B1C0  6068              LDR     R0, [R4,#4]
  0803B1C2  0078              LDRB    R0, [R0]
  0803B1C4  F3F73CF8          BL      sub_802E240  ; XREF OUT: 0x0802E240:sub_802E240
  0803B1C8  FF28              CMP     R0, #0xFF
  0803B1CA  09D0              BEQ     loc_803B1E0  ; XREF OUT: 0x0803B1E0:loc_803B1E0
  0803B1CC  5346              MOV     R3, R10
  0803B1CE  EAB2              UXTB    R2, R5
  0803B1D0  3146              MOV     R1, R6
  0803B1D2  0BEBC000          ADD.W   R0, R11, R0,LSL#3
  0803B1D6  05B0              ADD     SP, SP, #0x14
  0803B1D8  BDE8F04F          POP.W   {R4-R11,LR}
  0803B1DC  C9F7DBB9          B.W     sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_803B1E0:
  ; XREF IN: 0x0803AFA6(Code_Near_Jump), 0x0803B1CA(Code_Near_Jump)
  0803B1E0  05B0              ADD     SP, SP, #0x14
  0803B1E2  BDE8F08F          POP.W   {R4-R11,PC}
