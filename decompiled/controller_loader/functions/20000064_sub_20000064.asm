; ============================================================================
; Function: sub_20000064
; Address:  0x20000064 - 0x2000007E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x20000250 (Loader_Main) [Code_Near_Call]
; Callees (2):
;   -> 0x200002E4 (sub_200002E4) [Code_Near_Call]
;   -> 0x200002DC (sub_200002DC) [Code_Near_Call]
; ============================================================================

sub_20000064:
  ; XREF IN: 0x20000250(Code_Near_Call)
  20000064  10B5              PUSH    {R4,LR}
  20000066  934C              LDR     R4, =USART3_SR  ; XREF OUT: 0x200002B4:off_200002B4, 0x40004800:USART3_SR
loc_20000068:
  ; XREF IN: 0x20000072(Code_Near_Jump)
  20000068  2021              MOVS    R1, #0x20 ; ' '
  2000006A  2046              MOV     R0, R4
  2000006C  00F03AF9          BL      sub_200002E4  ; XREF OUT: 0x200002E4:sub_200002E4
  20000070  0028              CMP     R0, #0
  20000072  F9D0              BEQ     loc_20000068  ; XREF OUT: 0x20000068:loc_20000068
  20000074  2046              MOV     R0, R4
  20000076  00F031F9          BL      sub_200002DC  ; XREF OUT: 0x200002DC:sub_200002DC
  2000007A  C0B2              UXTB    R0, R0
  2000007C  10BD              POP     {R4,PC}
