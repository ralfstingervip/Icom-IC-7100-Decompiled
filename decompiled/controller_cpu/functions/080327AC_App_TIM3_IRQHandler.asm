; ============================================================================
; Function: App_TIM3_IRQHandler
; Address:  0x080327AC - 0x080328AC (size=256 bytes, chunks=1)
; Callees (5):
;   -> 0x080023A8 (sub_80023A8) [Code_Near_Call]
;   -> 0x08002394 (sub_8002394) [Code_Near_Call]
;   -> 0x08002390 (sub_8002390) [Code_Near_Call]
;   -> 0x08002398 (sub_8002398) [Code_Near_Call]
;   -> 0x080023A6 (sub_80023A6) [Code_Near_Call]
; ============================================================================

App_TIM3_IRQHandler:
  ; XREF IN: 0x080040B4(Data_Offset)
  080327AC  38B5              PUSH    {R3-R5,LR}
  080327AE  3F4D              LDR     R5, =TIM3_CR1  ; XREF OUT: 0x080328AC:off_80328AC, 0x40000400:TIM3_CR1
  080327B0  0221              MOVS    R1, #2
  080327B2  2846              MOV     R0, R5
  080327B4  CFF7F8FD          BL      sub_80023A8  ; XREF OUT: 0x080023A8:sub_80023A8
  080327B8  404C              LDR     R4, =byte_20001E8C  ; XREF OUT: 0x080328BC:off_80328BC, 0x20001E8C:byte_20001E8C
  080327BA  2846              MOV     R0, R5
  080327BC  CFF7EAFD          BL      sub_8002394  ; XREF OUT: 0x08002394:sub_8002394
  080327C0  6082              STRH    R0, [R4,#(word_20001E9E - 0x20001E8C)]  ; XREF OUT: 0x20001E9E:word_20001E9E
  080327C2  2846              MOV     R0, R5
  080327C4  CFF7E4FD          BL      sub_8002390  ; XREF OUT: 0x08002390:sub_8002390
  080327C8  2082              STRH    R0, [R4,#(word_20001E9C - 0x20001E8C)]  ; XREF OUT: 0x20001E9C:word_20001E9C
  080327CA  0121              MOVS    R1, #1
  080327CC  2846              MOV     R0, R5
  080327CE  CFF7E3FD          BL      sub_8002398  ; XREF OUT: 0x08002398:sub_8002398
  080327D2  0128              CMP     R0, #1
  080327D4  04D1              BNE     loc_80327E0  ; XREF OUT: 0x080327E0:loc_80327E0
  080327D6  0121              MOVS    R1, #1
  080327D8  2846              MOV     R0, R5
  080327DA  CFF7E4FD          BL      sub_80023A6  ; XREF OUT: 0x080023A6:sub_80023A6
  080327DE  5AE0              B       loc_8032896  ; XREF OUT: 0x08032896:loc_8032896
loc_80327E0:
  ; XREF IN: 0x080327D4(Code_Near_Jump)
  080327E0  3548              LDR     R0, =byte_20001F90  ; XREF OUT: 0x080328B8:off_80328B8, 0x20001F90:byte_20001F90
  080327E2  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  080327E4  8907              LSLS    R1, R1, #0x1E
  080327E6  55D4              BMI     locret_8032894  ; XREF OUT: 0x08032894:locret_8032894
  080327E8  618A              LDRH    R1, [R4,#(word_20001E9E - 0x20001E8C)]  ; XREF OUT: 0x20001E9E:word_20001E9E
  080327EA  3D39              SUBS    R1, #0x3D ; '='
  080327EC  7D29              CMP     R1, #0x7D ; '}'
  080327EE  50D2              BCS     loc_8032892  ; XREF OUT: 0x08032892:loc_8032892
  080327F0  218A              LDRH    R1, [R4,#(word_20001E9C - 0x20001E8C)]  ; XREF OUT: 0x20001E9C:word_20001E9C
  080327F2  A1F1B802          SUB.W   R2, R1, #0xB8
  080327F6  7D2A              CMP     R2, #0x7D ; '}'
  080327F8  38BF              IT CC
  080327FA  0021              MOVCC   R1, #0
  080327FC  0CD3              BCC     loc_8032818  ; XREF OUT: 0x08032818:loc_8032818
  080327FE  40F23312          MOVW    R2, #0x133
  08032802  8A1A              SUBS    R2, R1, R2
  08032804  7D2A              CMP     R2, #0x7D ; '}'
  08032806  38BF              IT CC
  08032808  0121              MOVCC   R1, #1
  0803280A  05D3              BCC     loc_8032818  ; XREF OUT: 0x08032818:loc_8032818
  0803280C  40F22922          MOVW    R2, #0x229
  08032810  891A              SUBS    R1, R1, R2
  08032812  7D29              CMP     R1, #0x7D ; '}'
  08032814  3DD2              BCS     loc_8032892  ; XREF OUT: 0x08032892:loc_8032892
  08032816  0221              MOVS    R1, #2
loc_8032818:
  ; XREF IN: 0x080327FC(Code_Near_Jump), 0x0803280A(Code_Near_Jump)
  08032818  0278              LDRB    R2, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  0803281A  D207              LSLS    R2, R2, #0x1F
  0803281C  12D4              BMI     loc_8032844  ; XREF OUT: 0x08032844:loc_8032844
  0803281E  19B9              CBNZ    R1, loc_8032828  ; XREF OUT: 0x08032828:loc_8032828
  08032820  2079              LDRB    R0, [R4,#(byte_20001E90 - 0x20001E8C)]  ; XREF OUT: 0x20001E90:byte_20001E90
  08032822  401C              ADDS    R0, R0, #1
  08032824  2071              STRB    R0, [R4,#(byte_20001E90 - 0x20001E8C)]  ; XREF OUT: 0x20001E90:byte_20001E90
  08032826  31BD              POP     {R0,R4,R5,PC}
loc_8032828:
  ; XREF IN: 0x0803281E(Code_Near_Jump)
  08032828  0229              CMP     R1, #2
  0803282A  32D1              BNE     loc_8032892  ; XREF OUT: 0x08032892:loc_8032892
  0803282C  2179              LDRB    R1, [R4,#(byte_20001E90 - 0x20001E8C)]  ; XREF OUT: 0x20001E90:byte_20001E90
  0803282E  C91E              SUBS    R1, R1, #3
  08032830  0529              CMP     R1, #5
  08032832  2ED2              BCS     loc_8032892  ; XREF OUT: 0x08032892:loc_8032892
  08032834  0021              MOVS    R1, #0
  08032836  A171              STRB    R1, [R4,#(byte_20001E92 - 0x20001E8C)]  ; XREF OUT: 0x20001E92:byte_20001E92
  08032838  6171              STRB    R1, [R4,#(byte_20001E91 - 0x20001E8C)]  ; XREF OUT: 0x20001E91:byte_20001E91
  0803283A  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  0803283C  41F00101          ORR.W   R1, R1, #1
  08032840  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032842  31BD              POP     {R0,R4,R5,PC}
loc_8032844:
  ; XREF IN: 0x0803281C(Code_Near_Jump)
  08032844  0029              CMP     R1, #0
  08032846  18BF              IT NE
  08032848  0129              CMPNE   R1, #1
  0803284A  22D1              BNE     loc_8032892  ; XREF OUT: 0x08032892:loc_8032892
  0803284C  A279              LDRB    R2, [R4,#(byte_20001E92 - 0x20001E8C)]  ; XREF OUT: 0x20001E92:byte_20001E92
  0803284E  04EB4203          ADD.W   R3, R4, R2,LSL#1
  08032852  1D89              LDRH    R5, [R3,#8]
  08032854  41EA4501          ORR.W   R1, R1, R5,LSL#1
  08032858  1981              STRH    R1, [R3,#8]
  0803285A  6179              LDRB    R1, [R4,#(byte_20001E91 - 0x20001E8C)]  ; XREF OUT: 0x20001E91:byte_20001E91
  0803285C  491C              ADDS    R1, R1, #1
  0803285E  6171              STRB    R1, [R4,#(byte_20001E91 - 0x20001E8C)]  ; XREF OUT: 0x20001E91:byte_20001E91
  08032860  032A              CMP     R2, #3
  08032862  04BF              ITT EQ
  08032864  C9B2              UXTBEQ  R1, R1
  08032866  0929              CMPEQ   R1, #9
  08032868  0BD1              BNE     loc_8032882  ; XREF OUT: 0x08032882:loc_8032882
  0803286A  E189              LDRH    R1, [R4,#(word_20001E9A - 0x20001E8C)]  ; XREF OUT: 0x20001E9A:word_20001E9A
  0803286C  4900              LSLS    R1, R1, #1
  0803286E  E181              STRH    R1, [R4,#(word_20001E9A - 0x20001E8C)]  ; XREF OUT: 0x20001E9A:word_20001E9A
  08032870  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032872  41F00201          ORR.W   R1, R1, #2
  08032876  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032878  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  0803287A  01F0FE01          AND.W   R1, R1, #0xFE
  0803287E  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032880  31BD              POP     {R0,R4,R5,PC}
loc_8032882:
  ; XREF IN: 0x08032868(Code_Near_Jump)
  08032882  C9B2              UXTB    R1, R1
  08032884  0A29              CMP     R1, #0xA
  08032886  05D1              BNE     locret_8032894  ; XREF OUT: 0x08032894:locret_8032894
  08032888  0020              MOVS    R0, #0
  0803288A  6071              STRB    R0, [R4,#(byte_20001E91 - 0x20001E8C)]  ; XREF OUT: 0x20001E91:byte_20001E91
  0803288C  501C              ADDS    R0, R2, #1
  0803288E  A071              STRB    R0, [R4,#(byte_20001E92 - 0x20001E8C)]  ; XREF OUT: 0x20001E92:byte_20001E92
  08032890  31BD              POP     {R0,R4,R5,PC}
loc_8032892:
  ; XREF IN: 0x080327EE(Code_Near_Jump), 0x08032814(Code_Near_Jump), 0x0803282A(Code_Near_Jump), 0x08032832(Code_Near_Jump), 0x0803284A(Code_Near_Jump)
  08032892  00E0              B       loc_8032896  ; XREF OUT: 0x08032896:loc_8032896
locret_8032894:
  ; XREF IN: 0x080327E6(Code_Near_Jump), 0x08032886(Code_Near_Jump)
  08032894  31BD              POP     {R0,R4,R5,PC}
loc_8032896:
  ; XREF IN: 0x080327DE(Code_Near_Jump), 0x08032892(Code_Near_Jump)
  08032896  BDE83140          POP.W   {R0,R4,R5,LR}
  0803289A  0748              LDR     R0, =byte_20001F90  ; XREF OUT: 0x080328B8:off_80328B8, 0x20001F90:byte_20001F90
  0803289C  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  0803289E  01F0FE01          AND.W   R1, R1, #0xFE
  080328A2  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  080328A4  0548              LDR     R0, =byte_20001E8C  ; XREF OUT: 0x080328BC:off_80328BC, 0x20001E8C:byte_20001E8C
  080328A6  0021              MOVS    R1, #0
  080328A8  0171              STRB    R1, [R0,#(byte_20001E90 - 0x20001E8C)]  ; XREF OUT: 0x20001E90:byte_20001E90
  080328AA  7047              BX      LR
