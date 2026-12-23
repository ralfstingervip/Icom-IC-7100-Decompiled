; ============================================================================
; Function: sub_2000000C
; Address:  0x2000000C - 0x20000026 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x20000034 (sub_20000026) [Code_Near_Call]
; Callees (2):
;   -> 0x200002D4 (sub_200002D4) [Code_Near_Call]
;   -> 0x200002E4 (sub_200002E4) [Code_Near_Call]
; ============================================================================

sub_2000000C:
  ; XREF IN: 0x20000034(Code_Near_Call)
  2000000C  10B5              PUSH    {R4,LR}
  2000000E  A94C              LDR     R4, =USART3_SR  ; XREF OUT: 0x200002B4:off_200002B4, 0x40004800:USART3_SR
  20000010  0146              MOV     R1, R0
  20000012  2046              MOV     R0, R4
  20000014  00F05EF9          BL      sub_200002D4  ; XREF OUT: 0x200002D4:sub_200002D4
loc_20000018:
  ; XREF IN: 0x20000022(Code_Near_Jump)
  20000018  4021              MOVS    R1, #0x40 ; '@'
  2000001A  2046              MOV     R0, R4
  2000001C  00F062F9          BL      sub_200002E4  ; XREF OUT: 0x200002E4:sub_200002E4
  20000020  0028              CMP     R0, #0
  20000022  F9D0              BEQ     loc_20000018  ; XREF OUT: 0x20000018:loc_20000018
  20000024  10BD              POP     {R4,PC}
