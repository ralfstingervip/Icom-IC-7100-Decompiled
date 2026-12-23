; ============================================================================
; Function: sub_805E4BA
; Address:  0x0805E4BA - 0x0805E5DA (size=288 bytes, chunks=1)
; Callees (6):
;   -> 0x0802EFF2 (sub_802EFF2) [Code_Near_Call]
;   -> 0x0805E284 (sub_805E284) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x0805E48E (sub_805E33A) [Code_Near_Jump]
; ============================================================================

sub_805E4BA:
  ; XREF IN: 0x08040944(Data_Offset)
  0805E4BA  30B5              PUSH    {R4,R5,LR}
  0805E4BC  87B0              SUB     SP, SP, #0x1C
  0805E4BE  474D              LDR     R5, =unk_20001044  ; XREF OUT: 0x0805E5DC:off_805E5DC, 0x20001044:unk_20001044
  0805E4C0  95F81D23          LDRB.W  R2, [R5,#(byte_20001361 - 0x20001044)]  ; XREF OUT: 0x20001361:byte_20001361
  0805E4C4  5521              MOVS    R1, #0x55 ; 'U'
  0805E4C6  0020              MOVS    R0, #0
  0805E4C8  D0F793FD          BL      sub_802EFF2  ; XREF OUT: 0x0802EFF2:sub_802EFF2
  0805E4CC  0446              MOV     R4, R0
  0805E4CE  FFF7D9FE          BL      sub_805E284  ; XREF OUT: 0x0805E284:sub_805E284
  0805E4D2  0020              MOVS    R0, #0
  0805E4D4  8DF81A00          STRB.W  R0, [SP,#0x28+var_E]
  0805E4D8  0120              MOVS    R0, #1
  0805E4DA  8DF81900          STRB.W  R0, [SP,#0x28+var_F]
  0805E4DE  02AA              ADD     R2, SP, #0x28+var_20
  0805E4E0  0021              MOVS    R1, #0
  0805E4E2  04A8              ADD     R0, SP, #0x28+var_18
  0805E4E4  E1F7DFFF          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805E4E8  C4EBC400          RSB.W   R0, R4, R4,LSL#3
  0805E4EC  0FF2F001          ADR.W   R1, unk_805E5E0  ; XREF OUT: 0x0805E5E0:unk_805E5E0
  0805E4F0  01EBC004          ADD.W   R4, R1, R0,LSL#3
  0805E4F4  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E4F8  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E4FC  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E500  0069              LDR     R0, [R0,#0x10]
  0805E502  D2F70BF9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805E506  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0805E50A  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E50E  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E512  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E516  0069              LDR     R0, [R0,#0x10]
  0805E518  0590              STR     R0, [SP,#0x28+var_14]
  0805E51A  05F21D35          ADDW    R5, R5, #0x31D
  0805E51E  6878              LDRB    R0, [R5,#(byte_20001362 - 0x20001361)]  ; XREF OUT: 0x20001362:byte_20001362
  0805E520  9728              CMP     R0, #0x97
  0805E522  0CBF              ITE EQ
  0805E524  2921              MOVEQ   R1, #0x29 ; ')'
  0805E526  2A21              MOVNE   R1, #0x2A ; '*'
  0805E528  0A20              MOVS    R0, #0xA
  0805E52A  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805E52E  5220              MOVS    R0, #0x52 ; 'R'
  0805E530  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  0805E534  3620              MOVS    R0, #0x36 ; '6'
  0805E536  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  0805E53A  1720              MOVS    R0, #0x17
  0805E53C  8DF80F00          STRB.W  R0, [SP,#0x28+var_19]
  0805E540  0020              MOVS    R0, #0
  0805E542  0190              STR     R0, [SP,#0x28+var_24]
  0805E544  0090              STR     R0, [SP,#0x28+var_28]
  0805E546  0023              MOVS    R3, #0
  0805E548  04AA              ADD     R2, SP, #0x28+var_18
  0805E54A  03A8              ADD     R0, SP, #0x28+var_1C
  0805E54C  DCF7A5FA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0805E550  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E554  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E558  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E55C  4069              LDR     R0, [R0,#0x14]
  0805E55E  D2F7DDF8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805E562  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0805E566  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E56A  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E56E  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E572  4069              LDR     R0, [R0,#0x14]
  0805E574  0590              STR     R0, [SP,#0x28+var_14]
  0805E576  6878              LDRB    R0, [R5,#(byte_20001362 - 0x20001361)]  ; XREF OUT: 0x20001362:byte_20001362
  0805E578  9828              CMP     R0, #0x98
  0805E57A  0CBF              ITE EQ
  0805E57C  2921              MOVEQ   R1, #0x29 ; ')'
  0805E57E  2A21              MOVNE   R1, #0x2A ; '*'
  0805E580  4220              MOVS    R0, #0x42 ; 'B'
  0805E582  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805E586  5220              MOVS    R0, #0x52 ; 'R'
  0805E588  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  0805E58C  3620              MOVS    R0, #0x36 ; '6'
  0805E58E  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  0805E592  1720              MOVS    R0, #0x17
  0805E594  8DF80F00          STRB.W  R0, [SP,#0x28+var_19]
  0805E598  0020              MOVS    R0, #0
  0805E59A  0190              STR     R0, [SP,#0x28+var_24]
  0805E59C  0090              STR     R0, [SP,#0x28+var_28]
  0805E59E  0023              MOVS    R3, #0
  0805E5A0  04AA              ADD     R2, SP, #0x28+var_18
  0805E5A2  03A8              ADD     R0, SP, #0x28+var_1C
  0805E5A4  DCF779FA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0805E5A8  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E5AC  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E5B0  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E5B4  8069              LDR     R0, [R0,#0x18]
  0805E5B6  D2F7B1F8          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0805E5BA  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0805E5BE  9DF80800          LDRB.W  R0, [SP,#0x28+var_20]
  0805E5C2  C0EBC001          RSB.W   R1, R0, R0,LSL#3
  0805E5C6  04EB8100          ADD.W   R0, R4, R1,LSL#2
  0805E5CA  8069              LDR     R0, [R0,#0x18]
  0805E5CC  0590              STR     R0, [SP,#0x28+var_14]
  0805E5CE  6878              LDRB    R0, [R5,#(byte_20001362 - 0x20001361)]  ; XREF OUT: 0x20001362:byte_20001362
  0805E5D0  9928              CMP     R0, #0x99
  0805E5D2  0CBF              ITE EQ
  0805E5D4  2921              MOVEQ   R1, #0x29 ; ')'
  0805E5D6  2A21              MOVNE   R1, #0x2A ; '*'
  0805E5D8  59E7              B       loc_805E48E  ; XREF OUT: 0x0805E48E:loc_805E48E
