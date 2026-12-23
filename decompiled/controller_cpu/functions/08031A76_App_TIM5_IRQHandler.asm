; ============================================================================
; Function: App_TIM5_IRQHandler
; Address:  0x08031A76 - 0x08031A98 (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0x080023A8 (sub_80023A8) [Code_Near_Call]
;   -> 0x08033868 (sub_8033868) [Code_Near_Jump]
; ============================================================================

App_TIM5_IRQHandler:
  ; XREF IN: 0x08004108(Data_Offset)
  08031A76  80B5              PUSH    {R7,LR}
  08031A78  0121              MOVS    R1, #1
  08031A7A  1448              LDR     R0, =TIM5_CR1  ; XREF OUT: 0x08031ACC:off_8031ACC, 0x40000C00:TIM5_CR1
  08031A7C  D0F794FC          BL      sub_80023A8  ; XREF OUT: 0x080023A8:sub_80023A8
  08031A80  0D48              LDR     R0, =byte_20001E04  ; XREF OUT: 0x08031AB8:off_8031AB8, 0x20001E04:byte_20001E04
  08031A82  817A              LDRB    R1, [R0,#(byte_20001E0E - 0x20001E04)]  ; XREF OUT: 0x20001E0E:byte_20001E0E
  08031A84  39B1              CBZ     R1, locret_8031A96  ; XREF OUT: 0x08031A96:locret_8031A96
  08031A86  0021              MOVS    R1, #0
  08031A88  8172              STRB    R1, [R0,#(byte_20001E0E - 0x20001E04)]  ; XREF OUT: 0x20001E0E:byte_20001E0E
  08031A8A  0121              MOVS    R1, #1
  08031A8C  0E48              LDR     R0, =ADC1_SR  ; XREF OUT: 0x08031AC8:off_8031AC8, 0x40012400:ADC1_SR
  08031A8E  BDE80440          POP.W   {R2,LR}
  08031A92  01F0E9BE          B.W     sub_8033868  ; XREF OUT: 0x08033868:sub_8033868
locret_8031A96:
  ; XREF IN: 0x08031A84(Code_Near_Jump)
  08031A96  01BD              POP     {R0,PC}
