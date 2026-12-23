; ============================================================================
; Function: sub_8040D2A
; Address:  0x08040D2A - 0x08040D8E (size=100 bytes, chunks=1)
; Callers (2):
;   <- 0x0806713C (App_SysTick_Handler) [Code_Near_Call]
;   <- 0x08067158 (App_TIM2_IRQHandler) [Code_Near_Call]
; ============================================================================

sub_8040D2A:
  ; XREF IN: 0x0806713C(Code_Near_Call), 0x08067158(Code_Near_Call)
  08040D2A  72B6              CPSID   I
  08040D2C  EFF31180          MRS.W   R0, BASEPRI
  08040D30  5F4B              LDR     R3, =dword_20013440  ; XREF OUT: 0x08040EB0:off_8040EB0, 0x20013440:dword_20013440
  08040D32  0090              STR     R0, [SP,#arg_0]
  08040D34  5879              LDRB    R0, [R3,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  08040D36  90F0000F          TEQ.W   R0, #0
  08040D3A  00F10100          ADD.W   R0, R0, #1
  08040D3E  5871              STRB    R0, [R3,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  08040D40  23D1              BNE     loc_8040D8A  ; XREF OUT: 0x08040D8A:loc_8040D8A
  08040D42  D878              LDRB    R0, [R3,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  08040D44  90F0010F          TEQ.W   R0, #1
  08040D48  1FD0              BEQ     loc_8040D8A  ; XREF OUT: 0x08040D8A:loc_8040D8A
  08040D4A  019A              LDR     R2, [SP,#arg_4]
  08040D4C  5889              LDRH    R0, [R3,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08040D4E  90F0000F          TEQ.W   R0, #0
  08040D52  12D0              BEQ     loc_8040D7A  ; XREF OUT: 0x08040D7A:loc_8040D7A
  08040D54  5549              LDR     R1, =off_8066FA4  ; XREF OUT: 0x08040EAC:off_8040EAC, 0x08066FA4:off_8066FA4
  08040D56  4969              LDR     R1, [R1,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08040D58  51F82010          LDR.W   R1, [R1,R0,LSL#2]
  08040D5C  C868              LDR     R0, [R1,#0xC]
  08040D5E  90F0000F          TEQ.W   R0, #0
  08040D62  0AD1              BNE     loc_8040D7A  ; XREF OUT: 0x08040D7A:loc_8040D7A
  08040D64  5349              LDR     R1, =0x20014000  ; XREF OUT: 0x08040EB4:dword_8040EB4
  08040D66  A1F10801          SUB.W   R1, R1, #8
  08040D6A  6846              MOV     R0, SP
  08040D6C  8D46              MOV     SP, R1
  08040D6E  0090              STR     R0, [SP,#arg_0]
  08040D70  EFF31180          MRS.W   R0, BASEPRI
  08040D74  62B6              CPSIE   I
  08040D76  05B4              PUSH    {R0,R2}
  08040D78  7047              BX      LR
loc_8040D7A:
  ; XREF IN: 0x08040D52(Code_Near_Jump), 0x08040D62(Code_Near_Jump)
  08040D7A  12F0080F          TST.W   R2, #8
  08040D7E  04D0              BEQ     loc_8040D8A  ; XREF OUT: 0x08040D8A:loc_8040D8A
  08040D80  4C49              LDR     R1, =0x20014000  ; XREF OUT: 0x08040EB4:dword_8040EB4
  08040D82  EFF31180          MRS.W   R0, BASEPRI
  08040D86  8D46              MOV     SP, R1
  08040D88  05B4              PUSH    {R0,R2}
loc_8040D8A:
  ; XREF IN: 0x08040D40(Code_Near_Jump), 0x08040D48(Code_Near_Jump), 0x08040D7E(Code_Near_Jump)
  08040D8A  62B6              CPSIE   I
  08040D8C  7047              BX      LR
