; ============================================================================
; Function: sub_8032456
; Address:  0x08032456 - 0x080324BE (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0x080324D8 (App_TIM6_IRQHandler) [Code_Near_Call]
; Callees (1):
;   -> 0x08001E3E (sub_8001E3E) [Code_Near_Call]
; ============================================================================

sub_8032456:
  ; XREF IN: 0x080324D8(Code_Near_Call)
  08032456  70B5              PUSH    {R4-R6,LR}
  08032458  2C48              LDR     R0, =GPIOB_CRL  ; XREF OUT: 0x0803250C:off_803250C, 0x40010C00:GPIOB_CRL
  0803245A  CFF7F0FC          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  0803245E  000A              LSRS    R0, R0, #8
  08032460  2B49              LDR     R1, =byte_20001F2C  ; XREF OUT: 0x08032510:off_8032510, 0x20001F2C:byte_20001F2C
  08032462  0A79              LDRB    R2, [R1,#(byte_20001F30 - 0x20001F2C)]  ; XREF OUT: 0x20001F30:byte_20001F30
  08032464  8242              CMP     R2, R0
  08032466  29D0              BEQ     locret_80324BC  ; XREF OUT: 0x080324BC:locret_80324BC
  08032468  0871              STRB    R0, [R1,#(byte_20001F30 - 0x20001F2C)]  ; XREF OUT: 0x20001F30:byte_20001F30
  0803246A  0246              MOV     R2, R0
  0803246C  1309              LSRS    R3, R2, #4
  0803246E  03F00103          AND.W   R3, R3, #1
  08032472  0C78              LDRB    R4, [R1]  ; XREF OUT: 0x20001F2C:byte_20001F2C
  08032474  2409              LSRS    R4, R4, #4
  08032476  04F00104          AND.W   R4, R4, #1
  0803247A  93EA040F          TEQ.W   R3, R4
  0803247E  0AD0              BEQ     loc_8032496  ; XREF OUT: 0x08032496:loc_8032496
  08032480  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001F2C:byte_20001F2C
  08032482  204C              LDR     R4, =byte_20001E24  ; XREF OUT: 0x08032504:off_8032504, 0x20001E24:byte_20001E24
  08032484  A57E              LDRB    R5, [R4,#(byte_20001E3E - 0x20001E24)]  ; XREF OUT: 0x20001E3E:byte_20001E3E
  08032486  5609              LSRS    R6, R2, #5
  08032488  06F00106          AND.W   R6, R6, #1
  0803248C  7340              EORS    R3, R6
  0803248E  14BF              ITE NE
  08032490  6B1C              ADDNE   R3, R5, #1
  08032492  6B1E              SUBEQ   R3, R5, #1
  08032494  A376              STRB    R3, [R4,#(byte_20001E3E - 0x20001E24)]  ; XREF OUT: 0x20001E3E:byte_20001E3E
loc_8032496:
  ; XREF IN: 0x0803247E(Code_Near_Jump)
  08032496  9309              LSRS    R3, R2, #6
  08032498  03F00103          AND.W   R3, R3, #1
  0803249C  4C78              LDRB    R4, [R1,#(byte_20001F2D - 0x20001F2C)]  ; XREF OUT: 0x20001F2D:byte_20001F2D
  0803249E  A409              LSRS    R4, R4, #6
  080324A0  04F00104          AND.W   R4, R4, #1
  080324A4  93EA040F          TEQ.W   R3, R4
  080324A8  08D0              BEQ     locret_80324BC  ; XREF OUT: 0x080324BC:locret_80324BC
  080324AA  4870              STRB    R0, [R1,#(byte_20001F2D - 0x20001F2C)]  ; XREF OUT: 0x20001F2D:byte_20001F2D
  080324AC  154C              LDR     R4, =byte_20001E24  ; XREF OUT: 0x08032504:off_8032504, 0x20001E24:byte_20001E24
  080324AE  E07E              LDRB    R0, [R4,#(byte_20001E3F - 0x20001E24)]  ; XREF OUT: 0x20001E3F:byte_20001E3F
  080324B0  93EAD211          EORS.W  R1, R3, R2,LSR#7
  080324B4  14BF              ITE NE
  080324B6  431C              ADDNE   R3, R0, #1
  080324B8  431E              SUBEQ   R3, R0, #1
  080324BA  E376              STRB    R3, [R4,#(byte_20001E3F - 0x20001E24)]  ; XREF OUT: 0x20001E3F:byte_20001E3F
locret_80324BC:
  ; XREF IN: 0x08032466(Code_Near_Jump), 0x080324A8(Code_Near_Jump)
  080324BC  70BD              POP     {R4-R6,PC}
