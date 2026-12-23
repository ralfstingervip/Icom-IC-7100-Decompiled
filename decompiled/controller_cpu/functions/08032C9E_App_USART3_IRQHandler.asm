; ============================================================================
; Function: App_USART3_IRQHandler
; Address:  0x08032C9E - 0x08032D40 (size=162 bytes, chunks=1)
; Callees (7):
;   -> 0x08001A40 (sub_8001A40) [Code_Near_Call]
;   -> 0x08001A38 (sub_8001A38) [Code_Near_Call]
;   -> 0x08001A4E (sub_8001A4E) [Code_Near_Call]
;   -> 0x08001A8C (sub_8001A8C) [Code_Near_Call]
;   -> 0x08032B8C (sub_8032B8C) [Code_Near_Call]
;   -> 0x08001A00 (sub_8001A00) [Code_Near_Jump]
;   -> 0x08001A30 (sub_8001A30) [Code_Near_Call]
; ============================================================================

App_USART3_IRQHandler:
  ; XREF IN: 0x080040DC(Data_Offset)
  08032C9E  70B5              PUSH    {R4-R6,LR}
  08032CA0  294C              LDR     R4, =USART3_SR  ; XREF OUT: 0x08032D48:off_8032D48, 0x40004800:USART3_SR
  08032CA2  0E21              MOVS    R1, #0xE
  08032CA4  2046              MOV     R0, R4
  08032CA6  CEF7CBFE          BL      sub_8001A40  ; XREF OUT: 0x08001A40:sub_8001A40
  08032CAA  0128              CMP     R0, #1
  08032CAC  06D1              BNE     loc_8032CBC  ; XREF OUT: 0x08032CBC:loc_8032CBC
  08032CAE  2046              MOV     R0, R4
  08032CB0  CEF7C2FE          BL      sub_8001A38  ; XREF OUT: 0x08001A38:sub_8001A38
  08032CB4  2348              LDR     R0, =byte_20001F26  ; XREF OUT: 0x08032D44:off_8032D44, 0x20001F26:byte_20001F26
  08032CB6  0021              MOVS    R1, #0
  08032CB8  8180              STRH    R1, [R0,#(word_20001F2A - 0x20001F26)]  ; XREF OUT: 0x20001F2A:word_20001F2A
  08032CBA  0DE0              B       loc_8032CD8  ; XREF OUT: 0x08032CD8:loc_8032CD8
loc_8032CBC:
  ; XREF IN: 0x08032CAC(Code_Near_Jump)
  08032CBC  40F22555          MOVW    R5, #0x525
  08032CC0  2946              MOV     R1, R5
  08032CC2  2046              MOV     R0, R4
  08032CC4  CEF7C3FE          BL      sub_8001A4E  ; XREF OUT: 0x08001A4E:sub_8001A4E
  08032CC8  0128              CMP     R0, #1
  08032CCA  05D1              BNE     loc_8032CD8  ; XREF OUT: 0x08032CD8:loc_8032CD8
  08032CCC  2946              MOV     R1, R5
  08032CCE  2046              MOV     R0, R4
  08032CD0  CEF7DCFE          BL      sub_8001A8C  ; XREF OUT: 0x08001A8C:sub_8001A8C
  08032CD4  FFF75AFF          BL      sub_8032B8C  ; XREF OUT: 0x08032B8C:sub_8032B8C
loc_8032CD8:
  ; XREF IN: 0x08032CBA(Code_Near_Jump), 0x08032CCA(Code_Near_Jump)
  08032CD8  40F22666          MOVW    R6, #0x626
  08032CDC  3146              MOV     R1, R6
  08032CDE  2046              MOV     R0, R4
  08032CE0  CEF7B5FE          BL      sub_8001A4E  ; XREF OUT: 0x08001A4E:sub_8001A4E
  08032CE4  0128              CMP     R0, #1
  08032CE6  2AD1              BNE     locret_8032D3E  ; XREF OUT: 0x08032D3E:locret_8032D3E
  08032CE8  3146              MOV     R1, R6
  08032CEA  2046              MOV     R0, R4
  08032CEC  CEF7CEFE          BL      sub_8001A8C  ; XREF OUT: 0x08001A8C:sub_8001A8C
  08032CF0  144D              LDR     R5, =byte_20001F26  ; XREF OUT: 0x08032D44:off_8032D44, 0x20001F26:byte_20001F26
  08032CF2  E878              LDRB    R0, [R5,#(byte_20001F29 - 0x20001F26)]  ; XREF OUT: 0x20001F29:byte_20001F29
  08032CF4  FD28              CMP     R0, #0xFD
  08032CF6  0BD1              BNE     loc_8032D10  ; XREF OUT: 0x08032D10:loc_8032D10
  08032CF8  1148              LDR     R0, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  08032CFA  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032CFC  01F0FD01          AND.W   R1, R1, #0xFD
  08032D00  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032D02  0022              MOVS    R2, #0
  08032D04  3146              MOV     R1, R6
  08032D06  2046              MOV     R0, R4
  08032D08  BDE87040          POP.W   {R4-R6,LR}
  08032D0C  CEF778BE          B.W     sub_8001A00  ; XREF OUT: 0x08001A00:sub_8001A00
loc_8032D10:
  ; XREF IN: 0x08032CF6(Code_Near_Jump)
  08032D10  A978              LDRB    R1, [R5,#(byte_20001F28 - 0x20001F26)]  ; XREF OUT: 0x20001F28:byte_20001F28
  08032D12  6A78              LDRB    R2, [R5,#(byte_20001F27 - 0x20001F26)]  ; XREF OUT: 0x20001F27:byte_20001F27
  08032D14  9142              CMP     R1, R2
  08032D16  08BF              IT EQ
  08032D18  FD26              MOVEQ   R6, #0xFD
  08032D1A  0BD0              BEQ     loc_8032D34  ; XREF OUT: 0x08032D34:loc_8032D34
  08032D1C  0F4A              LDR     R2, =byte_20001C8C  ; XREF OUT: 0x08032D5C:off_8032D5C, 0x20001C8C:byte_20001C8C
  08032D1E  8E5C              LDRB    R6, [R1,R2]
  08032D20  FD2E              CMP     R6, #0xFD
  08032D22  05D3              BCC     loc_8032D30  ; XREF OUT: 0x08032D30:loc_8032D30
  08032D24  FF28              CMP     R0, #0xFF
  08032D26  18BF              IT NE
  08032D28  FF26              MOVNE   R6, #0xFF
  08032D2A  03D1              BNE     loc_8032D34  ; XREF OUT: 0x08032D34:loc_8032D34
  08032D2C  06F00F06          AND.W   R6, R6, #0xF
loc_8032D30:
  ; XREF IN: 0x08032D22(Code_Near_Jump)
  08032D30  481C              ADDS    R0, R1, #1
  08032D32  A870              STRB    R0, [R5,#(byte_20001F28 - 0x20001F26)]  ; XREF OUT: 0x20001F28:byte_20001F28
loc_8032D34:
  ; XREF IN: 0x08032D1A(Code_Near_Jump), 0x08032D2A(Code_Near_Jump)
  08032D34  3146              MOV     R1, R6
  08032D36  2046              MOV     R0, R4
  08032D38  CEF77AFE          BL      sub_8001A30  ; XREF OUT: 0x08001A30:sub_8001A30
  08032D3C  EE70              STRB    R6, [R5,#(byte_20001F29 - 0x20001F26)]  ; XREF OUT: 0x20001F29:byte_20001F29
locret_8032D3E:
  ; XREF IN: 0x08032CE6(Code_Near_Jump)
  08032D3E  70BD              POP     {R4-R6,PC}
