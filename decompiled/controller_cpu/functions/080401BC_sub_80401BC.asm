; ============================================================================
; Function: sub_80401BC
; Address:  0x080401BC - 0x08040234 (size=120 bytes, chunks=1)
; Callers (24):
;   <- 0x08034F56 (sub_8034ED4) [Code_Near_Call]
;   <- 0x080350F4 (sub_8035074) [Code_Near_Call]
;   <- 0x0803527E (sub_803520E) [Code_Near_Call]
;   <- 0x080353DA (sub_803520E) [Code_Near_Call]
;   <- 0x0803574A (sub_803520E) [Code_Near_Call]
;   <- 0x08035D16 (sub_803520E) [Code_Near_Call]
;   <- 0x08035ED2 (sub_8035E50) [Code_Near_Call]
;   <- 0x0803601C (sub_8035E50) [Code_Near_Call]
;   <- 0x080361C4 (sub_8036142) [Code_Near_Call]
;   <- 0x08036432 (sub_8036142) [Code_Near_Call]
;   <- 0x080365BE (sub_8036142) [Code_Near_Call]
;   <- 0x08036A60 (sub_8036142) [Code_Near_Call]
;   <- 0x0803781E (sub_8036142) [Code_Near_Call]
;   <- 0x0803792E (sub_8036142) [Code_Near_Call]
;   <- 0x08037A4A (sub_8036142) [Code_Near_Call]
;   <- 0x08037BBC (sub_8036142) [Code_Near_Call]
;   <- 0x08037D26 (sub_8036142) [Code_Near_Call]
;   <- 0x08038086 (sub_8036142) [Code_Near_Call]
;   <- 0x080383EE (sub_8036142) [Code_Near_Call]
;   <- 0x08038880 (sub_8036142) [Code_Near_Call]
;   <- 0x08039150 (sub_8036142) [Code_Near_Call]
;   <- 0x08039AAA (sub_8036142) [Code_Near_Call]
;   <- 0x08039F2A (sub_8039EB0) [Code_Near_Call]
;   <- 0x0803A1A4 (sub_803A12C) [Code_Near_Call]
; Callees (4):
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803E360 (sub_803E360) [Code_Near_Call]
;   -> 0x080402C2 (sub_80402C2) [Code_Near_Call]
; ============================================================================

sub_80401BC:
  ; XREF IN: 0x08034F56(Code_Near_Call), 0x080350F4(Code_Near_Call), 0x0803527E(Code_Near_Call), 0x080353DA(Code_Near_Call), 0x0803574A(Code_Near_Call), 0x08035D16(Code_Near_Call), 0x08035ED2(Code_Near_Call), 0x0803601C(Code_Near_Call), ... (+16)
  080401BC  2DE9F047          PUSH.W  {R4-R10,LR}
  080401C0  82B0              SUB     SP, SP, #8
  080401C2  0646              MOV     R6, R0
  080401C4  8846              MOV     R8, R1
  080401C6  1746              MOV     R7, R2
  080401C8  9946              MOV     R9, R3
  080401CA  0A9C              LDR     R4, [SP,#0x28+arg_0]
  080401CC  0B9D              LDR     R5, [SP,#0x28+arg_4]
  080401CE  DFF830A3          LDR.W   R10, =unk_804C024  ; XREF OUT: 0x08040500:off_8040500, 0x0804C024:unk_804C024
  080401D2  0023              MOVS    R3, #0
  080401D4  5246              MOV     R2, R10
  080401D6  0021              MOVS    R1, #0
  080401D8  0846              MOV     R0, R1
  080401DA  FBF74DFF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  080401DE  0920              MOVS    R0, #9
  080401E0  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  080401E4  0020              MOVS    R0, #0
  080401E6  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  080401EA  B620              MOVS    R0, #0xB6
  080401EC  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  080401F0  0E20              MOVS    R0, #0xE
  080401F2  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  080401F6  1521              MOVS    R1, #0x15
  080401F8  00A8              ADD     R0, SP, #0x28+var_28
  080401FA  FAF747F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080401FE  2A46              MOV     R2, R5
  08040200  4146              MOV     R1, R8
  08040202  3046              MOV     R0, R6
  08040204  FEF7ACF8          BL      sub_803E360  ; XREF OUT: 0x0803E360:sub_803E360
  08040208  022F              CMP     R7, #2
  0804020A  04D1              BNE     loc_8040216  ; XREF OUT: 0x08040216:loc_8040216
  0804020C  BD48              LDR     R0, =unk_20001044  ; XREF OUT: 0x08040504:off_8040504, 0x20001044:unk_20001044
  0804020E  90F82900          LDRB.W  R0, [R0,#(byte_2000106D - 0x20001044)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08040212  10B9              CBNZ    R0, loc_804021A  ; XREF OUT: 0x0804021A:loc_804021A
  08040214  05E0              B       loc_8040222  ; XREF OUT: 0x08040222:loc_8040222
loc_8040216:
  ; XREF IN: 0x0804020A(Code_Near_Jump)
  08040216  012F              CMP     R7, #1
  08040218  03D1              BNE     loc_8040222  ; XREF OUT: 0x08040222:loc_8040222
loc_804021A:
  ; XREF IN: 0x08040212(Code_Near_Jump)
  0804021A  4946              MOV     R1, R9
  0804021C  A0B2              UXTH    R0, R4
  0804021E  00F050F8          BL      sub_80402C2  ; XREF OUT: 0x080402C2:sub_80402C2
loc_8040222:
  ; XREF IN: 0x08040214(Code_Near_Jump), 0x08040218(Code_Near_Jump)
  08040222  0023              MOVS    R3, #0
  08040224  0AF10802          ADD.W   R2, R10, #8
  08040228  0021              MOVS    R1, #0
  0804022A  BF20              MOVS    R0, #0xBF
  0804022C  FBF724FF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08040230  BDE8F387          POP.W   {R0,R1,R4-R10,PC}
