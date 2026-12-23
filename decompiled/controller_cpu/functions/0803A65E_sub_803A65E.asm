; ============================================================================
; Function: sub_803A65E
; Address:  0x0803A65E - 0x0803A6F0 (size=146 bytes, chunks=1)
; Callers (68):
;   <- 0x0803685A (sub_8036142) [Code_Near_Call]
;   <- 0x0803848A (sub_8036142) [Code_Near_Call]
;   <- 0x08038EDC (sub_8036142) [Code_Near_Call]
;   <- 0x080391DE (sub_8036142) [Code_Near_Call]
;   <- 0x0803C832 (sub_803C704) [Code_Near_Call]
;   <- 0x0803CC06 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803CCCC (sub_803CA42) [Code_Near_Call]
;   <- 0x0803CD90 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803D0AA (sub_803CECC) [Code_Near_Call]
;   <- 0x0803D1CA (sub_803D0CC) [Code_Near_Call]
;   <- 0x0803D336 (sub_803D1DE) [Code_Near_Call]
;   <- 0x0803D44C (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D4F8 (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D620 (sub_803D34C) [Code_Near_Call]
;   <- 0x0803D7EC (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803D8B2 (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803D9A4 (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803DB8A (sub_803DAAE) [Code_Near_Call]
;   <- 0x0803DCA0 (sub_803DB9E) [Code_Near_Call]
;   <- 0x0803DECE (sub_803DDD0) [Code_Near_Call]
;   <- 0x0803DFA2 (sub_803DEE4) [Code_Near_Call]
;   <- 0x0803E812 (sub_803E6F2) [Code_Near_Call]
;   <- 0x0803E910 (sub_803E6F2) [Code_Near_Call]
;   <- 0x0803EA58 (sub_803E930) [Code_Near_Call]
;   <- 0x0803EB56 (sub_803E930) [Code_Near_Call]
;   <- 0x0803F720 (sub_803F45C) [Code_Near_Call]
;   <- 0x0803F812 (sub_803F45C) [Code_Near_Call]
;   <- 0x080414A4 (sub_8041338) [Code_Near_Call]
;   <- 0x0804167A (sub_8041510) [Code_Near_Call]
;   <- 0x080419EE (sub_804192E) [Code_Near_Call]
;   <- 0x08041AFA (sub_8041A7A) [Code_Near_Call]
;   <- 0x08041C18 (sub_8041B98) [Code_Near_Call]
;   <- 0x08041DC6 (sub_8041C5C) [Code_Near_Call]
;   <- 0x08041E88 (sub_8041DFC) [Code_Near_Call]
;   <- 0x08041FFA (sub_8041E90) [Code_Near_Call]
;   <- 0x08042054 (sub_8041E90) [Code_Near_Call]
;   <- 0x0804217E (sub_80420DE) [Code_Near_Call]
;   <- 0x080421CA (sub_80420DE) [Code_Near_Call]
;   <- 0x08042406 (sub_804229C) [Code_Near_Call]
;   <- 0x0804259A (sub_8042430) [Code_Near_Call]
;   <- 0x0804272C (sub_80425C8) [Code_Near_Call]
;   <- 0x0804291C (sub_80427B6) [Code_Near_Call]
;   <- 0x08042ABC (sub_8042950) [Code_Near_Call]
;   <- 0x08042CC4 (sub_8042B58) [Code_Near_Call]
;   <- 0x08042EAA (sub_8042D42) [Code_Near_Call]
;   <- 0x080430E2 (sub_8042F78) [Code_Near_Call]
;   <- 0x08043608 (sub_80434A4) [Code_Near_Call]
;   <- 0x08043844 (sub_8043764) [Code_Near_Call]
;   <- 0x08043ACA (sub_8043A00) [Code_Near_Call]
;   <- 0x08043BF0 (sub_8043B1C) [Code_Near_Call]
;   ... (18 more callers)
; Callees (3):
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x080050A6 (sub_80050A6) [Code_Near_Call]
;   -> 0x0803F88A (sub_803F45C) [Code_Near_Jump]
; ============================================================================

sub_803A65E:
  ; XREF IN: 0x0803685A(Code_Near_Call), 0x0803848A(Code_Near_Call), 0x08038EDC(Code_Near_Call), 0x080391DE(Code_Near_Call), 0x0803C832(Code_Near_Call), 0x0803CC06(Code_Near_Call), 0x0803CCCC(Code_Near_Call), 0x0803CD90(Code_Near_Call), ... (+60)
  0803A65E  2DE9F041          PUSH.W  {R4-R8,LR}
  0803A662  86B0              SUB     SP, SP, #0x18
  0803A664  0546              MOV     R5, R0
  0803A666  0E46              MOV     R6, R1
  0803A668  1746              MOV     R7, R2
  0803A66A  9846              MOV     R8, R3
  0803A66C  0C9C              LDR     R4, [SP,#0x30+arg_0]
  0803A66E  0020              MOVS    R0, #0
  0803A670  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803A674  002D              CMP     R5, #0
  0803A676  18BF              IT NE
  0803A678  002E              CMPNE   R6, #0
  0803A67A  37D0              BEQ     loc_803A6EC  ; XREF OUT: 0x0803A6EC:loc_803A6EC
  0803A67C  707A              LDRB    R0, [R6,#9]
  0803A67E  0128              CMP     R0, #1
  0803A680  13D0              BEQ     loc_803A6AA  ; XREF OUT: 0x0803A6AA:loc_803A6AA
  0803A682  0228              CMP     R0, #2
  0803A684  20D1              BNE     loc_803A6C8  ; XREF OUT: 0x0803A6C8:loc_803A6C8
  0803A686  0020              MOVS    R0, #0
  0803A688  0090              STR     R0, [SP,#0x30+var_30]
  0803A68A  0023              MOVS    R3, #0
  0803A68C  327A              LDRB    R2, [R6,#8]
  0803A68E  7168              LDR     R1, [R6,#4]
  0803A690  3078              LDRB    R0, [R6]
  0803A692  F5F779FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A696  A978              LDRB    R1, [R5,#2]
  0803A698  8142              CMP     R1, R0
  0803A69A  BCBF              ITT LT
  0803A69C  0020              MOVLT   R0, #0
  0803A69E  7072              STRBLT  R0, [R6,#9]
  0803A6A0  12DB              BLT     loc_803A6C8  ; XREF OUT: 0x0803A6C8:loc_803A6C8
  0803A6A2  2A78              LDRB    R2, [R5]
  0803A6A4  8918              ADDS    R1, R1, R2
  0803A6A6  081A              SUBS    R0, R1, R0
  0803A6A8  0FE0              B       loc_803A6CA  ; XREF OUT: 0x0803A6CA:loc_803A6CA
loc_803A6AA:
  ; XREF IN: 0x0803A680(Code_Near_Jump)
  0803A6AA  0020              MOVS    R0, #0
  0803A6AC  0090              STR     R0, [SP,#0x30+var_30]
  0803A6AE  0023              MOVS    R3, #0
  0803A6B0  327A              LDRB    R2, [R6,#8]
  0803A6B2  7168              LDR     R1, [R6,#4]
  0803A6B4  3078              LDRB    R0, [R6]
  0803A6B6  F5F767FB          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803A6BA  2978              LDRB    R1, [R5]
  0803A6BC  AA78              LDRB    R2, [R5,#2]
  0803A6BE  01EB5201          ADD.W   R1, R1, R2,LSR#1
  0803A6C2  B1EB5000          SUBS.W  R0, R1, R0,LSR#1
  0803A6C6  00E0              B       loc_803A6CA  ; XREF OUT: 0x0803A6CA:loc_803A6CA
loc_803A6C8:
  ; XREF IN: 0x0803A684(Code_Near_Jump), 0x0803A6A0(Code_Near_Jump)
  0803A6C8  2878              LDRB    R0, [R5]
loc_803A6CA:
  ; XREF IN: 0x0803A6A8(Code_Near_Jump), 0x0803A6C6(Code_Near_Jump)
  0803A6CA  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803A6CE  0497              STR     R7, [SP,#0x30+var_20]
  0803A6D0  A878              LDRB    R0, [R5,#2]
  0803A6D2  0390              STR     R0, [SP,#0x30+var_24]
  0803A6D4  0294              STR     R4, [SP,#0x30+var_28]
  0803A6D6  CDF80480          STR.W   R8, [SP,#0x30+var_2C]
  0803A6DA  95F90100          LDRSB.W R0, [R5,#1]
  0803A6DE  0090              STR     R0, [SP,#0x30+var_30]
  0803A6E0  05AB              ADD     R3, SP, #0x30+var_1C
  0803A6E2  327A              LDRB    R2, [R6,#8]
  0803A6E4  7168              LDR     R1, [R6,#4]
  0803A6E6  3078              LDRB    R0, [R6]
  0803A6E8  CAF7DDFC          BL      sub_80050A6  ; XREF OUT: 0x080050A6:sub_80050A6
loc_803A6EC:
  ; XREF IN: 0x0803A67A(Code_Near_Jump)
  0803A6EC  05F0CDB8          B.W     loc_803F88A  ; XREF OUT: 0x0803F88A:loc_803F88A
