; ============================================================================
; Function: sub_806533C
; Address:  0x0806533C - 0x080653FE (size=194 bytes, chunks=1)
; Callers (8):
;   <- 0x08064CC4 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064CE4 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064D42 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064D6A (sub_8064C28) [Code_Near_Call]
;   <- 0x08064D94 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064E8C (sub_8064DA4) [Code_Near_Call]
;   <- 0x08064F5C (sub_8064E9C) [Code_Near_Call]
;   <- 0x08065048 (sub_8064F6A) [Code_Near_Call]
; Callees (5):
;   -> 0x08031584 (sub_8031584) [Code_Near_Call]
;   -> 0x080314EE (sub_80314EE) [Code_Near_Call]
;   -> 0x08031154 (sub_8031154) [Code_Near_Call]
;   -> 0x08001A9C (sub_8001A9C) [Code_Near_Call]
;   -> 0x0803116A (sub_803116A) [Code_Near_Jump]
; ============================================================================

sub_806533C:
  ; XREF IN: 0x08064CC4(Code_Near_Call), 0x08064CE4(Code_Near_Call), 0x08064D42(Code_Near_Call), 0x08064D6A(Code_Near_Call), 0x08064D94(Code_Near_Call), 0x08064E8C(Code_Near_Call), 0x08064F5C(Code_Near_Call), 0x08065048(Code_Near_Call)
  0806533C  70B5              PUSH    {R4-R6,LR}
  0806533E  82B0              SUB     SP, SP, #8
  08065340  8024              MOVS    R4, #0x80
  08065342  8025              MOVS    R5, #0x80
  08065344  0026              MOVS    R6, #0
  08065346  8DF80060          STRB.W  R6, [SP,#0x18+var_18]
  0806534A  3448              LDR     R0, =byte_20001FB4  ; XREF OUT: 0x0806541C:off_806541C, 0x20001FB4:byte_20001FB4
  0806534C  0121              MOVS    R1, #1
  0806534E  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB4:byte_20001FB4
  08065350  0A20              MOVS    R0, #0xA
  08065352  CCF717F9          BL      sub_8031584  ; XREF OUT: 0x08031584:sub_8031584
  08065356  2D48              LDR     R0, =byte_20001FBA  ; XREF OUT: 0x0806540C:off_806540C, 0x20001FBA:byte_20001FBA
  08065358  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  0806535A  A0F11C01          SUB.W   R1, R0, #0x1C
  0806535E  0429              CMP     R1, #4
  08065360  1DD2              BCS     loc_806539E  ; XREF OUT: 0x0806539E:loc_806539E
  08065362  FF26              MOVS    R6, #0xFF
  08065364  1C38              SUBS    R0, #0x1C
  08065366  4110              ASRS    R1, R0, #1
  08065368  00EB9171          ADD.W   R1, R0, R1,LSR#30
  0806536C  8910              ASRS    R1, R1, #2
  0806536E  B0EB8100          SUBS.W  R0, R0, R1,LSL#2
  08065372  05D0              BEQ     loc_8065380  ; XREF OUT: 0x08065380:loc_8065380
  08065374  0228              CMP     R0, #2
  08065376  0AD0              BEQ     loc_806538E  ; XREF OUT: 0x0806538E:loc_806538E
  08065378  06D3              BCC     loc_8065388  ; XREF OUT: 0x08065388:loc_8065388
  0806537A  0328              CMP     R0, #3
  0806537C  0BD0              BEQ     loc_8065396  ; XREF OUT: 0x08065396:loc_8065396
  0806537E  30E0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_8065380:
  ; XREF IN: 0x08065372(Code_Near_Jump)
  08065380  4020              MOVS    R0, #0x40 ; '@'
  08065382  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08065386  2CE0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_8065388:
  ; XREF IN: 0x08065378(Code_Near_Jump)
  08065388  8DF80040          STRB.W  R4, [SP,#0x18+var_18]
  0806538C  29E0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_806538E:
  ; XREF IN: 0x08065376(Code_Near_Jump)
  0806538E  2020              MOVS    R0, #0x20 ; ' '
  08065390  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08065394  25E0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_8065396:
  ; XREF IN: 0x0806537C(Code_Near_Jump)
  08065396  1020              MOVS    R0, #0x10
  08065398  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0806539C  21E0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_806539E:
  ; XREF IN: 0x08065360(Code_Near_Jump)
  0806539E  2D28              CMP     R0, #0x2D ; '-'
  080653A0  1FD2              BCS     def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
  080653A2  2038              SUBS    R0, #0x20 ; ' '
  080653A4  0A21              MOVS    R1, #0xA
  080653A6  90FBF1F1          SDIV.W  R1, R0, R1
  080653AA  01EB8102          ADD.W   R2, R1, R1,LSL#2
  080653AE  A0EB4200          SUB.W   R0, R0, R2,LSL#1
  080653B2  001F              SUBS    R0, R0, #4; switch 6 cases
  080653B4  0528              CMP     R0, #5
  080653B6  14D8              BHI     def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
  080653B8  DFE800F0          TBB.W   [PC,R0]; switch jump  ; XREF OUT: 0x080653C2:loc_80653C2, 0x080653C6:loc_80653C6, 0x080653CA:loc_80653CA, 0x080653CE:loc_80653CE
jpt_80653B8:
  080653BC  03                DCB 3; jump table for switch statement
  080653BD  05                DCB 5
  080653BE  07                DCB 7
  080653BF  09                DCB 9
  080653C0  0B                DCB 0xB
  080653C1  0F                DCB 0xF
loc_80653C2:
  ; XREF IN: 0x080653B8(Code_Near_Jump)
  080653C2  0024              MOVS    R4, #0; jumptable 080653B8 case 4
  080653C4  0DE0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_80653C6:
  ; XREF IN: 0x080653B8(Code_Near_Jump)
  080653C6  FF24              MOVS    R4, #0xFF; jumptable 080653B8 case 5
  080653C8  0BE0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_80653CA:
  ; XREF IN: 0x080653B8(Code_Near_Jump)
  080653CA  0025              MOVS    R5, #0; jumptable 080653B8 case 6
  080653CC  09E0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_80653CE:
  ; XREF IN: 0x080653B8(Code_Near_Jump)
  080653CE  FF25              MOVS    R5, #0xFF; jumptable 080653B8 case 7
  080653D0  07E0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_80653D2:
  ; XREF IN: 0x080653B8(Code_Near_Jump)
  080653D2  F020              MOVS    R0, #0xF0; jumptable 080653B8 case 8
  080653D4  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  080653D8  03E0              B       def_80653B8; jumptable 080653B8 default case  ; XREF OUT: 0x080653E2:def_80653B8
loc_80653DA:
  ; XREF IN: 0x080653B8(Code_Near_Jump)
  080653DA  F020              MOVS    R0, #0xF0; jumptable 080653B8 case 9
  080653DC  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  080653E0  FF26              MOVS    R6, #0xFF
def_80653B8:
  ; XREF IN: 0x0806537E(Code_Near_Jump), 0x08065386(Code_Near_Jump), 0x0806538C(Code_Near_Jump), 0x08065394(Code_Near_Jump), 0x0806539C(Code_Near_Jump), 0x080653A0(Code_Near_Jump), 0x080653B6(Code_Near_Jump), 0x080653C4(Code_Near_Jump), ... (+4)
  080653E2  2046              MOV     R0, R4; jumptable 080653B8 default case
  080653E4  CCF783F8          BL      sub_80314EE  ; XREF OUT: 0x080314EE:sub_80314EE
  080653E8  2846              MOV     R0, R5
  080653EA  CBF7B3FE          BL      sub_8031154  ; XREF OUT: 0x08031154:sub_8031154
  080653EE  0098              LDR     R0, [SP,#0x18+var_18]
  080653F0  9CF754FB          BL      sub_8001A9C  ; XREF OUT: 0x08001A9C:sub_8001A9C
  080653F4  3046              MOV     R0, R6
  080653F6  BDE87640          POP.W   {R1,R2,R4-R6,LR}
  080653FA  CBF7B6BE          B.W     sub_803116A  ; XREF OUT: 0x0803116A:sub_803116A
