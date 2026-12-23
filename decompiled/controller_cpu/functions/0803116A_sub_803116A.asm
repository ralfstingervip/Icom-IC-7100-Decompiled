; ============================================================================
; Function: sub_803116A
; Address:  0x0803116A - 0x08031182 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0x080653FA (sub_806533C) [Code_Near_Jump]
; Callees (1):
;   -> 0x08002352 (sub_8002352) [Code_Near_Call]
; ============================================================================

sub_803116A:
  ; XREF IN: 0x080653FA(Code_Near_Jump)
  0803116A  38B5              PUSH    {R3-R5,LR}
  0803116C  0446              MOV     R4, R0
  0803116E  124D              LDR     R5, =byte_20001FB9  ; XREF OUT: 0x080311B8:off_80311B8, 0x20001FB9:byte_20001FB9
  08031170  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FB9:byte_20001FB9
  08031172  8442              CMP     R4, R0
  08031174  04D0              BEQ     locret_8031180  ; XREF OUT: 0x08031180:locret_8031180
  08031176  6100              LSLS    R1, R4, #1
  08031178  1048              LDR     R0, =TIM4_CR1  ; XREF OUT: 0x080311BC:off_80311BC, 0x40000800:TIM4_CR1
  0803117A  D1F7EAF8          BL      sub_8002352  ; XREF OUT: 0x08002352:sub_8002352
  0803117E  2C70              STRB    R4, [R5]  ; XREF OUT: 0x20001FB9:byte_20001FB9
locret_8031180:
  ; XREF IN: 0x08031174(Code_Near_Jump)
  08031180  31BD              POP     {R0,R4,R5,PC}
