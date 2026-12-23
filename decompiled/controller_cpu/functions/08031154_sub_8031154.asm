; ============================================================================
; Function: sub_8031154
; Address:  0x08031154 - 0x0803116A (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0x08030E84 (sub_8030E6A) [Code_Near_Call]
;   <- 0x080653EA (sub_806533C) [Code_Near_Call]
; Callees (1):
;   -> 0x08001B60 (sub_8001B60) [Code_Near_Call]
; ============================================================================

sub_8031154:
  ; XREF IN: 0x08030E84(Code_Near_Call), 0x080653EA(Code_Near_Call)
  08031154  38B5              PUSH    {R3-R5,LR}
  08031156  0446              MOV     R4, R0
  08031158  164D              LDR     R5, =byte_20001FB8  ; XREF OUT: 0x080311B4:off_80311B4, 0x20001FB8:byte_20001FB8
  0803115A  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FB8:byte_20001FB8
  0803115C  8442              CMP     R4, R0
  0803115E  03D0              BEQ     locret_8031168  ; XREF OUT: 0x08031168:locret_8031168
  08031160  2046              MOV     R0, R4
  08031162  D0F7FDFC          BL      sub_8001B60  ; XREF OUT: 0x08001B60:sub_8001B60
  08031166  2C70              STRB    R4, [R5]  ; XREF OUT: 0x20001FB8:byte_20001FB8
locret_8031168:
  ; XREF IN: 0x0803115E(Code_Near_Jump)
  08031168  31BD              POP     {R0,R4,R5,PC}
