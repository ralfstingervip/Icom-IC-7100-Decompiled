; ============================================================================
; Function: sub_803C850
; Address:  0x0803C850 - 0x0803C9DA (size=400 bytes, chunks=2)
; Callers (1):
;   <- 0x0803BD80 (sub_803BD58) [Code_Near_Jump]
; Callees (6):
;   -> 0x0803C9DA (sub_803A76A) [Code_Near_Jump]
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x0803C850..0x0803C9DA ---
sub_803C850:
  ; XREF IN: 0x0803BD80(Code_Near_Jump)
  0803C850  2DE9F047          PUSH.W  {R4-R10,LR}
  0803C854  84B0              SUB     SP, SP, #0x10
  0803C856  0446              MOV     R4, R0
  0803C858  1646              MOV     R6, R2
  0803C85A  0020              MOVS    R0, #0
  0803C85C  ADF80800          STRH.W  R0, [SP,#0x30+var_28]
  0803C860  0027              MOVS    R7, #0
  0803C862  002C              CMP     R4, #0
  0803C864  18BF              IT NE
  0803C866  002E              CMPNE   R6, #0
  0803C868  00F0B780          BEQ.W   loc_803C9DA  ; XREF OUT: 0x0803C9DA:loc_803C9DA
  0803C86C  351D              ADDS    R5, R6, #4
  0803C86E  DFF8388E          LDR.W   R8, =unk_20001B6C  ; XREF OUT: 0x0803D6A8:off_803D6A8, 0x20001B6C:unk_20001B6C
  0803C872  9421              MOVS    R1, #0x94
  0803C874  4046              MOV     R0, R8
  0803C876  F3F7E7FE          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  0803C87A  2621              MOVS    R1, #0x26 ; '&'
  0803C87C  2046              MOV     R0, R4
  0803C87E  FDF705FE          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803C882  2846              MOV     R0, R5
  0803C884  4621              MOVS    R1, #0x46 ; 'F'
loc_803C886:
  ; XREF IN: 0x0803C8F4(Code_Near_Jump)
  0803C886  7A5D              LDRB    R2, [R7,R5]
  0803C888  2A2A              CMP     R2, #0x2A ; '*'
  0803C88A  27D1              BNE     loc_803C8DC  ; XREF OUT: 0x0803C8DC:loc_803C8DC
  0803C88C  96F84A20          LDRB.W  R2, [R6,#0x4A]
  0803C890  202A              CMP     R2, #0x20 ; ' '
  0803C892  11D1              BNE     loc_803C8B8  ; XREF OUT: 0x0803C8B8:loc_803C8B8
  0803C894  721C              ADDS    R2, R6, #1
  0803C896  0323              MOVS    R3, #3
loc_803C898:
  ; XREF IN: 0x0803C8B4(Code_Near_Jump)
  0803C898  92F84AC0          LDRB.W  R12, [R2,#0x4A]
  0803C89C  07F808C0          STRB.W  R12, [R7,R8]
  0803C8A0  07EB080C          ADD.W   R12, R7, R8
  0803C8A4  4FF0010E          MOV.W   LR, #1
  0803C8A8  8CF84AE0          STRB.W  LR, [R12,#0x4A]
  0803C8AC  7F1C              ADDS    R7, R7, #1
  0803C8AE  FFB2              UXTB    R7, R7
  0803C8B0  521C              ADDS    R2, R2, #1
  0803C8B2  5B1E              SUBS    R3, R3, #1
  0803C8B4  F0D1              BNE     loc_803C898  ; XREF OUT: 0x0803C898:loc_803C898
  0803C8B6  1BE0              B       loc_803C8F0  ; XREF OUT: 0x0803C8F0:loc_803C8F0
loc_803C8B8:
  ; XREF IN: 0x0803C892(Code_Near_Jump)
  0803C8B8  3246              MOV     R2, R6
  0803C8BA  0423              MOVS    R3, #4
loc_803C8BC:
  ; XREF IN: 0x0803C8D8(Code_Near_Jump)
  0803C8BC  92F84AC0          LDRB.W  R12, [R2,#0x4A]
  0803C8C0  07F808C0          STRB.W  R12, [R7,R8]
  0803C8C4  07EB080C          ADD.W   R12, R7, R8
  0803C8C8  4FF0010E          MOV.W   LR, #1
  0803C8CC  8CF84AE0          STRB.W  LR, [R12,#0x4A]
  0803C8D0  7F1C              ADDS    R7, R7, #1
  0803C8D2  FFB2              UXTB    R7, R7
  0803C8D4  521C              ADDS    R2, R2, #1
  0803C8D6  5B1E              SUBS    R3, R3, #1
  0803C8D8  F0D1              BNE     loc_803C8BC  ; XREF OUT: 0x0803C8BC:loc_803C8BC
  0803C8DA  09E0              B       loc_803C8F0  ; XREF OUT: 0x0803C8F0:loc_803C8F0
loc_803C8DC:
  ; XREF IN: 0x0803C88A(Code_Near_Jump)
  0803C8DC  0278              LDRB    R2, [R0]
  0803C8DE  07F80820          STRB.W  R2, [R7,R8]
  0803C8E2  07EB0802          ADD.W   R2, R7, R8
  0803C8E6  0023              MOVS    R3, #0
  0803C8E8  82F84A30          STRB.W  R3, [R2,#0x4A]
  0803C8EC  7F1C              ADDS    R7, R7, #1
  0803C8EE  FFB2              UXTB    R7, R7
loc_803C8F0:
  ; XREF IN: 0x0803C8B6(Code_Near_Jump), 0x0803C8DA(Code_Near_Jump)
  0803C8F0  401C              ADDS    R0, R0, #1
  0803C8F2  491E              SUBS    R1, R1, #1
  0803C8F4  C7D1              BNE     loc_803C886  ; XREF OUT: 0x0803C886:loc_803C886
  0803C8F6  2078              LDRB    R0, [R4]
  0803C8F8  401D              ADDS    R0, R0, #5
  0803C8FA  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803C8FE  6078              LDRB    R0, [R4,#1]
  0803C900  401D              ADDS    R0, R0, #5
  0803C902  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803C906  9A20              MOVS    R0, #0x9A
  0803C908  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803C90C  0C20              MOVS    R0, #0xC
  0803C90E  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803C912  C246              MOV     R10, R8
  0803C914  0027              MOVS    R7, #0
  0803C916  4A25              MOVS    R5, #0x4A ; 'J'
  0803C918  4FF00609          MOV.W   R9, #6
loc_803C91C:
  ; XREF IN: 0x0803C9D8(Code_Near_Jump)
  0803C91C  02A8              ADD     R0, SP, #0x30+var_28
  0803C91E  0090              STR     R0, [SP,#0x30+var_30]
  0803C920  9DF80E30          LDRB.W  R3, [SP,#0x30+var_22]
  0803C924  4A22              MOVS    R2, #0x4A ; 'J'
  0803C926  5146              MOV     R1, R10
  0803C928  0320              MOVS    R0, #3
  0803C92A  F3F72DFA          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803C92E  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803C932  EDB2              UXTB    R5, R5
  0803C934  8542              CMP     R5, R0
  0803C936  98BF              IT LS
  0803C938  2846              MOVLS   R0, R5
  0803C93A  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803C93E  0026              MOVS    R6, #0
  0803C940  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803C944  0128              CMP     R0, #1
  0803C946  33DB              BLT     loc_803C9B0  ; XREF OUT: 0x0803C9B0:loc_803C9B0
loc_803C948:
  ; XREF IN: 0x0803C9AE(Code_Near_Jump)
  0803C948  16F80A00          LDRB.W  R0, [R6,R10]
  0803C94C  8DF80900          STRB.W  R0, [SP,#0x30+var_28+1]
  0803C950  0020              MOVS    R0, #0
  0803C952  0090              STR     R0, [SP,#0x30+var_30]
  0803C954  0023              MOVS    R3, #0
  0803C956  0122              MOVS    R2, #1
  0803C958  0DF10901          ADD.W   R1, SP, #0x30+var_28+1
  0803C95C  0320              MOVS    R0, #3
  0803C95E  F3F713FA          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803C962  0246              MOV     R2, R0
  0803C964  9DF80D10          LDRB.W  R1, [SP,#0x30+var_23]
  0803C968  B819              ADDS    R0, R7, R6
  0803C96A  4044              ADD     R0, R8
  0803C96C  90F84A00          LDRB.W  R0, [R0,#0x4A]
  0803C970  70B1              CBZ     R0, loc_803C990  ; XREF OUT: 0x0803C990:loc_803C990
  0803C972  0120              MOVS    R0, #1
  0803C974  0090              STR     R0, [SP,#0x30+var_30]
  0803C976  9DF80F30          LDRB.W  R3, [SP,#0x30+var_21]
  0803C97A  D2B2              UXTB    R2, R2
  0803C97C  9DF80C00          LDRB.W  R0, [SP,#0x30+var_24]
  0803C980  F3F732F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803C984  0120              MOVS    R0, #1
  0803C986  0190              STR     R0, [SP,#0x30+var_2C]
  0803C988  9DF90D00          LDRSB.W R0, [SP,#0x30+var_23]
  0803C98C  0090              STR     R0, [SP,#0x30+var_30]
  0803C98E  02E0              B       loc_803C996  ; XREF OUT: 0x0803C996:loc_803C996
loc_803C990:
  ; XREF IN: 0x0803C970(Code_Near_Jump)
  0803C990  0190              STR     R0, [SP,#0x30+var_2C]
  0803C992  49B2              SXTB    R1, R1
  0803C994  0091              STR     R1, [SP,#0x30+var_30]
loc_803C996:
  ; XREF IN: 0x0803C98E(Code_Near_Jump)
  0803C996  03AB              ADD     R3, SP, #0x30+var_24
  0803C998  0122              MOVS    R2, #1
  0803C99A  0DF10901          ADD.W   R1, SP, #0x30+var_28+1
  0803C99E  0320              MOVS    R0, #3
  0803C9A0  C8F7FEF8          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0803C9A4  701C              ADDS    R0, R6, #1
  0803C9A6  C6B2              UXTB    R6, R0
  0803C9A8  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803C9AC  8642              CMP     R6, R0
  0803C9AE  CBDB              BLT     loc_803C948  ; XREF OUT: 0x0803C948:loc_803C948
loc_803C9B0:
  ; XREF IN: 0x0803C946(Code_Near_Jump)
  0803C9B0  2078              LDRB    R0, [R4]
  0803C9B2  001D              ADDS    R0, R0, #4
  0803C9B4  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803C9B8  9DF80D00          LDRB.W  R0, [SP,#0x30+var_23]
  0803C9BC  9DF80F10          LDRB.W  R1, [SP,#0x30+var_21]
  0803C9C0  491C              ADDS    R1, R1, #1
  0803C9C2  0818              ADDS    R0, R1, R0
  0803C9C4  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803C9C8  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803C9CC  8244              ADD     R10, R0
  0803C9CE  C719              ADDS    R7, R0, R7
  0803C9D0  FFB2              UXTB    R7, R7
  0803C9D2  2D1A              SUBS    R5, R5, R0
  0803C9D4  B9F10109          SUBS.W  R9, R9, #1
  0803C9D8  A0D1              BNE     loc_803C91C  ; XREF OUT: 0x0803C91C:loc_803C91C
; --- Chunk 0x0803C9DA..0x0803C9E0 ---
loc_803C9DA:
  ; XREF IN: 0x0803A7F2(Code_Near_Jump), 0x0803C868(Code_Near_Jump), 0x0803E56C(Code_Near_Jump)
  0803C9DA  04B0              ADD     SP, SP, #0x10
  0803C9DC  BDE8F087          POP.W   {R4-R10,PC}
