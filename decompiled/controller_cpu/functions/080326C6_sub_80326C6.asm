; ============================================================================
; Function: sub_80326C6
; Address:  0x080326C6 - 0x080326E8 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x08032684 (sub_803264A) [Code_Near_Jump]
; Callees (1):
;   -> 0x080022D4 (sub_80022D4) [Code_Near_Call]
; ============================================================================

sub_80326C6:
  ; XREF IN: 0x08032684(Code_Near_Jump)
  080326C6  80B5              PUSH    {R7,LR}
  080326C8  72B6              CPSID   I
  080326CA  0022              MOVS    R2, #0
  080326CC  0221              MOVS    R1, #2
  080326CE  7748              LDR     R0, =TIM3_CR1  ; XREF OUT: 0x080328AC:off_80328AC, 0x40000400:TIM3_CR1
  080326D0  CFF700FE          BL      sub_80022D4  ; XREF OUT: 0x080022D4:sub_80022D4
  080326D4  7748              LDR     R0, =byte_20001E24  ; XREF OUT: 0x080328B4:off_80328B4, 0x20001E24:byte_20001E24
  080326D6  0021              MOVS    R1, #0
  080326D8  8177              STRB    R1, [R0,#(byte_20001E42 - 0x20001E24)]  ; XREF OUT: 0x20001E42:byte_20001E42
  080326DA  C177              STRB    R1, [R0,#(byte_20001E43 - 0x20001E24)]  ; XREF OUT: 0x20001E43:byte_20001E43
  080326DC  417C              LDRB    R1, [R0,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  080326DE  01F07F01          AND.W   R1, R1, #0x7F
  080326E2  4174              STRB    R1, [R0,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  080326E4  62B6              CPSIE   I
  080326E6  01BD              POP     {R0,PC}
