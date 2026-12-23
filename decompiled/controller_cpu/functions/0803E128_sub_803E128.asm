; ============================================================================
; Function: sub_803E128
; Address:  0x0803E128 - 0x0803E2BE (size=406 bytes, chunks=1)
; Callers (2):
;   <- 0x0803B9A6 (sub_803B494) [Code_Near_Jump]
;   <- 0x08059024 (sub_8058FD8) [Code_Near_Call]
; Callees (7):
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802EEEC (sub_802EEEC) [Code_Near_Call]
; ============================================================================

sub_803E128:
  ; XREF IN: 0x08059024(Code_Near_Call)
  0803E128  2DE9F043          PUSH.W  {R4-R9,LR}
  0803E12C  83B0              SUB     SP, SP, #0xC
  0803E12E  0326              MOVS    R6, #3
  0803E130  0027              MOVS    R7, #0
  0803E132  DFF8F04C          LDR.W   R4, =unk_804C0E8  ; XREF OUT: 0x0803EE24:off_803EE24, 0x0804C0E8:unk_804C0E8
  0803E136  0023              MOVS    R3, #0
  0803E138  2246              MOV     R2, R4
  0803E13A  5A21              MOVS    R1, #0x5A ; 'Z'
  0803E13C  2920              MOVS    R0, #0x29 ; ')'
  0803E13E  FDF79BFF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  0803E142  DFF89C83          LDR.W   R8, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
  0803E146  08F2B305          ADDW    R5, R8, #0xB3
  0803E14A  6878              LDRB    R0, [R5,#(byte_200010F8 - 0x200010F7)]  ; XREF OUT: 0x200010F8:byte_200010F8
  0803E14C  78B1              CBZ     R0, loc_803E16E  ; XREF OUT: 0x0803E16E:loc_803E16E
  0803E14E  3320              MOVS    R0, #0x33 ; '3'
  0803E150  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  0803E154  7A20              MOVS    R0, #0x7A ; 'z'
  0803E156  8DF80500          STRB.W  R0, [SP,#0x28+var_23]
  0803E15A  ADF80670          STRH.W  R7, [SP,#0x28+var_22]
  0803E15E  DFF8C80C          LDR.W   R0, =unk_804C100  ; XREF OUT: 0x0803EE28:off_803EE28, 0x0804C100:unk_804C100
  0803E162  0290              STR     R0, [SP,#0x28+var_20]
  0803E164  0022              MOVS    R2, #0
  0803E166  02A9              ADD     R1, SP, #0x28+var_20
  0803E168  01A8              ADD     R0, SP, #0x28+var_24
  0803E16A  FCF7EEFA          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803E16E:
  ; XREF IN: 0x0803E14C(Code_Near_Jump)
  0803E16E  A878              LDRB    R0, [R5,#(byte_200010F9 - 0x200010F7)]  ; XREF OUT: 0x200010F9:byte_200010F9
  0803E170  78B1              CBZ     R0, loc_803E192  ; XREF OUT: 0x0803E192:loc_803E192
  0803E172  9720              MOVS    R0, #0x97
  0803E174  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  0803E178  7A20              MOVS    R0, #0x7A ; 'z'
  0803E17A  8DF80500          STRB.W  R0, [SP,#0x28+var_23]
  0803E17E  ADF80670          STRH.W  R7, [SP,#0x28+var_22]
  0803E182  DFF8A80C          LDR.W   R0, =unk_804C108  ; XREF OUT: 0x0803EE2C:off_803EE2C, 0x0804C108:unk_804C108
  0803E186  0290              STR     R0, [SP,#0x28+var_20]
  0803E188  0022              MOVS    R2, #0
  0803E18A  02A9              ADD     R1, SP, #0x28+var_20
  0803E18C  01A8              ADD     R0, SP, #0x28+var_24
  0803E18E  FCF7DCFA          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803E192:
  ; XREF IN: 0x0803E170(Code_Near_Jump)
  0803E192  0023              MOVS    R3, #0
  0803E194  04F10802          ADD.W   R2, R4, #8
  0803E198  5A21              MOVS    R1, #0x5A ; 'Z'
  0803E19A  9520              MOVS    R0, #0x95
  0803E19C  FDF76CFF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  0803E1A0  01A8              ADD     R0, SP, #0x28+var_24
  0803E1A2  0760              STR     R7, [R0]
  0803E1A4  E878              LDRB    R0, [R5,#(byte_200010FA - 0x200010F7)]  ; XREF OUT: 0x200010FA:byte_200010FA
  0803E1A6  0328              CMP     R0, #3
  0803E1A8  0AD0              BEQ     loc_803E1C0  ; XREF OUT: 0x0803E1C0:loc_803E1C0
  0803E1AA  0528              CMP     R0, #5
  0803E1AC  0BD0              BEQ     loc_803E1C6  ; XREF OUT: 0x0803E1C6:loc_803E1C6
  0803E1AE  0728              CMP     R0, #7
  0803E1B0  0CD0              BEQ     loc_803E1CC  ; XREF OUT: 0x0803E1CC:loc_803E1CC
  0803E1B2  0928              CMP     R0, #9
  0803E1B4  0DD0              BEQ     loc_803E1D2  ; XREF OUT: 0x0803E1D2:loc_803E1D2
  0803E1B6  0B28              CMP     R0, #0xB
  0803E1B8  0ED0              BEQ     loc_803E1D8  ; XREF OUT: 0x0803E1D8:loc_803E1D8
  0803E1BA  0D28              CMP     R0, #0xD
  0803E1BC  0ED0              BEQ     loc_803E1DC  ; XREF OUT: 0x0803E1DC:loc_803E1DC
  0803E1BE  12E0              B       loc_803E1E6  ; XREF OUT: 0x0803E1E6:loc_803E1E6
loc_803E1C0:
  ; XREF IN: 0x0803E1A8(Code_Near_Jump)
  0803E1C0  3B27              MOVS    R7, #0x3B ; ';'
  0803E1C2  1B21              MOVS    R1, #0x1B
  0803E1C4  0DE0              B       loc_803E1E2  ; XREF OUT: 0x0803E1E2:loc_803E1E2
loc_803E1C6:
  ; XREF IN: 0x0803E1AC(Code_Near_Jump)
  0803E1C6  3B27              MOVS    R7, #0x3B ; ';'
  0803E1C8  0F21              MOVS    R1, #0xF
  0803E1CA  0AE0              B       loc_803E1E2  ; XREF OUT: 0x0803E1E2:loc_803E1E2
loc_803E1CC:
  ; XREF IN: 0x0803E1B0(Code_Near_Jump)
  0803E1CC  3E27              MOVS    R7, #0x3E ; '>'
  0803E1CE  0921              MOVS    R1, #9
  0803E1D0  07E0              B       loc_803E1E2  ; XREF OUT: 0x0803E1E2:loc_803E1E2
loc_803E1D2:
  ; XREF IN: 0x0803E1B4(Code_Near_Jump)
  0803E1D2  3B27              MOVS    R7, #0x3B ; ';'
  0803E1D4  0721              MOVS    R1, #7
  0803E1D6  04E0              B       loc_803E1E2  ; XREF OUT: 0x0803E1E2:loc_803E1E2
loc_803E1D8:
  ; XREF IN: 0x0803E1B8(Code_Near_Jump)
  0803E1D8  3C27              MOVS    R7, #0x3C ; '<'
  0803E1DA  01E0              B       loc_803E1E0  ; XREF OUT: 0x0803E1E0:loc_803E1E0
loc_803E1DC:
  ; XREF IN: 0x0803E1BC(Code_Near_Jump)
  0803E1DC  0226              MOVS    R6, #2
  0803E1DE  3A27              MOVS    R7, #0x3A ; ':'
loc_803E1E0:
  ; XREF IN: 0x0803E1DA(Code_Near_Jump)
  0803E1E0  0521              MOVS    R1, #5
loc_803E1E2:
  ; XREF IN: 0x0803E1C4(Code_Near_Jump), 0x0803E1CA(Code_Near_Jump), 0x0803E1D0(Code_Near_Jump), 0x0803E1D6(Code_Near_Jump)
  0803E1E2  8DF80610          STRB.W  R1, [SP,#0x28+var_22]
loc_803E1E6:
  ; XREF IN: 0x0803E1BE(Code_Near_Jump)
  0803E1E6  0024              MOVS    R4, #0
  0803E1E8  DFF8449C          LDR.W   R9, =unk_804C118  ; XREF OUT: 0x0803EE30:off_803EE30, 0x0804C118:unk_804C118
  0803E1EC  0128              CMP     R0, #1
  0803E1EE  5BDB              BLT     loc_803E2A8  ; XREF OUT: 0x0803E2A8:loc_803E2A8
loc_803E1F0:
  ; XREF IN: 0x0803E2A6(Code_Near_Jump)
  0803E1F0  9DF80600          LDRB.W  R0, [SP,#0x28+var_22]
  0803E1F4  3018              ADDS    R0, R6, R0
  0803E1F6  04FB0070          MLA.W   R0, R4, R0, R7
  0803E1FA  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  0803E1FE  04EB0800          ADD.W   R0, R4, R8
  0803E202  90F8BB00          LDRB.W  R0, [R0,#0xBB]
  0803E206  C0F17801          RSB.W   R1, R0, #0x78 ; 'x'
  0803E20A  8DF80510          STRB.W  R1, [SP,#0x28+var_23]
  0803E20E  8DF80700          STRB.W  R0, [SP,#0x28+var_22+1]
  0803E212  1521              MOVS    R1, #0x15
  0803E214  01A8              ADD     R0, SP, #0x28+var_24
  0803E216  FCF739F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803E21A  98F8B300          LDRB.W  R0, [R8,#(byte_200010F7 - 0x20001044)]  ; XREF OUT: 0x200010F7:byte_200010F7
  0803E21E  401E              SUBS    R0, R0, #1
  0803E220  E978              LDRB    R1, [R5,#(byte_200010FA - 0x200010F7)]  ; XREF OUT: 0x200010FA:byte_200010FA
  0803E222  B4EB510F          CMP.W   R4, R1,LSR#1
  0803E226  13D1              BNE     loc_803E250  ; XREF OUT: 0x0803E250:loc_803E250
  0803E228  8442              CMP     R4, R0
  0803E22A  13D0              BEQ     loc_803E254  ; XREF OUT: 0x0803E254:loc_803E254
  0803E22C  0322              MOVS    R2, #3
  0803E22E  9DF80700          LDRB.W  R0, [SP,#0x28+var_22+1]
  0803E232  9DF80510          LDRB.W  R1, [SP,#0x28+var_23]
  0803E236  0818              ADDS    R0, R1, R0
  0803E238  811C              ADDS    R1, R0, #2
  0803E23A  C9B2              UXTB    R1, R1
  0803E23C  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  0803E240  9DF80630          LDRB.W  R3, [SP,#0x28+var_22]
  0803E244  00EB5300          ADD.W   R0, R0, R3,LSR#1
  0803E248  C0B2              UXTB    R0, R0
  0803E24A  F0F756FF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803E24E  26E0              B       loc_803E29E  ; XREF OUT: 0x0803E29E:loc_803E29E
loc_803E250:
  ; XREF IN: 0x0803E226(Code_Near_Jump)
  0803E250  8442              CMP     R4, R0
  0803E252  13D1              BNE     loc_803E27C  ; XREF OUT: 0x0803E27C:loc_803E27C
loc_803E254:
  ; XREF IN: 0x0803E22A(Code_Near_Jump)
  0803E254  0023              MOVS    R3, #0
  0803E256  9DF80700          LDRB.W  R0, [SP,#0x28+var_22+1]
  0803E25A  9DF80510          LDRB.W  R1, [SP,#0x28+var_23]
  0803E25E  0818              ADDS    R0, R1, R0
  0803E260  821C              ADDS    R2, R0, #2
  0803E262  D2B2              UXTB    R2, R2
  0803E264  9DF80600          LDRB.W  R0, [SP,#0x28+var_22]
  0803E268  9DF80410          LDRB.W  R1, [SP,#0x28+var_24]
  0803E26C  01EB5000          ADD.W   R0, R1, R0,LSR#1
  0803E270  811E              SUBS    R1, R0, #2
  0803E272  C9B2              UXTB    R1, R1
  0803E274  4846              MOV     R0, R9
  0803E276  C6F78EF9          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803E27A  10E0              B       loc_803E29E  ; XREF OUT: 0x0803E29E:loc_803E29E
loc_803E27C:
  ; XREF IN: 0x0803E252(Code_Near_Jump)
  0803E27C  0122              MOVS    R2, #1
  0803E27E  9DF80700          LDRB.W  R0, [SP,#0x28+var_22+1]
  0803E282  8019              ADDS    R0, R0, R6
  0803E284  9DF80510          LDRB.W  R1, [SP,#0x28+var_23]
  0803E288  0918              ADDS    R1, R1, R0
  0803E28A  C9B2              UXTB    R1, R1
  0803E28C  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  0803E290  9DF80630          LDRB.W  R3, [SP,#0x28+var_22]
  0803E294  00EB5300          ADD.W   R0, R0, R3,LSR#1
  0803E298  C0B2              UXTB    R0, R0
  0803E29A  F0F707FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
loc_803E29E:
  ; XREF IN: 0x0803E24E(Code_Near_Jump), 0x0803E27A(Code_Near_Jump)
  0803E29E  601C              ADDS    R0, R4, #1
  0803E2A0  C4B2              UXTB    R4, R0
  0803E2A2  E878              LDRB    R0, [R5,#(byte_200010FA - 0x200010F7)]  ; XREF OUT: 0x200010FA:byte_200010FA
  0803E2A4  8442              CMP     R4, R0
  0803E2A6  A3DB              BLT     loc_803E1F0  ; XREF OUT: 0x0803E1F0:loc_803E1F0
loc_803E2A8:
  ; XREF IN: 0x0803E1EE(Code_Near_Jump)
  0803E2A8  0120              MOVS    R0, #1
  0803E2AA  0090              STR     R0, [SP,#0x28+var_28]
  0803E2AC  0123              MOVS    R3, #1
  0803E2AE  5B22              MOVS    R2, #0x5B ; '['
  0803E2B0  6E21              MOVS    R1, #0x6E ; 'n'
  0803E2B2  3920              MOVS    R0, #0x39 ; '9'
  0803E2B4  F0F71AFE          BL      sub_802EEEC  ; XREF OUT: 0x0802EEEC:sub_802EEEC
loc_803E2B8:
  ; XREF IN: 0x0803B9A6(Code_Near_Jump)
  0803E2B8  03B0              ADD     SP, SP, #0xC
  0803E2BA  BDE8F083          POP.W   {R4-R9,PC}
