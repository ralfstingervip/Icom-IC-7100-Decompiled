; ============================================================================
; Function: App_TIM2_IRQHandler
; Address:  0x08067154 - 0x08067166 (size=120 bytes, chunks=2)
; Callees (3):
;   -> 0x08040D2A (sub_8040D2A) [Code_Near_Call]
;   -> 0x08066A9C (sub_8066A9C) [Code_Near_Call]
;   -> 0x08040D8E (App_SysTick_Handler) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0x08067154..0x08067166 ---
App_TIM2_IRQHandler:
  ; XREF IN: 0x080040B0(Data_Offset)
  08067154  00B5              PUSH    {LR}
  08067156  81B0              SUB     SP, SP, #4
  08067158  D9F7E7FD          BL      sub_8040D2A  ; XREF OUT: 0x08040D2A:sub_8040D2A
  0806715C  0349              LDR     R1, =(sub_8066A9C+1)  ; XREF OUT: 0x08066A9D, 0x0806716C:off_806716C
  0806715E  0248              LDR     R0, =0  ; XREF OUT: 0x08067168:dword_8067168
  08067160  8847              BLX     R1; sub_8066A9C  ; XREF OUT: 0x08066A9C:sub_8066A9C
  08067162  D9F714BE          B.W     loc_8040D8E  ; XREF OUT: 0x08040D8E:loc_8040D8E
; --- Chunk 0x08040D8E..0x08040DF4 ---
loc_8040D8E:
  ; XREF IN: 0x08067146(Code_Near_Jump), 0x08067162(Code_Near_Jump)
  08040D8E  484B              LDR     R3, =dword_20013440  ; XREF OUT: 0x08040EB0:off_8040EB0, 0x20013440:dword_20013440
  08040D90  BDE80440          POP.W   {R2,LR}
  08040D94  D869              LDR     R0, [R3,#(dword_2001345C - 0x20013440)]  ; XREF OUT: 0x2001345C:dword_2001345C
  08040D96  80F31188          MSR.W   BASEPRI, R0
  08040D9A  5879              LDRB    R0, [R3,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  08040D9C  401E              SUBS    R0, R0, #1
  08040D9E  5871              STRB    R0, [R3,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  08040DA0  25D1              BNE     loc_8040DEE  ; XREF OUT: 0x08040DEE:loc_8040DEE
  08040DA2  D878              LDRB    R0, [R3,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  08040DA4  90F0010F          TEQ.W   R0, #1
  08040DA8  21D0              BEQ     loc_8040DEE  ; XREF OUT: 0x08040DEE:loc_8040DEE
  08040DAA  5889              LDRH    R0, [R3,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08040DAC  90F0000F          TEQ.W   R0, #0
  08040DB0  1AD0              BEQ     loc_8040DE8  ; XREF OUT: 0x08040DE8:loc_8040DE8
  08040DB2  3E49              LDR     R1, =off_8066FA4  ; XREF OUT: 0x08040EAC:off_8040EAC, 0x08066FA4:off_8066FA4
  08040DB4  4969              LDR     R1, [R1,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08040DB6  51F82010          LDR.W   R1, [R1,R0,LSL#2]
  08040DBA  C868              LDR     R0, [R1,#0xC]
  08040DBC  90F0000F          TEQ.W   R0, #0
  08040DC0  12D1              BNE     loc_8040DE8  ; XREF OUT: 0x08040DE8:loc_8040DE8
  08040DC2  1EF0080F          TST.W   LR, #8
  08040DC6  05D1              BNE     loc_8040DD4  ; XREF OUT: 0x08040DD4:loc_8040DD4
  08040DC8  0098              LDR     R0, [SP,#arg_0]
  08040DCA  8546              MOV     SP, R0
  08040DCC  82F31188          MSR.W   BASEPRI, R2
  08040DD0  01B0              ADD     SP, SP, #4
  08040DD2  00BD              POP     {PC}
loc_8040DD4:
  ; XREF IN: 0x08040DC6(Code_Near_Jump), 0x08040DEC(Code_Near_Jump)
  08040DD4  4FF08071          MOV.W   R1, #0x1000000
  08040DD8  3A48              LDR     R0, =(sub_8040DF4+1)  ; XREF OUT: 0x08040EC4:off_8040EC4
  08040DDA  03B4              PUSH    {R0,R1}
  08040DDC  6FF0060E          MOV     LR, #0xFFFFFFF9
  08040DE0  82B0              SUB     SP, SP, #8
  08040DE2  0CB4              PUSH    {R2,R3}
  08040DE4  82B0              SUB     SP, SP, #8
  08040DE6  7047              BX      LR
loc_8040DE8:
  ; XREF IN: 0x08040DB0(Code_Near_Jump), 0x08040DC0(Code_Near_Jump)
  08040DE8  1EF0080F          TST.W   LR, #8
  08040DEC  F2D1              BNE     loc_8040DD4  ; XREF OUT: 0x08040DD4:loc_8040DD4
loc_8040DEE:
  ; XREF IN: 0x08040DA0(Code_Near_Jump), 0x08040DA8(Code_Near_Jump)
  08040DEE  82F31188          MSR.W   BASEPRI, R2
  08040DF2  7047              BX      LR
