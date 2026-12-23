; ============================================================================
; Function: sub_80402C2
; Address:  0x080402C2 - 0x08040352 (size=144 bytes, chunks=1)
; Callers (1):
;   <- 0x0804021E (sub_80401BC) [Code_Near_Call]
; Callees (5):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x08040352 (sub_8040352) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
; ============================================================================

sub_80402C2:
  ; XREF IN: 0x0804021E(Code_Near_Call)
  080402C2  30B5              PUSH    {R4,R5,LR}
  080402C4  89B0              SUB     SP, SP, #0x24
  080402C6  0546              MOV     R5, R0
  080402C8  0C46              MOV     R4, R1
  080402CA  0A21              MOVS    R1, #0xA
  080402CC  02A8              ADD     R0, SP, #0x30+var_28
  080402CE  F0F7BBF9          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  080402D2  0020              MOVS    R0, #0
  080402D4  8DF80000          STRB.W  R0, [SP,#0x30+var_30]
loc_80402D8:
  ; XREF IN: 0x080401B8(Data_Read)
  080402D8  00AA              ADD     R2, SP, #0x30+var_30
  080402DA  02A9              ADD     R1, SP, #0x30+var_28
  080402DC  2846              MOV     R0, R5
  080402DE  00F038F8          BL      sub_8040352  ; XREF OUT: 0x08040352:sub_8040352
  080402E2  02AD              ADD     R5, SP, #0x30+var_28
  080402E4  9DF80000          LDRB.W  R0, [SP,#0x30+var_30]
  080402E8  2F21              MOVS    R1, #0x2F ; '/'
  080402EA  4155              STRB    R1, [R0,R5]
  080402EC  9DF80000          LDRB.W  R0, [SP,#0x30+var_30]
  080402F0  401C              ADDS    R0, R0, #1
  080402F2  8DF80000          STRB.W  R0, [SP,#0x30+var_30]
  080402F6  00AA              ADD     R2, SP, #0x30+var_30
  080402F8  02A9              ADD     R1, SP, #0x30+var_28
  080402FA  2046              MOV     R0, R4
  080402FC  00F029F8          BL      sub_8040352  ; XREF OUT: 0x08040352:sub_8040352
  08040300  9DF80000          LDRB.W  R0, [SP,#0x30+var_30]
  08040304  0021              MOVS    R1, #0
  08040306  4155              STRB    R1, [R0,R5]
  08040308  8A20              MOVS    R0, #0x8A
  0804030A  8DF80400          STRB.W  R0, [SP,#0x30+var_2C]
  0804030E  0420              MOVS    R0, #4
  08040310  8DF80500          STRB.W  R0, [SP,#0x30+var_2B]
  08040314  3320              MOVS    R0, #0x33 ; '3'
  08040316  8DF80600          STRB.W  R0, [SP,#0x30+var_2A]
  0804031A  0A20              MOVS    R0, #0xA
  0804031C  8DF80700          STRB.W  R0, [SP,#0x30+var_29]
  08040320  0220              MOVS    R0, #2
  08040322  8DF81D00          STRB.W  R0, [SP,#0x30+var_13]
  08040326  8DF81E10          STRB.W  R1, [SP,#0x30+var_12]
  0804032A  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0804032E  02A8              ADD     R0, SP, #0x30+var_28
  08040330  F0F7F4F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08040334  8DF81C00          STRB.W  R0, [SP,#0x30+var_14]
  08040338  02A8              ADD     R0, SP, #0x30+var_28
  0804033A  0690              STR     R0, [SP,#0x30+var_18]
  0804033C  9DF81C10          LDRB.W  R1, [SP,#0x30+var_14]
  08040340  EFF781FE          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08040344  0122              MOVS    R2, #1
  08040346  05A9              ADD     R1, SP, #0x30+var_1C
  08040348  01A8              ADD     R0, SP, #0x30+var_2C
  0804034A  FAF743F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0804034E  09B0              ADD     SP, SP, #0x24 ; '$'
  08040350  30BD              POP     {R4,R5,PC}
