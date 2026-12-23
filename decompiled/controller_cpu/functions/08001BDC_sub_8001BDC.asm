; ============================================================================
; Function: sub_8001BDC
; Address:  0x08001BDC - 0x08001C24 (size=72 bytes, chunks=1)
; Callers (2):
;   <- 0x08001632 (sub_80015B8) [Code_Near_Call]
;   <- 0x08064C02 (sub_8064C00) [Code_Near_Call]
; Callees (5):
;   -> 0x08001CEE (sub_8001CEE) [Code_Near_Call]
;   -> 0x080018A0 (sub_80018A0) [Code_Near_Call]
;   -> 0x080019D4 (sub_80019D4) [Code_Near_Call]
;   -> 0x0800192A (sub_800192A) [Code_Near_Call]
;   -> 0x080019EC (sub_80019EC) [Code_Near_Call]
; ============================================================================

sub_8001BDC:
  ; XREF IN: 0x08001632(Code_Near_Call), 0x08064C02(Code_Near_Call)
  08001BDC  10B5              PUSH    {R4,LR}
  08001BDE  84B0              SUB     SP, SP, #0x10
  08001BE0  0121              MOVS    R1, #1
  08001BE2  4FF48020          MOV.W   R0, #0x40000
  08001BE6  00F082F8          BL      sub_8001CEE  ; XREF OUT: 0x08001CEE:sub_8001CEE
  08001BEA  0F4C              LDR     R4, =USART3_SR  ; XREF OUT: 0x08001C28:off_8001C28, 0x40004800:USART3_SR
  08001BEC  2046              MOV     R0, R4
  08001BEE  FFF757FE          BL      sub_80018A0  ; XREF OUT: 0x080018A0:sub_80018A0
  08001BF2  00A8              ADD     R0, SP, #0x18+var_18
  08001BF4  FFF7EEFE          BL      sub_80019D4  ; XREF OUT: 0x080019D4:sub_80019D4
  08001BF8  4FF41640          MOV.W   R0, #0x9600
  08001BFC  0090              STR     R0, [SP,#0x18+var_18]
  08001BFE  0020              MOVS    R0, #0
  08001C00  0190              STR     R0, [SP,#0x18+var_14]
  08001C02  ADF80800          STRH.W  R0, [SP,#0x18+var_10]
  08001C06  ADF80C00          STRH.W  R0, [SP,#0x18+var_C]
  08001C0A  0C20              MOVS    R0, #0xC
  08001C0C  ADF80A00          STRH.W  R0, [SP,#0x18+var_E]
  08001C10  00A9              ADD     R1, SP, #0x18+var_18
  08001C12  2046              MOV     R0, R4
  08001C14  FFF789FE          BL      sub_800192A  ; XREF OUT: 0x0800192A:sub_800192A
  08001C18  0121              MOVS    R1, #1
  08001C1A  2046              MOV     R0, R4
  08001C1C  FFF7E6FE          BL      sub_80019EC  ; XREF OUT: 0x080019EC:sub_80019EC
  08001C20  04B0              ADD     SP, SP, #0x10
  08001C22  10BD              POP     {R4,PC}
