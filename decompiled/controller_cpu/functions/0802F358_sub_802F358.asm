; ============================================================================
; Function: sub_802F358
; Address:  0x0802F358 - 0x0802F47E (size=300 bytes, chunks=2)
; Callers (5):
;   <- 0x0803CF98 (sub_803CECC) [Code_Near_Call]
;   <- 0x0803F32C (sub_803EEA4) [Code_Near_Call]
;   <- 0x0803FD48 (sub_803F890) [Code_Near_Call]
;   <- 0x08043CB0 (sub_8043B1C) [Code_Near_Call]
;   <- 0x08043F04 (sub_8043CC4) [Code_Near_Call]
; Callees (4):
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x0802F358..0x0802F47E ---
sub_802F358:
  ; XREF IN: 0x0803CF98(Code_Near_Call), 0x0803F32C(Code_Near_Call), 0x0803FD48(Code_Near_Call), 0x08043CB0(Code_Near_Call), 0x08043F04(Code_Near_Call)
  0802F358  2DE9F047          PUSH.W  {R4-R10,LR}
  0802F35C  84B0              SUB     SP, SP, #0x10
  0802F35E  0546              MOV     R5, R0
  0802F360  0E46              MOV     R6, R1
  0802F362  1746              MOV     R7, R2
  0802F364  9846              MOV     R8, R3
  0802F366  DDF83090          LDR.W   R9, [SP,#0x30+arg_0]
  0802F36A  6C1E              SUBS    R4, R5, #1
  0802F36C  8DF80840          STRB.W  R4, [SP,#0x30+var_28]
  0802F370  A81C              ADDS    R0, R5, #2
  0802F372  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0802F376  0021              MOVS    R1, #0
  0802F378  7878              LDRB    R0, [R7,#1]
  0802F37A  2138              SUBS    R0, #0x21 ; '!'
  0802F37C  5FFA80FA          UXTB.W  R10, R0
  0802F380  BAF1600F          CMP.W   R10, #0x60 ; '`'
  0802F384  52D2              BCS     loc_802F42C  ; XREF OUT: 0x0802F42C:loc_802F42C
  0802F386  0FF21820          ADR.W   R0, unk_802F5A0  ; XREF OUT: 0x0802F5A0:unk_802F5A0
  0802F38A  00EBCA00          ADD.W   R0, R0, R10,LSL#3
  0802F38E  4268              LDR     R2, [R0,#4]
  0802F390  42B1              CBZ     R2, loc_802F3A4  ; XREF OUT: 0x0802F3A4:loc_802F3A4
  0802F392  3A78              LDRB    R2, [R7]
  0802F394  2F2A              CMP     R2, #0x2F ; '/'
  0802F396  05D1              BNE     loc_802F3A4  ; XREF OUT: 0x0802F3A4:loc_802F3A4
  0802F398  4B46              MOV     R3, R9
  0802F39A  3246              MOV     R2, R6
  0802F39C  2946              MOV     R1, R5
  0802F39E  D5F7FAF8          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802F3A2  0121              MOVS    R1, #1
loc_802F3A4:
  ; XREF IN: 0x0802F390(Code_Near_Jump), 0x0802F396(Code_Near_Jump)
  0802F3A4  0FF2F840          ADR.W   R0, unk_802F8A0  ; XREF OUT: 0x0802F8A0:unk_802F8A0
  0802F3A8  00EBCA00          ADD.W   R0, R0, R10,LSL#3
  0802F3AC  4268              LDR     R2, [R0,#4]
  0802F3AE  002A              CMP     R2, #0
  0802F3B0  3BD0              BEQ     loc_802F42A  ; XREF OUT: 0x0802F42A:loc_802F42A
  0802F3B2  3A78              LDRB    R2, [R7]
  0802F3B4  5C2A              CMP     R2, #0x5C ; '\'
  0802F3B6  06D0              BEQ     loc_802F3C6  ; XREF OUT: 0x0802F3C6:loc_802F3C6
  0802F3B8  A2F14103          SUB.W   R3, R2, #0x41 ; 'A'
  0802F3BC  1A2B              CMP     R3, #0x1A
  0802F3BE  24BF              ITT CS
  0802F3C0  303A              SUBCS   R2, #0x30 ; '0'
  0802F3C2  0A2A              CMPCS   R2, #0xA
  0802F3C4  31D2              BCS     loc_802F42A  ; XREF OUT: 0x0802F42A:loc_802F42A
loc_802F3C6:
  ; XREF IN: 0x0802F3B6(Code_Near_Jump)
  0802F3C6  4B46              MOV     R3, R9
  0802F3C8  3246              MOV     R2, R6
  0802F3CA  2946              MOV     R1, R5
  0802F3CC  D5F7E3F8          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802F3D0  3878              LDRB    R0, [R7]
  0802F3D2  5C28              CMP     R0, #0x5C ; '\'
  0802F3D4  51D0              BEQ     loc_802F47A  ; XREF OUT: 0x0802F47A:loc_802F47A
  0802F3D6  751E              SUBS    R5, R6, #1
  0802F3D8  761E              SUBS    R6, R6, #1
  0802F3DA  B9F1010F          CMP.W   R9, #1
  0802F3DE  15D1              BNE     loc_802F40C  ; XREF OUT: 0x0802F40C:loc_802F40C
  0802F3E0  0823              MOVS    R3, #8
  0802F3E2  0722              MOVS    R2, #7
  0802F3E4  F1B2              UXTB    R1, R6
  0802F3E6  E0B2              UXTB    R0, R4
  0802F3E8  00F039FE          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0802F3EC  0120              MOVS    R0, #1
  0802F3EE  0090              STR     R0, [SP,#0x30+var_30]
  0802F3F0  0823              MOVS    R3, #8
  0802F3F2  0722              MOVS    R2, #7
  0802F3F4  F1B2              UXTB    R1, R6
  0802F3F6  E0B2              UXTB    R0, R4
  0802F3F8  00F0F6FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0802F3FC  0120              MOVS    R0, #1
  0802F3FE  0190              STR     R0, [SP,#0x30+var_2C]
  0802F400  6DB2              SXTB    R5, R5
  0802F402  0095              STR     R5, [SP,#0x30+var_30]
  0802F404  02AB              ADD     R3, SP, #0x30+var_28
  0802F406  0122              MOVS    R2, #1
  0802F408  3946              MOV     R1, R7
  0802F40A  34E0              B       loc_802F476  ; XREF OUT: 0x0802F476:loc_802F476
loc_802F40C:
  ; XREF IN: 0x0802F3DE(Code_Near_Jump)
  0802F40C  0823              MOVS    R3, #8
  0802F40E  0722              MOVS    R2, #7
  0802F410  F1B2              UXTB    R1, R6
  0802F412  E0B2              UXTB    R0, R4
  0802F414  00F023FE          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0802F418  CDF80490          STR.W   R9, [SP,#0x30+var_2C]
  0802F41C  6DB2              SXTB    R5, R5
  0802F41E  0095              STR     R5, [SP,#0x30+var_30]
  0802F420  02AB              ADD     R3, SP, #0x30+var_28
  0802F422  0122              MOVS    R2, #1
  0802F424  3946              MOV     R1, R7
  0802F426  0120              MOVS    R0, #1
  0802F428  25E0              B       loc_802F476  ; XREF OUT: 0x0802F476:loc_802F476
loc_802F42A:
  ; XREF IN: 0x0802F3B0(Code_Near_Jump), 0x0802F3C4(Code_Near_Jump)
  0802F42A  31BB              CBNZ    R1, loc_802F47A  ; XREF OUT: 0x0802F47A:loc_802F47A
loc_802F42C:
  ; XREF IN: 0x0802F384(Code_Near_Jump)
  0802F42C  B8F1000F          CMP.W   R8, #0
  0802F430  23D0              BEQ     loc_802F47A  ; XREF OUT: 0x0802F47A:loc_802F47A
  0802F432  4B46              MOV     R3, R9
  0802F434  721C              ADDS    R2, R6, #1
  0802F436  D2B2              UXTB    R2, R2
  0802F438  E1B2              UXTB    R1, R4
  0802F43A  0FF26470          ADR.W   R0, unk_802FBA0  ; XREF OUT: 0x0802FBA0:unk_802FBA0
  0802F43E  D5F7AAF8          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802F442  3878              LDRB    R0, [R7]
  0802F444  A0F12101          SUB.W   R1, R0, #0x21 ; '!'
  0802F448  5E29              CMP     R1, #0x5E ; '^'
  0802F44A  28BF              IT CS
  0802F44C  2020              MOVCS   R0, #0x20 ; ' '
  0802F44E  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0802F452  7878              LDRB    R0, [R7,#1]
  0802F454  0DF10A01          ADD.W   R1, SP, #0x30+var_26
  0802F458  A0F12102          SUB.W   R2, R0, #0x21 ; '!'
  0802F45C  5E2A              CMP     R2, #0x5E ; '^'
  0802F45E  28BF              IT CS
  0802F460  2020              MOVCS   R0, #0x20 ; ' '
  0802F462  4870              STRB    R0, [R1,#1]
  0802F464  CDF80490          STR.W   R9, [SP,#0x30+var_2C]
  0802F468  301D              ADDS    R0, R6, #4
  0802F46A  40B2              SXTB    R0, R0
  0802F46C  0090              STR     R0, [SP,#0x30+var_30]
  0802F46E  0DF10903          ADD.W   R3, SP, #0x30+var_27
  0802F472  0222              MOVS    R2, #2
  0802F474  0120              MOVS    R0, #1
loc_802F476:
  ; XREF IN: 0x0802F40A(Code_Near_Jump), 0x0802F428(Code_Near_Jump)
  0802F476  D5F793FB          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
loc_802F47A:
  ; XREF IN: 0x0802F3D4(Code_Near_Jump), 0x0802F42A(Code_Near_Jump), 0x0802F430(Code_Near_Jump)
  0802F47A  00F0D5BD          B.W     loc_8030028  ; XREF OUT: 0x08030028:loc_8030028
; --- Chunk 0x08030028..0x0803002E ---
loc_8030028:
  ; XREF IN: 0x0802F47A(Code_Near_Jump)
  08030028  04B0              ADD     SP, SP, #0x10
  0803002A  BDE8F087          POP.W   {R4-R10,PC}
