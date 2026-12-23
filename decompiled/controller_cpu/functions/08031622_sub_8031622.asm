; ============================================================================
; Function: sub_8031622
; Address:  0x08031622 - 0x08031650 (size=46 bytes, chunks=1)
; Callers (2):
;   <- 0x08031614 (sub_80315E4) [Code_Near_Call]
;   <- 0x08065320 (sub_8065312) [Code_Near_Call]
; Callees (1):
;   -> 0x08001E3E (sub_8001E3E) [Code_Near_Call]
; ============================================================================

sub_8031622:
  ; XREF IN: 0x08031614(Code_Near_Call), 0x08065320(Code_Near_Call)
  08031622  F8B5              PUSH    {R3-R7,LR}
  08031624  DFF87444          LDR.W   R4, =byte_20001E24  ; XREF OUT: 0x08031A9C:off_8031A9C, 0x20001E24:byte_20001E24
  08031628  A07B              LDRB    R0, [R4,#(byte_20001E32 - 0x20001E24)]  ; XREF OUT: 0x20001E32:byte_20001E32
  0803162A  00F0E005          AND.W   R5, R0, #0xE0
  0803162E  0526              MOVS    R6, #5
  08031630  DFF86C74          LDR.W   R7, =GPIOB_CRL  ; XREF OUT: 0x08031AA0:off_8031AA0, 0x40010C00:GPIOB_CRL
loc_8031634:
  ; XREF IN: 0x0803164A(Code_Near_Jump)
  08031634  3846              MOV     R0, R7
  08031636  D0F702FC          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  0803163A  C043              MVNS    R0, R0
  0803163C  00F0E000          AND.W   R0, R0, #0xE0
  08031640  A842              CMP     R0, R5
  08031642  04D0              BEQ     locret_803164E  ; XREF OUT: 0x0803164E:locret_803164E
  08031644  761E              SUBS    R6, R6, #1
  08031646  F6B2              UXTB    R6, R6
  08031648  002E              CMP     R6, #0
  0803164A  F3D1              BNE     loc_8031634  ; XREF OUT: 0x08031634:loc_8031634
  0803164C  A073              STRB    R0, [R4,#(byte_20001E32 - 0x20001E24)]  ; XREF OUT: 0x20001E32:byte_20001E32
locret_803164E:
  ; XREF IN: 0x08031642(Code_Near_Jump)
  0803164E  F1BD              POP     {R0,R4-R7,PC}
