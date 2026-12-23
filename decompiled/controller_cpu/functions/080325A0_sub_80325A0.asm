; ============================================================================
; Function: sub_80325A0
; Address:  0x080325A0 - 0x0803264A (size=170 bytes, chunks=1)
; Callers (1):
;   <- 0x080643EE (sub_80643B8) [Code_Near_Call]
; Callees (10):
;   -> 0x08001CEE (sub_8001CEE) [Code_Near_Call]
;   -> 0x080022AE (sub_80022AE) [Code_Near_Call]
;   -> 0x0800203C (sub_800203C) [Code_Near_Call]
;   -> 0x08002192 (sub_8002192) [Code_Near_Call]
;   -> 0x0800231E (sub_800231E) [Code_Near_Call]
;   -> 0x080022E4 (sub_80022E4) [Code_Near_Call]
;   -> 0x08002332 (sub_8002332) [Code_Near_Call]
;   -> 0x08033924 (sub_8033924) [Code_Near_Call]
;   -> 0x08032692 (sub_8032692) [Code_Near_Call]
;   -> 0x080022C0 (sub_80022C0) [Code_Near_Call]
; ============================================================================

sub_80325A0:
  ; XREF IN: 0x080643EE(Code_Near_Call)
  080325A0  10B5              PUSH    {R4,LR}
  080325A2  88B0              SUB     SP, SP, #0x20
  080325A4  0121              MOVS    R1, #1
  080325A6  0220              MOVS    R0, #2
  080325A8  CFF7A1FB          BL      sub_8001CEE  ; XREF OUT: 0x08001CEE:sub_8001CEE
  080325AC  04A8              ADD     R0, SP, #0x28+var_18
  080325AE  CFF77EFE          BL      sub_80022AE  ; XREF OUT: 0x080022AE:sub_80022AE
  080325B2  1F20              MOVS    R0, #0x1F
  080325B4  ADF81000          STRH.W  R0, [SP,#0x28+var_18]
  080325B8  4FF6FF70          MOVW    R0, #0xFFFF
  080325BC  ADF81400          STRH.W  R0, [SP,#0x28+var_14]
  080325C0  BA4C              LDR     R4, =TIM3_CR1  ; XREF OUT: 0x080328AC:off_80328AC, 0x40000400:TIM3_CR1
  080325C2  04A9              ADD     R1, SP, #0x28+var_18
  080325C4  2046              MOV     R0, R4
  080325C6  CFF739FD          BL      sub_800203C  ; XREF OUT: 0x0800203C:sub_800203C
  080325CA  0020              MOVS    R0, #0
  080325CC  0190              STR     R0, [SP,#0x28+var_24]
  080325CE  0120              MOVS    R0, #1
  080325D0  ADF80800          STRH.W  R0, [SP,#0x28+var_20]
  080325D4  0020              MOVS    R0, #0
  080325D6  ADF80A00          STRH.W  R0, [SP,#0x28+var_1E]
  080325DA  ADF80C00          STRH.W  R0, [SP,#0x28+var_1C]
  080325DE  01A9              ADD     R1, SP, #0x28+var_24
  080325E0  2046              MOV     R0, R4
  080325E2  CFF7D6FD          BL      sub_8002192  ; XREF OUT: 0x08002192:sub_8002192
  080325E6  0420              MOVS    R0, #4
  080325E8  ADF80400          STRH.W  R0, [SP,#0x28+var_24]
  080325EC  0220              MOVS    R0, #2
  080325EE  ADF80600          STRH.W  R0, [SP,#0x28+var_24+2]
  080325F2  ADF80800          STRH.W  R0, [SP,#0x28+var_20]
  080325F6  0020              MOVS    R0, #0
  080325F8  ADF80A00          STRH.W  R0, [SP,#0x28+var_1E]
  080325FC  ADF80C00          STRH.W  R0, [SP,#0x28+var_1C]
  08032600  01A9              ADD     R1, SP, #0x28+var_24
  08032602  2046              MOV     R0, R4
  08032604  CFF7C5FD          BL      sub_8002192  ; XREF OUT: 0x08002192:sub_8002192
  08032608  0121              MOVS    R1, #1
  0803260A  2046              MOV     R0, R4
  0803260C  CFF787FE          BL      sub_800231E  ; XREF OUT: 0x0800231E:sub_800231E
  08032610  5021              MOVS    R1, #0x50 ; 'P'
  08032612  2046              MOV     R0, R4
  08032614  CFF766FE          BL      sub_80022E4  ; XREF OUT: 0x080022E4:sub_80022E4
  08032618  0421              MOVS    R1, #4
  0803261A  2046              MOV     R0, R4
  0803261C  CFF789FE          BL      sub_8002332  ; XREF OUT: 0x08002332:sub_8002332
  08032620  1D20              MOVS    R0, #0x1D
  08032622  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  08032626  0120              MOVS    R0, #1
  08032628  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803262C  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  08032630  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  08032634  00A8              ADD     R0, SP, #0x28+var_28
  08032636  01F075F9          BL      sub_8033924  ; XREF OUT: 0x08033924:sub_8033924
  0803263A  00F02AF8          BL      sub_8032692  ; XREF OUT: 0x08032692:sub_8032692
  0803263E  0121              MOVS    R1, #1
  08032640  2046              MOV     R0, R4
  08032642  CFF73DFE          BL      sub_80022C0  ; XREF OUT: 0x080022C0:sub_80022C0
  08032646  08B0              ADD     SP, SP, #0x20 ; ' '
  08032648  10BD              POP     {R4,PC}
