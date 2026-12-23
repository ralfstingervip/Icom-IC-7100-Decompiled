; ============================================================================
; Function: sub_8032692
; Address:  0x08032692 - 0x080326C6 (size=52 bytes, chunks=1)
; Callers (2):
;   <- 0x0803263A (sub_80325A0) [Code_Near_Call]
;   <- 0x0803267A (sub_803264A) [Code_Near_Call]
; Callees (2):
;   -> 0x080023A8 (sub_80023A8) [Code_Near_Call]
;   -> 0x080022D4 (sub_80022D4) [Code_Near_Call]
; ============================================================================

sub_8032692:
  ; XREF IN: 0x0803263A(Code_Near_Call), 0x0803267A(Code_Near_Call)
  08032692  10B5              PUSH    {R4,LR}
  08032694  8848              LDR     R0, =byte_20001F90  ; XREF OUT: 0x080328B8:off_80328B8, 0x20001F90:byte_20001F90
  08032696  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032698  01F0FE01          AND.W   R1, R1, #0xFE
  0803269C  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  0803269E  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  080326A0  01F0FD01          AND.W   R1, R1, #0xFD
  080326A4  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  080326A6  8548              LDR     R0, =byte_20001E8C  ; XREF OUT: 0x080328BC:off_80328BC, 0x20001E8C:byte_20001E8C
  080326A8  0021              MOVS    R1, #0
  080326AA  0171              STRB    R1, [R0,#(byte_20001E90 - 0x20001E8C)]  ; XREF OUT: 0x20001E90:byte_20001E90
  080326AC  72B6              CPSID   I
  080326AE  7F4C              LDR     R4, =TIM3_CR1  ; XREF OUT: 0x080328AC:off_80328AC, 0x40000400:TIM3_CR1
  080326B0  0221              MOVS    R1, #2
  080326B2  2046              MOV     R0, R4
  080326B4  CFF778FE          BL      sub_80023A8  ; XREF OUT: 0x080023A8:sub_80023A8
  080326B8  0122              MOVS    R2, #1
  080326BA  0221              MOVS    R1, #2
  080326BC  2046              MOV     R0, R4
  080326BE  CFF709FE          BL      sub_80022D4  ; XREF OUT: 0x080022D4:sub_80022D4
  080326C2  62B6              CPSIE   I
  080326C4  10BD              POP     {R4,PC}
