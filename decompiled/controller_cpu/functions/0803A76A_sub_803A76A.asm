; ============================================================================
; Function: sub_803A76A
; Address:  0x0803A76A - 0x0803A7F6 (size=146 bytes, chunks=2)
; Callers (9):
;   <- 0x0803C868 (sub_803C850) [Code_Near_Jump]
;   <- 0x0803CA3A (sub_803C9E0) [Code_Near_Call]
;   <- 0x0803CE50 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803E56C (sub_803E4F4) [Code_Near_Jump]
;   <- 0x0803ECCE (sub_803EC18) [Code_Near_Call]
;   <- 0x0803F3DA (sub_803F338) [Code_Near_Call]
;   <- 0x080420DA (sub_804205E) [Code_Near_Jump]
;   <- 0x080439FC (sub_804397C) [Code_Near_Jump]
;   <- 0x08044636 (sub_8044514) [Code_Near_Call]
; Callees (2):
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x0803A76A..0x0803A7F6 ---
sub_803A76A:
  ; XREF IN: 0x0803CA3A(Code_Near_Call), 0x0803CE50(Code_Near_Call), 0x0803ECCE(Code_Near_Call), 0x0803F3DA(Code_Near_Call), 0x080420DA(Code_Near_Jump), 0x080439FC(Code_Near_Jump), 0x08044636(Code_Near_Call)
  0803A76A  2DE9F047          PUSH.W  {R4-R10,LR}
  0803A76E  84B0              SUB     SP, SP, #0x10
  0803A770  0446              MOV     R4, R0
  0803A772  0D46              MOV     R5, R1
  0803A774  1646              MOV     R6, R2
  0803A776  9846              MOV     R8, R3
  0803A778  0020              MOVS    R0, #0
  0803A77A  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803A77E  2F7A              LDRB    R7, [R5,#8]
  0803A780  94F80090          LDRB.W  R9, [R4]
  0803A784  002C              CMP     R4, #0
  0803A786  18BF              IT NE
  0803A788  002D              CMPNE   R5, #0
  0803A78A  32D0              BEQ     loc_803A7F2  ; XREF OUT: 0x0803A7F2:loc_803A7F2
  0803A78C  D5F804A0          LDR.W   R10, [R5,#4]
  0803A790  BAF1000F          CMP.W   R10, #0
  0803A794  18BF              IT NE
  0803A796  002E              CMPNE   R6, #0
  0803A798  2BD0              BEQ     loc_803A7F2  ; XREF OUT: 0x0803A7F2:loc_803A7F2
loc_803A79A:
  ; XREF IN: 0x0803A7F0(Code_Near_Jump)
  0803A79A  02A8              ADD     R0, SP, #0x30+var_28
  0803A79C  0090              STR     R0, [SP,#0x30+var_30]
  0803A79E  A378              LDRB    R3, [R4,#2]
  0803A7A0  2A7A              LDRB    R2, [R5,#8]
  0803A7A2  5146              MOV     R1, R10
  0803A7A4  2878              LDRB    R0, [R5]
  0803A7A6  F5F7EFFA          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A7AA  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803A7AE  FFB2              UXTB    R7, R7
  0803A7B0  8742              CMP     R7, R0
  0803A7B2  98BF              IT LS
  0803A7B4  3846              MOVLS   R0, R7
  0803A7B6  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803A7BA  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803A7BE  C0B1              CBZ     R0, loc_803A7F2  ; XREF OUT: 0x0803A7F2:loc_803A7F2
  0803A7C0  0020              MOVS    R0, #0
  0803A7C2  0190              STR     R0, [SP,#0x30+var_2C]
  0803A7C4  94F90100          LDRSB.W R0, [R4,#1]
  0803A7C8  0090              STR     R0, [SP,#0x30+var_30]
  0803A7CA  2346              MOV     R3, R4
  0803A7CC  9DF80820          LDRB.W  R2, [SP,#0x30+var_28]
  0803A7D0  5146              MOV     R1, R10
  0803A7D2  2878              LDRB    R0, [R5]
  0803A7D4  CAF7E4F9          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0803A7D8  84F80090          STRB.W  R9, [R4]
  0803A7DC  6078              LDRB    R0, [R4,#1]
  0803A7DE  E178              LDRB    R1, [R4,#3]
  0803A7E0  4144              ADD     R1, R8
  0803A7E2  0818              ADDS    R0, R1, R0
  0803A7E4  6070              STRB    R0, [R4,#1]
  0803A7E6  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803A7EA  8244              ADD     R10, R0
  0803A7EC  3F1A              SUBS    R7, R7, R0
  0803A7EE  761E              SUBS    R6, R6, #1
  0803A7F0  D3D1              BNE     loc_803A79A  ; XREF OUT: 0x0803A79A:loc_803A79A
loc_803A7F2:
  ; XREF IN: 0x0803A78A(Code_Near_Jump), 0x0803A798(Code_Near_Jump), 0x0803A7BE(Code_Near_Jump)
  0803A7F2  02F0F2B8          B.W     loc_803C9DA  ; XREF OUT: 0x0803C9DA:loc_803C9DA
; --- Chunk 0x0803C9DA..0x0803C9E0 ---
loc_803C9DA:
  ; XREF IN: 0x0803A7F2(Code_Near_Jump), 0x0803C868(Code_Near_Jump), 0x0803E56C(Code_Near_Jump)
  0803C9DA  04B0              ADD     SP, SP, #0x10
  0803C9DC  BDE8F087          POP.W   {R4-R10,PC}
