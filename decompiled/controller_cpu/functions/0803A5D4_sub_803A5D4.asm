; ============================================================================
; Function: sub_803A5D4
; Address:  0x0803A5D4 - 0x0803A65E (size=138 bytes, chunks=1)
; Callers (386):
;   <- 0x08031C92 (sub_8031BA6) [Code_Near_Call]
;   <- 0x08031CD8 (sub_8031BA6) [Code_Near_Call]
;   <- 0x08033C62 (sub_8033990) [Code_Near_Call]
;   <- 0x08033C98 (sub_8033990) [Code_Near_Call]
;   <- 0x08034456 (sub_80343B4) [Code_Near_Call]
;   <- 0x0803447C (sub_80343B4) [Code_Near_Call]
;   <- 0x080344A2 (sub_80343B4) [Code_Near_Call]
;   <- 0x080344C8 (sub_80343B4) [Code_Near_Call]
;   <- 0x080344EE (sub_80343B4) [Code_Near_Call]
;   <- 0x08034514 (sub_80343B4) [Code_Near_Call]
;   <- 0x0803453A (sub_80343B4) [Code_Near_Call]
;   <- 0x08034560 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034586 (sub_80343B4) [Code_Near_Call]
;   <- 0x080345AC (sub_80343B4) [Code_Near_Call]
;   <- 0x080345EC (sub_80343B4) [Code_Near_Call]
;   <- 0x08034996 (sub_80348F4) [Code_Near_Call]
;   <- 0x080349BC (sub_80348F4) [Code_Near_Call]
;   <- 0x080349E2 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034A08 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034A2E (sub_80348F4) [Code_Near_Call]
;   <- 0x08034A54 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034A7A (sub_80348F4) [Code_Near_Call]
;   <- 0x08034AA0 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034AC6 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034AEC (sub_80348F4) [Code_Near_Call]
;   <- 0x08034B12 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034B38 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034B60 (sub_80348F4) [Code_Near_Call]
;   <- 0x08034C62 (sub_80348F4) [Code_Near_Call]
;   <- 0x08035322 (sub_803520E) [Code_Near_Call]
;   <- 0x0803547A (sub_803520E) [Code_Near_Call]
;   <- 0x080354B0 (sub_803520E) [Code_Near_Call]
;   <- 0x08035536 (sub_803520E) [Code_Near_Call]
;   <- 0x0803556C (sub_803520E) [Code_Near_Call]
;   <- 0x080357EA (sub_803520E) [Code_Near_Call]
;   <- 0x08035820 (sub_803520E) [Code_Near_Call]
;   <- 0x080358A6 (sub_803520E) [Code_Near_Call]
;   <- 0x080358DC (sub_803520E) [Code_Near_Call]
;   <- 0x08035962 (sub_803520E) [Code_Near_Call]
;   <- 0x08035A7C (sub_803520E) [Code_Near_Call]
;   <- 0x0803627C (sub_8036142) [Code_Near_Call]
;   <- 0x0803665E (sub_8036142) [Code_Near_Call]
;   <- 0x080366F6 (sub_8036142) [Code_Near_Call]
;   <- 0x08036756 (sub_8036142) [Code_Near_Call]
;   <- 0x0803679C (sub_8036142) [Code_Near_Call]
;   <- 0x08036824 (sub_8036142) [Code_Near_Call]
;   <- 0x0803737A (sub_8036142) [Code_Near_Call]
;   <- 0x0803744C (sub_8036142) [Code_Near_Call]
;   <- 0x08037DE6 (sub_8036142) [Code_Near_Call]
;   <- 0x08037E98 (sub_8036142) [Code_Near_Call]
;   ... (336 more callers)
; Callees (2):
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

