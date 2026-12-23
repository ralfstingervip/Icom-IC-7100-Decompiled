; ============================================================================
; Function: sub_8032526
; Address:  0x08032526 - 0x0803258A (size=100 bytes, chunks=1)
; Callers (3):
;   <- 0x08030ECA (sub_8030E6A) [Code_Near_Call]
;   <- 0x08065328 (sub_8065312) [Code_Near_Call]
;   <- 0x08066B68 (sub_8066AB6) [Code_Near_Call]
; Callees (2):
;   -> 0x08001E44 (sub_8001E44) [Code_Near_Call]
;   -> 0x08001E2E (sub_8001E2E) [Code_Near_Call]
; ============================================================================

sub_8032526:
  ; XREF IN: 0x08030ECA(Code_Near_Call), 0x08065328(Code_Near_Call), 0x08066B68(Code_Near_Call)
  08032526  10B5              PUSH    {R4,LR}
  08032528  184C              LDR     R4, =byte_20001F90  ; XREF OUT: 0x0803258C:off_803258C, 0x20001F90:byte_20001F90
  0803252A  4FF48061          MOV.W   R1, #0x400
  0803252E  1948              LDR     R0, =GPIOE_CRL  ; XREF OUT: 0x08032594:off_8032594, 0x40011800:GPIOE_CRL
  08032530  CFF788FC          BL      sub_8001E44  ; XREF OUT: 0x08001E44:sub_8001E44
  08032534  0128              CMP     R0, #1
  08032536  19D1              BNE     loc_803256C  ; XREF OUT: 0x0803256C:loc_803256C
  08032538  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F90:byte_20001F90
  0803253A  4007              LSLS    R0, R0, #0x1D
  0803253C  0BD5              BPL     loc_8032556  ; XREF OUT: 0x08032556:loc_8032556
  0803253E  4FF48051          MOV.W   R1, #0x1000
  08032542  1548              LDR     R0, =GPIOA_CRL  ; XREF OUT: 0x08032598:off_8032598, 0x40010800:GPIOA_CRL
  08032544  CFF773FC          BL      sub_8001E2E  ; XREF OUT: 0x08001E2E:sub_8001E2E
  08032548  1449              LDR     R1, =byte_20001E24  ; XREF OUT: 0x0803259C:off_803259C, 0x20001E24:byte_20001E24
  0803254A  4A7C              LDRB    R2, [R1,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  0803254C  02F0FD02          AND.W   R2, R2, #0xFD
  08032550  42EA4000          ORR.W   R0, R2, R0,LSL#1
  08032554  17E0              B       loc_8032586  ; XREF OUT: 0x08032586:loc_8032586
loc_8032556:
  ; XREF IN: 0x0803253C(Code_Near_Jump)
  08032556  0E48              LDR     R0, =word_20001F10  ; XREF OUT: 0x08032590:off_8032590, 0x20001F10:word_20001F10
  08032558  007A              LDRB    R0, [R0,#(word_20001F18 - 0x20001F10)]  ; XREF OUT: 0x20001F18:word_20001F18
  0803255A  0228              CMP     R0, #2
  0803255C  14D3              BCC     locret_8032588  ; XREF OUT: 0x08032588:locret_8032588
  0803255E  72B6              CPSID   I
  08032560  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032562  40F00400          ORR.W   R0, R0, #4
  08032566  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032568  62B6              CPSIE   I
  0803256A  10BD              POP     {R4,PC}
loc_803256C:
  ; XREF IN: 0x08032536(Code_Near_Jump)
  0803256C  72B6              CPSID   I
  0803256E  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032570  00F0FB00          AND.W   R0, R0, #0xFB
  08032574  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032576  62B6              CPSIE   I
  08032578  0548              LDR     R0, =word_20001F10  ; XREF OUT: 0x08032590:off_8032590, 0x20001F10:word_20001F10
  0803257A  0021              MOVS    R1, #0
  0803257C  0172              STRB    R1, [R0,#(word_20001F18 - 0x20001F10)]  ; XREF OUT: 0x20001F18:word_20001F18
  0803257E  0749              LDR     R1, =byte_20001E24  ; XREF OUT: 0x0803259C:off_803259C, 0x20001E24:byte_20001E24
  08032580  487C              LDRB    R0, [R1,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  08032582  00F0FD00          AND.W   R0, R0, #0xFD
loc_8032586:
  ; XREF IN: 0x08032554(Code_Near_Jump)
  08032586  4874              STRB    R0, [R1,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
locret_8032588:
  ; XREF IN: 0x0803255C(Code_Near_Jump)
  08032588  10BD              POP     {R4,PC}
