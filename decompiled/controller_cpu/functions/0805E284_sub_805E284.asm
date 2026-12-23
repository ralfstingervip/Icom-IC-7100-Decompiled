; ============================================================================
; Function: sub_805E284
; Address:  0x0805E284 - 0x0805E33A (size=182 bytes, chunks=1)
; Callers (5):
;   <- 0x08040672 (sub_804054E) [Code_Near_Call]
;   <- 0x0805E34E (sub_805E33A) [Code_Near_Call]
;   <- 0x0805E3CC (sub_805E33A) [Code_Near_Call]
;   <- 0x0805E4CE (sub_805E4BA) [Code_Near_Call]
;   <- 0x0805F8B2 (sub_805F8B0) [Code_Near_Call]
; Callees (5):
;   -> 0x0802EFF2 (sub_802EFF2) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
; ============================================================================

sub_805E284:
  ; XREF IN: 0x08040672(Code_Near_Call), 0x0805E34E(Code_Near_Call), 0x0805E3CC(Code_Near_Call), 0x0805E4CE(Code_Near_Call), 0x0805F8B2(Code_Near_Call), 0x0804092C(Data_Offset)
  0805E284  F0B5              PUSH    {R4-R7,LR}
  0805E286  85B0              SUB     SP, SP, #0x14
  0805E288  D448              LDR     R0, =unk_20001044  ; XREF OUT: 0x0805E5DC:off_805E5DC, 0x20001044:unk_20001044
  0805E28A  90F81D23          LDRB.W  R2, [R0,#(byte_20001361 - 0x20001044)]  ; XREF OUT: 0x20001361:byte_20001361
  0805E28E  5521              MOVS    R1, #0x55 ; 'U'
  0805E290  0020              MOVS    R0, #0
  0805E292  D0F7AEFE          BL      sub_802EFF2  ; XREF OUT: 0x0802EFF2:sub_802EFF2
  0805E296  0746              MOV     R7, R0
  0805E298  0020              MOVS    R0, #0
  0805E29A  8DF81200          STRB.W  R0, [SP,#0x28+var_16]
  0805E29E  8DF81100          STRB.W  R0, [SP,#0x28+var_17]
  0805E2A2  01AA              ADD     R2, SP, #0x28+var_24
  0805E2A4  0021              MOVS    R1, #0
  0805E2A6  E2F7FEF8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805E2AA  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  0805E2AE  0128              CMP     R0, #1
  0805E2B0  0CBF              ITE EQ
  0805E2B2  0720              MOVEQ   R0, #7
  0805E2B4  0320              MOVNE   R0, #3
  0805E2B6  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805E2BA  0620              MOVS    R0, #6
  0805E2BC  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0805E2C0  1320              MOVS    R0, #0x13
  0805E2C2  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0805E2C6  BE20              MOVS    R0, #0xBE
  0805E2C8  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0805E2CC  5B20              MOVS    R0, #0x5B ; '['
  0805E2CE  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0805E2D2  0022              MOVS    R2, #0
  0805E2D4  0221              MOVS    R1, #2
  0805E2D6  00A8              ADD     R0, SP, #0x28+var_28
  0805E2D8  DCF7C0FC          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  0805E2DC  0024              MOVS    R4, #0
  0805E2DE  1925              MOVS    R5, #0x19
  0805E2E0  0426              MOVS    R6, #4
  0805E2E2  C7EBC700          RSB.W   R0, R7, R7,LSL#3
  0805E2E6  0FF2F821          ADR.W   R1, unk_805E5E0  ; XREF OUT: 0x0805E5E0:unk_805E5E0
  0805E2EA  01EBC007          ADD.W   R7, R1, R0,LSL#3
loc_805E2EE:
  ; XREF IN: 0x0805E334(Code_Near_Jump)
  0805E2EE  0C20              MOVS    R0, #0xC
  0805E2F0  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0805E2F4  8DF80150          STRB.W  R5, [SP,#0x28+var_27]
  0805E2F8  AE20              MOVS    R0, #0xAE
  0805E2FA  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0805E2FE  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  0805E302  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E306  07EB8100          ADD.W   R0, R7, R1,LSL#2
  0805E30A  2058              LDR     R0, [R4,R0]
  0805E30C  D2F706FA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805E310  8DF81000          STRB.W  R0, [SP,#0x28+var_18]
  0805E314  9DF80400          LDRB.W  R0, [SP,#0x28+var_24]
  0805E318  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E31C  07EB8100          ADD.W   R0, R7, R1,LSL#2
  0805E320  2058              LDR     R0, [R4,R0]
  0805E322  0390              STR     R0, [SP,#0x28+var_1C]
  0805E324  0022              MOVS    R2, #0
  0805E326  02A9              ADD     R1, SP, #0x28+var_20
  0805E328  00A8              ADD     R0, SP, #0x28+var_28
  0805E32A  DCF753F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805E32E  0E35              ADDS    R5, #0xE
  0805E330  241D              ADDS    R4, R4, #4
  0805E332  761E              SUBS    R6, R6, #1
  0805E334  DBD1              BNE     loc_805E2EE  ; XREF OUT: 0x0805E2EE:loc_805E2EE
  0805E336  05B0              ADD     SP, SP, #0x14
  0805E338  F0BD              POP     {R4-R7,PC}
