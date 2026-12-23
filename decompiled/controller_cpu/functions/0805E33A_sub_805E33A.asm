; ============================================================================
; Function: sub_805E33A
; Address:  0x0805E33A - 0x0805E4BA (size=384 bytes, chunks=1)
; Callers (2):
;   <- 0x08040672 (sub_804054E) [Code_Near_Call]
;   <- 0x0805E5D8 (sub_805E4BA) [Code_Near_Jump]
; Callees (5):
;   -> 0x0802EFF2 (sub_802EFF2) [Code_Near_Call]
;   -> 0x0805E284 (sub_805E284) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
; ============================================================================

sub_805E33A:
  ; XREF IN: 0x08040934(Data_Offset)
  0805E33A  30B5              PUSH    {R4,R5,LR}
  0805E33C  87B0              SUB     SP, SP, #0x1C
  0805E33E  A74C              LDR     R4, =unk_20001044  ; XREF OUT: 0x0805E5DC:off_805E5DC, 0x20001044:unk_20001044
  0805E340  94F81D23          LDRB.W  R2, [R4,#(byte_20001361 - 0x20001044)]  ; XREF OUT: 0x20001361:byte_20001361
  0805E344  5521              MOVS    R1, #0x55 ; 'U'
  0805E346  0020              MOVS    R0, #0
  0805E348  D0F753FE          BL      sub_802EFF2  ; XREF OUT: 0x0802EFF2:sub_802EFF2
  0805E34C  0546              MOV     R5, R0
  0805E34E  FFF799FF          BL      sub_805E284  ; XREF OUT: 0x0805E284:sub_805E284
  0805E352  0020              MOVS    R0, #0
  0805E354  8DF81A00          STRB.W  R0, [SP,#0x28+var_E]
  0805E358  0120              MOVS    R0, #1
  0805E35A  8DF81900          STRB.W  R0, [SP,#0x28+var_F]
  0805E35E  02AA              ADD     R2, SP, #0x28+var_20
  0805E360  0021              MOVS    R1, #0
  0805E362  0020              MOVS    R0, #0
  0805E364  E2F79FF8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805E368  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E36C  0128              CMP     R0, #1
  0805E36E  0CBF              ITE EQ
  0805E370  0720              MOVEQ   R0, #7
  0805E372  0320              MOVNE   R0, #3
  0805E374  8DF81000          STRB.W  R0, [SP,#0x28+var_18]
  0805E378  C5EBC500          RSB.W   R0, R5, R5,LSL#3
  0805E37C  0FF26021          ADR.W   R1, unk_805E5E0  ; XREF OUT: 0x0805E5E0:unk_805E5E0
  0805E380  01EBC005          ADD.W   R5, R1, R0,LSL#3
  0805E384  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E388  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E38C  05EB8100          ADD.W   R0, R5, R1,LSL#2
  0805E390  4069              LDR     R0, [R0,#0x14]
  0805E392  D2F7C3F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805E396  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0805E39A  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E39E  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E3A2  05EB8100          ADD.W   R0, R5, R1,LSL#2
  0805E3A6  4069              LDR     R0, [R0,#0x14]
  0805E3A8  0590              STR     R0, [SP,#0x28+var_14]
  0805E3AA  94F81E03          LDRB.W  R0, [R4,#(byte_20001362 - 0x20001044)]  ; XREF OUT: 0x20001362:byte_20001362
  0805E3AE  9828              CMP     R0, #0x98
  0805E3B0  0CBF              ITE EQ
  0805E3B2  2921              MOVEQ   R1, #0x29 ; ')'
  0805E3B4  2A21              MOVNE   R1, #0x2A ; '*'
  0805E3B6  6AE0              B       loc_805E48E  ; XREF OUT: 0x0805E48E:loc_805E48E
loc_805E3B8:
  ; XREF IN: 0x08040672(Code_Near_Call), 0x0804093C(Data_Offset)
  0805E3B8  30B5              PUSH    {R4,R5,LR}
  0805E3BA  87B0              SUB     SP, SP, #0x1C
  0805E3BC  874D              LDR     R5, =unk_20001044  ; XREF OUT: 0x0805E5DC:off_805E5DC, 0x20001044:unk_20001044
  0805E3BE  95F81D23          LDRB.W  R2, [R5,#(byte_20001361 - 0x20001044)]  ; XREF OUT: 0x20001361:byte_20001361
  0805E3C2  5521              MOVS    R1, #0x55 ; 'U'
  0805E3C4  0020              MOVS    R0, #0
  0805E3C6  D0F714FE          BL      sub_802EFF2  ; XREF OUT: 0x0802EFF2:sub_802EFF2
  0805E3CA  0446              MOV     R4, R0
  0805E3CC  FFF75AFF          BL      sub_805E284  ; XREF OUT: 0x0805E284:sub_805E284
  0805E3D0  0020              MOVS    R0, #0
  0805E3D2  8DF81A00          STRB.W  R0, [SP,#0x28+var_E]
  0805E3D6  0120              MOVS    R0, #1
  0805E3D8  8DF81900          STRB.W  R0, [SP,#0x28+var_F]
  0805E3DC  02AA              ADD     R2, SP, #0x28+var_20
  0805E3DE  0021              MOVS    R1, #0
  0805E3E0  0020              MOVS    R0, #0
  0805E3E2  E2F760F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805E3E6  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E3EA  0128              CMP     R0, #1
  0805E3EC  0CBF              ITE EQ
  0805E3EE  0720              MOVEQ   R0, #7
  0805E3F0  0320              MOVNE   R0, #3
  0805E3F2  8DF81000          STRB.W  R0, [SP,#0x28+var_18]
  0805E3F6  C4EBC400          RSB.W   R0, R4, R4,LSL#3
  0805E3FA  0FF2E411          ADR.W   R1, unk_805E5E0  ; XREF OUT: 0x0805E5E0:unk_805E5E0
  0805E3FE  01EBC004          ADD.W   R4, R1, R0,LSL#3
  0805E402  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E406  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E40A  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E40E  0069              LDR     R0, [R0,#0x10]
  0805E410  D2F784F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805E414  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0805E418  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E41C  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E420  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E424  0069              LDR     R0, [R0,#0x10]
  0805E426  0590              STR     R0, [SP,#0x28+var_14]
  0805E428  05F21D35          ADDW    R5, R5, #0x31D
  0805E42C  6878              LDRB    R0, [R5,#(byte_20001362 - 0x20001361)]  ; XREF OUT: 0x20001362:byte_20001362
  0805E42E  9728              CMP     R0, #0x97
  0805E430  0CBF              ITE EQ
  0805E432  2921              MOVEQ   R1, #0x29 ; ')'
  0805E434  2A21              MOVNE   R1, #0x2A ; '*'
  0805E436  3520              MOVS    R0, #0x35 ; '5'
  0805E438  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805E43C  5220              MOVS    R0, #0x52 ; 'R'
  0805E43E  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  0805E442  4420              MOVS    R0, #0x44 ; 'D'
  0805E444  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  0805E448  1720              MOVS    R0, #0x17
  0805E44A  8DF80F00          STRB.W  R0, [SP,#0x28+var_19]
  0805E44E  0020              MOVS    R0, #0
  0805E450  0190              STR     R0, [SP,#0x28+var_24]
  0805E452  0090              STR     R0, [SP,#0x28+var_28]
  0805E454  0023              MOVS    R3, #0
  0805E456  04AA              ADD     R2, SP, #0x28+var_18
  0805E458  03A8              ADD     R0, SP, #0x28+var_1C
  0805E45A  DCF71EFB          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0805E45E  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E462  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E466  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E46A  4069              LDR     R0, [R0,#0x14]
  0805E46C  D2F756F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805E470  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0805E474  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E478  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E47C  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E480  4069              LDR     R0, [R0,#0x14]
  0805E482  0590              STR     R0, [SP,#0x28+var_14]
  0805E484  6878              LDRB    R0, [R5,#(byte_20001362 - 0x20001361)]  ; XREF OUT: 0x20001362:byte_20001362
  0805E486  9828              CMP     R0, #0x98
  0805E488  0CBF              ITE EQ
  0805E48A  2921              MOVEQ   R1, #0x29 ; ')'
  0805E48C  2A21              MOVNE   R1, #0x2A ; '*'
loc_805E48E:
  ; XREF IN: 0x0805E3B6(Code_Near_Jump), 0x0805E5D8(Code_Near_Jump)
  0805E48E  7B20              MOVS    R0, #0x7B ; '{'
  0805E490  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805E494  5220              MOVS    R0, #0x52 ; 'R'
  0805E496  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  0805E49A  4420              MOVS    R0, #0x44 ; 'D'
  0805E49C  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  0805E4A0  1720              MOVS    R0, #0x17
  0805E4A2  8DF80F00          STRB.W  R0, [SP,#0x28+var_19]
  0805E4A6  0020              MOVS    R0, #0
  0805E4A8  0190              STR     R0, [SP,#0x28+var_24]
  0805E4AA  0090              STR     R0, [SP,#0x28+var_28]
  0805E4AC  0023              MOVS    R3, #0
  0805E4AE  04AA              ADD     R2, SP, #0x28+var_18
  0805E4B0  03A8              ADD     R0, SP, #0x28+var_1C
  0805E4B2  DCF7F2FA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0805E4B6  07B0              ADD     SP, SP, #0x1C
  0805E4B8  30BD              POP     {R4,R5,PC}
