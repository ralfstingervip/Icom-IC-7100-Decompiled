; ============================================================================
; Function: sub_8001A4E
; Address:  0x08001A4E - 0x08001A8C (size=62 bytes, chunks=1)
; Callers (2):
;   <- 0x08032CC4 (App_USART3_IRQHandler) [Code_Near_Call]
;   <- 0x08032CE0 (App_USART3_IRQHandler) [Code_Near_Call]
; ============================================================================

sub_8001A4E:
  ; XREF IN: 0x08032CC4(Code_Near_Call), 0x08032CE0(Code_Near_Call)
  08001A4E  30B4              PUSH    {R4,R5}
  08001A50  0A46              MOV     R2, R1
  08001A52  0021              MOVS    R1, #0
  08001A54  1306              LSLS    R3, R2, #0x18
  08001A56  5B0F              LSRS    R3, R3, #0x1D
  08001A58  0124              MOVS    R4, #1
  08001A5A  02F01F05          AND.W   R5, R2, #0x1F
  08001A5E  04FA05F5          LSL.W   R5, R4, R5
  08001A62  012B              CMP     R3, #1
  08001A64  08BF              IT EQ
  08001A66  8389              LDRHEQ  R3, [R0,#0xC]
  08001A68  03D0              BEQ     loc_8001A72  ; XREF OUT: 0x08001A72:loc_8001A72
  08001A6A  022B              CMP     R3, #2
  08001A6C  0CBF              ITE EQ
  08001A6E  038A              LDRHEQ  R3, [R0,#0x10]
  08001A70  838A              LDRHNE  R3, [R0,#0x14]
loc_8001A72:
  ; XREF IN: 0x08001A68(Code_Near_Jump)
  08001A72  2B40              ANDS    R3, R5
  08001A74  120A              LSRS    R2, R2, #8
  08001A76  04FA02F2          LSL.W   R2, R4, R2
  08001A7A  0088              LDRH    R0, [R0]
  08001A7C  1040              ANDS    R0, R2
  08001A7E  002B              CMP     R3, #0
  08001A80  1CBF              ITT NE
  08001A82  0028              CMPNE   R0, #0
  08001A84  0121              MOVNE   R1, #1
  08001A86  0846              MOV     R0, R1
  08001A88  30BC              POP     {R4,R5}
  08001A8A  7047              BX      LR
