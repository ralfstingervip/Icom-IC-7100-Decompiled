; ============================================================================
; Function: sub_803AA9A
; Address:  0x0803AA9A - 0x0803AB20 (size=134 bytes, chunks=1)
; Callers (36):
;   <- 0x08033AA0 (sub_8033990) [Code_Near_Call]
;   <- 0x08034114 (sub_8034050) [Code_Near_Call]
;   <- 0x080341AC (sub_8034050) [Code_Near_Call]
;   <- 0x080355BE (sub_803520E) [Code_Near_Call]
;   <- 0x08035AC0 (sub_803520E) [Code_Near_Call]
;   <- 0x080368AC (sub_8036142) [Code_Near_Call]
;   <- 0x08036ACC (sub_8036142) [Code_Near_Call]
;   <- 0x08037026 (sub_8036142) [Code_Near_Call]
;   <- 0x0803753E (sub_8036142) [Code_Near_Call]
;   <- 0x080375C2 (sub_8036142) [Code_Near_Call]
;   <- 0x08037646 (sub_8036142) [Code_Near_Call]
;   <- 0x080376A0 (sub_8036142) [Code_Near_Call]
;   <- 0x08037728 (sub_8036142) [Code_Near_Call]
;   <- 0x08038F0E (sub_8036142) [Code_Near_Call]
;   <- 0x08038F40 (sub_8036142) [Code_Near_Call]
;   <- 0x08038F9A (sub_8036142) [Code_Near_Call]
;   <- 0x08038FCC (sub_8036142) [Code_Near_Call]
;   <- 0x08038FFE (sub_8036142) [Code_Near_Call]
;   <- 0x0803941C (sub_8036142) [Code_Near_Call]
;   <- 0x080394E4 (sub_8036142) [Code_Near_Call]
;   <- 0x08039516 (sub_8036142) [Code_Near_Call]
;   <- 0x08039548 (sub_8036142) [Code_Near_Call]
;   <- 0x0803C0D6 (sub_803C09A) [Code_Near_Call]
;   <- 0x0803C106 (sub_803C0DE) [Code_Near_Call]
;   <- 0x0803C1A0 (sub_803C10E) [Code_Near_Call]
;   <- 0x0804046E (sub_80403BE) [Code_Near_Call]
;   <- 0x08057D7E (sub_8057A7A) [Code_Near_Call]
;   <- 0x0805815E (sub_8057F68) [Code_Near_Call]
;   <- 0x08059182 (sub_8058FD8) [Code_Near_Call]
;   <- 0x08059BB2 (sub_8059964) [Code_Near_Call]
;   <- 0x0805A062 (sub_8059DDC) [Code_Near_Call]
;   <- 0x0805A48E (sub_805A370) [Code_Near_Call]
;   <- 0x0805E45A (sub_805E33A) [Code_Near_Call]
;   <- 0x0805E4B2 (sub_805E33A) [Code_Near_Call]
;   <- 0x0805E54C (sub_805E4BA) [Code_Near_Call]
;   <- 0x0805E5A4 (sub_805E4BA) [Code_Near_Call]
; Callees (3):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Jump]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Jump]
; ============================================================================

sub_803AA9A:
  ; XREF IN: 0x08033AA0(Code_Near_Call), 0x08034114(Code_Near_Call), 0x080341AC(Code_Near_Call), 0x080355BE(Code_Near_Call), 0x08035AC0(Code_Near_Call), 0x080368AC(Code_Near_Call), 0x08036ACC(Code_Near_Call), 0x08037026(Code_Near_Call), ... (+28)
  0803AA9A  2DE9F843          PUSH.W  {R3-R9,LR}
  0803AA9E  0646              MOV     R6, R0
  0803AAA0  0F46              MOV     R7, R1
  0803AAA2  1546              MOV     R5, R2
  0803AAA4  9946              MOV     R9, R3
  0803AAA6  DDF82080          LDR.W   R8, [SP,#0x20+arg_0]
  0803AAAA  099C              LDR     R4, [SP,#0x20+arg_4]
  0803AAAC  002E              CMP     R6, #0
  0803AAAE  18BF              IT NE
  0803AAB0  002F              CMPNE   R7, #0
  0803AAB2  33D0              BEQ     locret_803AB1C  ; XREF OUT: 0x0803AB1C:locret_803AB1C
  0803AAB4  FFF7EAFC          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803AAB8  F5B1              CBZ     R5, loc_803AAF8  ; XREF OUT: 0x0803AAF8:loc_803AAF8
  0803AABA  2878              LDRB    R0, [R5]
  0803AABC  0328              CMP     R0, #3
  0803AABE  16BF              ITET NE
  0803AAC0  0728              CMPNE   R0, #7
  0803AAC2  0620              MOVEQ   R0, #6
  0803AAC4  0520              MOVNE   R0, #5
  0803AAC6  F178              LDRB    R1, [R6,#3]
  0803AAC8  01EB8102          ADD.W   R2, R1, R1,LSL#2
  0803AACC  5100              LSLS    R1, R2, #1
  0803AACE  7278              LDRB    R2, [R6,#1]
  0803AAD0  01EBD171          ADD.W   R1, R1, R1,LSR#31
  0803AAD4  4910              ASRS    R1, R1, #1
  0803AAD6  491D              ADDS    R1, R1, #5
  0803AAD8  C9B2              UXTB    R1, R1
  0803AADA  0A23              MOVS    R3, #0xA
  0803AADC  91FBF3F1          SDIV.W  R1, R1, R3
  0803AAE0  8918              ADDS    R1, R1, R2
  0803AAE2  081A              SUBS    R0, R1, R0
  0803AAE4  7070              STRB    R0, [R6,#1]
  0803AAE6  F807              LSLS    R0, R7, #0x1F
  0803AAE8  4CBF              ITE MI
  0803AAEA  0122              MOVMI   R2, #1
  0803AAEC  0022              MOVPL   R2, #0
  0803AAEE  2946              MOV     R1, R5
  0803AAF0  3046              MOV     R0, R6
  0803AAF2  BDE8F843          POP.W   {R3-R9,LR}
  0803AAF6  6DE5              B       sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803AAF8:
  ; XREF IN: 0x0803AAB8(Code_Near_Jump)
  0803AAF8  B9F1000F          CMP.W   R9, #0
  0803AAFC  0ED0              BEQ     locret_803AB1C  ; XREF OUT: 0x0803AB1C:locret_803AB1C
  0803AAFE  3078              LDRB    R0, [R6]
  0803AB00  4044              ADD     R0, R8
  0803AB02  3070              STRB    R0, [R6]
  0803AB04  7078              LDRB    R0, [R6,#1]
  0803AB06  2018              ADDS    R0, R4, R0
  0803AB08  7070              STRB    R0, [R6,#1]
  0803AB0A  F807              LSLS    R0, R7, #0x1F
  0803AB0C  4CBF              ITE MI
  0803AB0E  0122              MOVMI   R2, #1
  0803AB10  0022              MOVPL   R2, #0
  0803AB12  4946              MOV     R1, R9
  0803AB14  3046              MOV     R0, R6
  0803AB16  BDE8F843          POP.W   {R3-R9,LR}
  0803AB1A  16E6              B       sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
locret_803AB1C:
  ; XREF IN: 0x0803AAB2(Code_Near_Jump), 0x0803AAFC(Code_Near_Jump)
  0803AB1C  BDE8F183          POP.W   {R0,R4-R9,PC}
