; ============================================================================
; Function: sub_803E4F4
; Address:  0x0803E4F4 - 0x0803E570 (size=130 bytes, chunks=2)
; Callers (74):
;   <- 0x08036846 (sub_8036142) [Code_Near_Call]
;   <- 0x08038476 (sub_8036142) [Code_Near_Call]
;   <- 0x08038EC8 (sub_8036142) [Code_Near_Call]
;   <- 0x080391CA (sub_8036142) [Code_Near_Call]
;   <- 0x0803C81E (sub_803C704) [Code_Near_Call]
;   <- 0x0803CBF2 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803CCB8 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803CD7C (sub_803CA42) [Code_Near_Call]
;   <- 0x0803D096 (sub_803CECC) [Code_Near_Call]
;   <- 0x0803D1B6 (sub_803D0CC) [Code_Near_Call]
;   <- 0x0803D322 (sub_803D1DE) [Code_Near_Call]
;   <- 0x0803D438 (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D4E4 (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D60C (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D7D8 (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803D89E (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803D990 (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803DB76 (sub_803DAAE) [Code_Near_Call]
;   <- 0x0803DC8C (sub_803DB9E) [Code_Near_Call]
;   <- 0x0803DEBA (sub_803DDD0) [Code_Near_Call]
;   <- 0x0803DF8E (sub_803DEE4) [Code_Near_Call]
;   <- 0x0803E802 (sub_803E6F2) [Code_Near_Call]
;   <- 0x0803E900 (sub_803E6F2) [Code_Near_Call]
;   <- 0x0803EA48 (sub_803E930) [Code_Near_Call]
;   <- 0x0803EB46 (sub_803E930) [Code_Near_Call]
;   <- 0x0803F710 (sub_803F45C) [Code_Near_Call]
;   <- 0x0803F802 (sub_803F45C) [Code_Near_Call]
;   <- 0x080410CA (sub_8040F7C) [Code_Near_Call]
;   <- 0x08041320 (sub_80410E0) [Code_Near_Call]
;   <- 0x08041490 (sub_8041338) [Code_Near_Call]
;   <- 0x08041668 (sub_8041510) [Code_Near_Call]
;   <- 0x080419DC (sub_804192E) [Code_Near_Call]
;   <- 0x08041AE8 (sub_8041A7A) [Code_Near_Call]
;   <- 0x08041C06 (sub_8041B98) [Code_Near_Call]
;   <- 0x08041DB4 (sub_8041C5C) [Code_Near_Call]
;   <- 0x08041E76 (sub_8041DFC) [Code_Near_Call]
;   <- 0x08041FE8 (sub_8041E90) [Code_Near_Call]
;   <- 0x08042042 (sub_8041E90) [Code_Near_Call]
;   <- 0x0804216C (sub_80420DE) [Code_Near_Call]
;   <- 0x080421B8 (sub_80420DE) [Code_Near_Call]
;   <- 0x080423F4 (sub_804229C) [Code_Near_Call]
;   <- 0x08042588 (sub_8042430) [Code_Near_Call]
;   <- 0x08042718 (sub_80425C8) [Code_Near_Call]
;   <- 0x080427A0 (sub_80425C8) [Code_Near_Call]
;   <- 0x0804290A (sub_80427B6) [Code_Near_Call]
;   <- 0x08042AA8 (sub_8042950) [Code_Near_Call]
;   <- 0x08042CB0 (sub_8042B58) [Code_Near_Call]
;   <- 0x08042E96 (sub_8042D42) [Code_Near_Call]
;   <- 0x080430CE (sub_8042F78) [Code_Near_Call]
;   <- 0x080432AE (sub_8043126) [Code_Near_Call]
;   ... (24 more callers)
; Callees (4):
;   -> 0x08005416 (sub_8005416) [Code_Near_Call]
;   -> 0x0804500C (sub_804500C) [Code_Near_Call]
;   -> 0x08045044 (sub_8045044) [Code_Near_Call]
;   -> 0x0803C9DA (sub_803A76A) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0x0803E4F4..0x0803E570 ---
sub_803E4F4:
  ; XREF IN: 0x08036846(Code_Near_Call), 0x08038476(Code_Near_Call), 0x08038EC8(Code_Near_Call), 0x080391CA(Code_Near_Call), 0x0803C81E(Code_Near_Call), 0x0803CBF2(Code_Near_Call), 0x0803CCB8(Code_Near_Call), 0x0803CD7C(Code_Near_Call), ... (+66)
  0803E4F4  2DE9F047          PUSH.W  {R4-R10,LR}
  0803E4F8  84B0              SUB     SP, SP, #0x10
  0803E4FA  1446              MOV     R4, R2
  0803E4FC  9846              MOV     R8, R3
  0803E4FE  0C9E              LDR     R6, [SP,#0x30+arg_0]
  0803E500  DDF83490          LDR.W   R9, [SP,#0x30+arg_4]
  0803E504  0F18              ADDS    R7, R1, R0
  0803E506  DFF82C29          LDR.W   R2, =byte_20001E64  ; XREF OUT: 0x0803EE34:off_803EE34, 0x20001E64:byte_20001E64
  0803E50A  BA5C              LDRB    R2, [R7,R2]
  0803E50C  0D18              ADDS    R5, R1, R0
  0803E50E  DFF8240E          LDR.W   R0, =unk_20001E78  ; XREF OUT: 0x0803F334:off_803F334, 0x20001E78:unk_20001E78
  0803E512  395C              LDRB    R1, [R7,R0]
  0803E514  8A42              CMP     R2, R1
  0803E516  1AD0              BEQ     loc_803E54E  ; XREF OUT: 0x0803E54E:loc_803E54E
  0803E518  3A54              STRB    R2, [R7,R0]
  0803E51A  DFF8C8AE          LDR.W   R10, =unk_20001DDC  ; XREF OUT: 0x0803F3E4:off_803F3E4, 0x20001DDC:unk_20001DDC
  0803E51E  FF20              MOVS    R0, #0xFF
  0803E520  0AF81700          STRB.W  R0, [R10,R7,LSL#1]
  0803E524  0AEB4700          ADD.W   R0, R10, R7,LSL#1
  0803E528  0021              MOVS    R1, #0
  0803E52A  4170              STRB    R1, [R0,#1]
  0803E52C  CDF80C90          STR.W   R9, [SP,#0x30+var_24]
  0803E530  0296              STR     R6, [SP,#0x30+var_28]
  0803E532  EDB2              UXTB    R5, R5
  0803E534  0195              STR     R5, [SP,#0x30+var_2C]
  0803E536  0091              STR     R1, [SP,#0x30+var_30]
  0803E538  227A              LDRB    R2, [R4,#8]
  0803E53A  6168              LDR     R1, [R4,#4]
  0803E53C  2078              LDRB    R0, [R4]
  0803E53E  C6F76AFF          BL      sub_8005416  ; XREF OUT: 0x08005416:sub_8005416
  0803E542  0222              MOVS    R2, #2
  0803E544  1AF81710          LDRB.W  R1, [R10,R7,LSL#1]
  0803E548  2846              MOV     R0, R5
  0803E54A  06F05FFD          BL      sub_804500C  ; XREF OUT: 0x0804500C:sub_804500C
loc_803E54E:
  ; XREF IN: 0x0803E516(Code_Near_Jump)
  0803E54E  E8B2              UXTB    R0, R5
  0803E550  06F078FD          BL      sub_8045044  ; XREF OUT: 0x08045044:sub_8045044
  0803E554  CDF80C90          STR.W   R9, [SP,#0x30+var_24]
  0803E558  0296              STR     R6, [SP,#0x30+var_28]
  0803E55A  E9B2              UXTB    R1, R5
  0803E55C  0191              STR     R1, [SP,#0x30+var_2C]
  0803E55E  0090              STR     R0, [SP,#0x30+var_30]
  0803E560  4346              MOV     R3, R8
  0803E562  227A              LDRB    R2, [R4,#8]
  0803E564  6168              LDR     R1, [R4,#4]
  0803E566  2078              LDRB    R0, [R4]
  0803E568  C6F755FF          BL      sub_8005416  ; XREF OUT: 0x08005416:sub_8005416
  0803E56C  FEF735BA          B.W     loc_803C9DA  ; XREF OUT: 0x0803C9DA:loc_803C9DA
; --- Chunk 0x0803C9DA..0x0803C9E0 ---
loc_803C9DA:
  ; XREF IN: 0x0803A7F2(Code_Near_Jump), 0x0803C868(Code_Near_Jump), 0x0803E56C(Code_Near_Jump)
  0803C9DA  04B0              ADD     SP, SP, #0x10
  0803C9DC  BDE8F087          POP.W   {R4-R10,PC}