sub_803A5D4:
  ; XREF IN: 0x08031C92(Code_Near_Call), 0x08031CD8(Code_Near_Call), 0x08033C62(Code_Near_Call), 0x08033C98(Code_Near_Call), 0x08034456(Code_Near_Call), 0x0803447C(Code_Near_Call), 0x080344A2(Code_Near_Call), 0x080344C8(Code_Near_Call), ... (+378)
  0803A5D4  70B5              PUSH    {R4-R6,LR}
  0803A5D6  84B0              SUB     SP, SP, #0x10
  0803A5D8  0446              MOV     R4, R0
  0803A5DA  0D46              MOV     R5, R1
  0803A5DC  1646              MOV     R6, R2
  0803A5DE  0020              MOVS    R0, #0
  0803A5E0  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0803A5E4  002C              CMP     R4, #0
  0803A5E6  18BF              IT NE
  0803A5E8  002D              CMPNE   R5, #0
  0803A5EA  36D0              BEQ     loc_803A65A  ; XREF OUT: 0x0803A65A:loc_803A65A
  0803A5EC  687A              LDRB    R0, [R5,#9]
  0803A5EE  0128              CMP     R0, #1
  0803A5F0  11D0              BEQ     loc_803A616  ; XREF OUT: 0x0803A616:loc_803A616
  0803A5F2  0228              CMP     R0, #2
  0803A5F4  24D1              BNE     loc_803A640  ; XREF OUT: 0x0803A640:loc_803A640
  0803A5F6  0020              MOVS    R0, #0
  0803A5F8  0090              STR     R0, [SP,#0x20+var_20]
  0803A5FA  0023              MOVS    R3, #0
  0803A5FC  2A7A              LDRB    R2, [R5,#8]
  0803A5FE  6968              LDR     R1, [R5,#4]
  0803A600  2878              LDRB    R0, [R5]
  0803A602  F5F7C1FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A606  2178              LDRB    R1, [R4]
  0803A608  4218              ADDS    R2, R0, R1
  0803A60A  C92A              CMP     R2, #0xC9
  0803A60C  15D2              BCS     loc_803A63A  ; XREF OUT: 0x0803A63A:loc_803A63A
  0803A60E  A278              LDRB    R2, [R4,#2]
  0803A610  5118              ADDS    R1, R2, R1
  0803A612  081A              SUBS    R0, R1, R0
  0803A614  15E0              B       loc_803A642  ; XREF OUT: 0x0803A642:loc_803A642
loc_803A616:
  ; XREF IN: 0x0803A5F0(Code_Near_Jump)
  0803A616  0020              MOVS    R0, #0
  0803A618  0090              STR     R0, [SP,#0x20+var_20]
  0803A61A  0023              MOVS    R3, #0
  0803A61C  2A7A              LDRB    R2, [R5,#8]
  0803A61E  6968              LDR     R1, [R5,#4]
  0803A620  2878              LDRB    R0, [R5]
  0803A622  F5F7B1FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A626  2178              LDRB    R1, [R4]
  0803A628  4218              ADDS    R2, R0, R1
  0803A62A  C92A              CMP     R2, #0xC9
  0803A62C  05D2              BCS     loc_803A63A  ; XREF OUT: 0x0803A63A:loc_803A63A
  0803A62E  A278              LDRB    R2, [R4,#2]
  0803A630  01EB5201          ADD.W   R1, R1, R2,LSR#1
  0803A634  B1EB6000          SUBS.W  R0, R1, R0,ASR#1
  0803A638  03E0              B       loc_803A642  ; XREF OUT: 0x0803A642:loc_803A642
loc_803A63A:
  ; XREF IN: 0x0803A60C(Code_Near_Jump), 0x0803A62C(Code_Near_Jump)
  0803A63A  8DF80810          STRB.W  R1, [SP,#0x20+var_18]
  0803A63E  02E0              B       loc_803A646  ; XREF OUT: 0x0803A646:loc_803A646
loc_803A640:
  ; XREF IN: 0x0803A5F4(Code_Near_Jump)
  0803A640  2078              LDRB    R0, [R4]
loc_803A642:
  ; XREF IN: 0x0803A614(Code_Near_Jump), 0x0803A638(Code_Near_Jump)
  0803A642  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
loc_803A646:
  ; XREF IN: 0x0803A63E(Code_Near_Jump)
  0803A646  0196              STR     R6, [SP,#0x20+var_1C]
  0803A648  94F90100          LDRSB.W R0, [R4,#1]
  0803A64C  0090              STR     R0, [SP,#0x20+var_20]
  0803A64E  02AB              ADD     R3, SP, #0x20+var_18
  0803A650  2A7A              LDRB    R2, [R5,#8]
  0803A652  6968              LDR     R1, [R5,#4]
  0803A654  2878              LDRB    R0, [R5]
  0803A656  CAF7A3FA          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
loc_803A65A:
  ; XREF IN: 0x0803A5EA(Code_Near_Jump)
  0803A65A  04B0              ADD     SP, SP, #0x10
  0803A65C  70BD              POP     {R4-R6,PC}
