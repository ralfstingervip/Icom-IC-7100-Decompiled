; ============================================================================
; Function: sub_8032B38
; Address:  0x08032B38 - 0x08032B8C (size=84 bytes, chunks=1)
; Callers (3):
;   <- 0x08032A34 (sub_8032960) [Code_Near_Call]
;   <- 0x08032A44 (sub_8032960) [Code_Near_Call]
;   <- 0x08032B2A (sub_8032A94) [Code_Near_Call]
; Callees (3):
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x08001A30 (sub_8001A30) [Code_Near_Call]
;   -> 0x08001A00 (sub_8001A00) [Code_Near_Call]
; ============================================================================

sub_8032B38:
  ; XREF IN: 0x08032A34(Code_Near_Call), 0x08032A44(Code_Near_Call), 0x08032B2A(Code_Near_Call)
  08032B38  70B5              PUSH    {R4-R6,LR}
  08032B3A  1646              MOV     R6, R2
  08032B3C  804C              LDR     R4, =byte_20001F84  ; XREF OUT: 0x08032D40:off_8032D40, 0x20001F84:byte_20001F84
  08032B3E  2278              LDRB    R2, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032B40  9207              LSLS    R2, R2, #0x1E
  08032B42  22D4              BMI     locret_8032B8A  ; XREF OUT: 0x08032B8A:locret_8032B8A
  08032B44  854B              LDR     R3, =byte_20001C8C  ; XREF OUT: 0x08032D5C:off_8032D5C, 0x20001C8C:byte_20001C8C
  08032B46  1870              STRB    R0, [R3]  ; XREF OUT: 0x20001C8C:byte_20001C8C
  08032B48  72B6              CPSID   I
  08032B4A  3246              MOV     R2, R6
  08032B4C  581C              ADDS    R0, R3, #1
  08032B4E  FDF79BFD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08032B52  62B6              CPSIE   I
  08032B54  7B4D              LDR     R5, =byte_20001F26  ; XREF OUT: 0x08032D44:off_8032D44, 0x20001F26:byte_20001F26
  08032B56  701C              ADDS    R0, R6, #1
  08032B58  6870              STRB    R0, [R5,#(byte_20001F27 - 0x20001F26)]  ; XREF OUT: 0x20001F27:byte_20001F27
  08032B5A  72B6              CPSID   I
  08032B5C  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032B5E  40F00200          ORR.W   R0, R0, #2
  08032B62  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F84:byte_20001F84
  08032B64  0020              MOVS    R0, #0
  08032B66  A870              STRB    R0, [R5,#(byte_20001F28 - 0x20001F26)]  ; XREF OUT: 0x20001F28:byte_20001F28
  08032B68  774C              LDR     R4, =USART3_SR  ; XREF OUT: 0x08032D48:off_8032D48, 0x40004800:USART3_SR
  08032B6A  FE21              MOVS    R1, #0xFE
  08032B6C  2046              MOV     R0, R4
  08032B6E  CEF75FFF          BL      sub_8001A30  ; XREF OUT: 0x08001A30:sub_8001A30
  08032B72  FE20              MOVS    R0, #0xFE
  08032B74  E870              STRB    R0, [R5,#(byte_20001F29 - 0x20001F26)]  ; XREF OUT: 0x20001F29:byte_20001F29
  08032B76  0122              MOVS    R2, #1
  08032B78  40F22661          MOVW    R1, #0x626
  08032B7C  2046              MOV     R0, R4
  08032B7E  CEF73FFF          BL      sub_8001A00  ; XREF OUT: 0x08001A00:sub_8001A00
  08032B82  62B6              CPSIE   I
  08032B84  7148              LDR     R0, =word_20001F88  ; XREF OUT: 0x08032D4C:off_8032D4C, 0x20001F88:word_20001F88
  08032B86  0021              MOVS    R1, #0
  08032B88  C170              STRB    R1, [R0,#(word_20001F8A+1 - 0x20001F88)]  ; XREF OUT: 0x20001F8B
locret_8032B8A:
  ; XREF IN: 0x08032B42(Code_Near_Jump)
  08032B8A  70BD              POP     {R4-R6,PC}
